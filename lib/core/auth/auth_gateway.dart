import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import 'auth_token_store.dart';
import 'auth_user.dart';

abstract interface class AuthGateway {
  AuthUser? get currentUser;
  Stream<AuthUser?> authStateChanges();
  Future<AuthUser?> signInWithEmail({
    required String email,
    required String password,
  });
  Future<AuthUser?> registerWithEmail({
    required String email,
    required String password,
    String? name,
  });
  Future<AuthUser?> signInWithGoogle();
  Future<AuthUser?> signInWithApple();
  Future<String?> refreshSession();
  Future<void> signOut();
  Future<void> deleteAccount();
}

/// REST/JWT auth gateway compatible with TULPAR-BN and any PostgreSQL backend.
class RestAuthGateway implements AuthGateway {
  RestAuthGateway({
    required Dio dio,
    required AuthTokenStore tokenStore,
    this.loginPath = '/auth/login',
    this.registerPath = '/auth/register',
    this.mePath = '/auth/me',
    this.refreshPath = '/auth/refresh',
    this.logoutPath = '/auth/logout',
    this.googleOAuthPath = '/auth/oauth/google',
    this.appleOAuthPath = '/auth/oauth/apple',
  }) : _dio = dio,
       _tokenStore = tokenStore {
    unawaited(_hydrateFromStore());
  }

  final Dio _dio;
  final AuthTokenStore _tokenStore;
  final String loginPath;
  final String registerPath;
  final String mePath;
  final String refreshPath;
  final String logoutPath;
  final String googleOAuthPath;
  final String appleOAuthPath;

  final StreamController<AuthUser?> _controller =
      StreamController<AuthUser?>.broadcast(sync: true);
  AuthUser? _currentUser;

  static Future<void>? _googleInitialisation;
  static bool _isGoogleInitialised = false;

  @override
  AuthUser? get currentUser => _currentUser;

  @override
  Stream<AuthUser?> authStateChanges() {
    return Stream<AuthUser?>.multi((controller) {
      controller.add(_currentUser);
      final subscription = _controller.stream.listen(
        controller.add,
        onError: controller.addError,
        onDone: controller.close,
      );
      controller.onCancel = subscription.cancel;
    });
  }

  Future<void> _hydrateFromStore() async {
    final storedToken = await _tokenStore.readAccessToken();
    if (storedToken == null || storedToken.isEmpty) {
      _emitUser(null);
      return;
    }

    final cachedUser = await _tokenStore.readUser();
    if (cachedUser != null) {
      _emitUser(cachedUser);
    }

    try {
      final response = await _dio.get<Map<String, dynamic>>(
        mePath,
        options: Options(headers: {'Authorization': 'Bearer $storedToken'}),
      );
      final user = _extractUser(response.data);
      if (user != null) {
        await _tokenStore.saveSession(
          StoredAuthSession(
            accessToken: storedToken,
            refreshToken: await _tokenStore.readRefreshToken(),
            user: user,
          ),
        );
        _emitUser(user);
      }
    } catch (_) {
      // Keep cached user offline; 401 refresh interceptor handles invalidation.
    }
  }

  @override
  Future<AuthUser?> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      loginPath,
      data: {'email': email, 'password': password},
    );
    return _persistAuthResponse(response.data);
  }

  @override
  Future<AuthUser?> registerWithEmail({
    required String email,
    required String password,
    String? name,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      registerPath,
      data: {
        'email': email,
        'password': password,
        if (name != null && name.trim().isNotEmpty) 'name': name.trim(),
      },
    );
    return _persistAuthResponse(response.data);
  }

  @override
  Future<AuthUser?> signInWithGoogle() async {
    if (kIsWeb) {
      throw UnsupportedError(
        'Web Google OAuth requires backend redirect or GIS token flow.',
      );
    }

    final googleSignIn = GoogleSignIn.instance;
    _googleInitialisation ??= googleSignIn.initialize().then((_) {
      _isGoogleInitialised = true;
    });
    await _googleInitialisation;

    if (!googleSignIn.supportsAuthenticate()) {
      throw UnsupportedError(
        'Google Sign-In authenticate() is not supported on this platform.',
      );
    }

    final googleUser = await googleSignIn.authenticate();
    final idToken = googleUser.authentication.idToken;
    if (idToken == null || idToken.isEmpty) {
      throw StateError('Google Sign-In did not return an ID token.');
    }

    final response = await _dio.post<Map<String, dynamic>>(
      googleOAuthPath,
      data: {'idToken': idToken},
    );
    return _persistAuthResponse(response.data);
  }

  @override
  Future<AuthUser?> signInWithApple() async {
    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );

    final identityToken = appleCredential.identityToken;
    if (identityToken == null || identityToken.isEmpty) {
      throw StateError('Apple Sign-In did not return an identity token.');
    }

    final response = await _dio.post<Map<String, dynamic>>(
      appleOAuthPath,
      data: {'identityToken': identityToken},
    );
    return _persistAuthResponse(response.data);
  }

  @override
  Future<String?> refreshSession() async {
    final refreshToken = await _tokenStore.readRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      return null;
    }

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        refreshPath,
        data: {'refreshToken': refreshToken},
      );
      final tokens = _extractTokens(response.data);
      if (tokens == null) return null;

      await _tokenStore.saveSession(
        StoredAuthSession(
          accessToken: tokens.accessToken,
          refreshToken: tokens.refreshToken ?? refreshToken,
          user: _currentUser,
        ),
      );
      return tokens.accessToken;
    } catch (_) {
      await signOut();
      return null;
    }
  }

  @override
  Future<void> signOut() async {
    final refreshToken = await _tokenStore.readRefreshToken();
    try {
      await _dio.post<void>(
        logoutPath,
        data: {if (refreshToken != null) 'refreshToken': refreshToken},
      );
    } catch (_) {
      // Clear local session regardless of network errors.
    }

    await _tokenStore.clear();
    if (!kIsWeb && _isGoogleInitialised) {
      await GoogleSignIn.instance.signOut();
    }
    _emitUser(null);
  }

  @override
  Future<void> deleteAccount() async {
    await _dio.delete<void>(mePath);
    await signOut();
  }

  Future<AuthUser?> _persistAuthResponse(Map<String, dynamic>? payload) async {
    final tokens = _extractTokens(payload);
    final user = _extractUser(payload);
    if (tokens == null || user == null) {
      throw StateError('Invalid authentication response from backend.');
    }

    await _tokenStore.saveSession(
      StoredAuthSession(
        accessToken: tokens.accessToken,
        refreshToken: tokens.refreshToken,
        user: user,
      ),
    );
    _emitUser(user);
    return user;
  }

  _ExtractedTokens? _extractTokens(Map<String, dynamic>? payload) {
    if (payload == null) return null;
    final dataLayer = payload['data'] is Map<String, dynamic>
        ? payload['data'] as Map<String, dynamic>
        : payload;
    final tokensObj = dataLayer['tokens'] is Map<String, dynamic>
        ? dataLayer['tokens'] as Map<String, dynamic>
        : null;

    final access =
        (tokensObj?['accessToken'] ??
                tokensObj?['access_token'] ??
                dataLayer['accessToken'] ??
                dataLayer['access_token'] ??
                dataLayer['token'])
            ?.toString();
    if (access == null || access.isEmpty) return null;

    final refresh =
        (tokensObj?['refreshToken'] ??
                tokensObj?['refresh_token'] ??
                dataLayer['refreshToken'] ??
                dataLayer['refresh_token'])
            ?.toString();

    return _ExtractedTokens(accessToken: access, refreshToken: refresh);
  }

  AuthUser? _extractUser(Map<String, dynamic>? payload) {
    if (payload == null) return null;
    final dataLayer = payload['data'] is Map<String, dynamic>
        ? payload['data'] as Map<String, dynamic>
        : payload;
    final rawUser = dataLayer['user'] is Map<String, dynamic>
        ? dataLayer['user'] as Map<String, dynamic>
        : dataLayer;
    if (rawUser['id'] == null && rawUser['email'] == null) {
      return null;
    }
    return AuthUser.fromJson(rawUser);
  }

  void _emitUser(AuthUser? user) {
    _currentUser = user;
    if (!_controller.isClosed) {
      _controller.add(user);
    }
  }
}

class _ExtractedTokens {
  const _ExtractedTokens({required this.accessToken, this.refreshToken});
  final String accessToken;
  final String? refreshToken;
}

class DemoAuthGateway implements AuthGateway {
  const DemoAuthGateway();

  static const _demoUser = AuthUser(
    id: 'tulpar-mfb-demo-user',
    email: 'demo@tulpar.dev',
    displayName: 'TULPAR Demo',
    providerIds: ['demo'],
  );

  @override
  AuthUser? get currentUser => _demoUser;

  @override
  Stream<AuthUser?> authStateChanges() => Stream<AuthUser?>.value(_demoUser);

  @override
  Future<AuthUser?> signInWithEmail({
    required String email,
    required String password,
  }) async => _demoUser;

  @override
  Future<AuthUser?> registerWithEmail({
    required String email,
    required String password,
    String? name,
  }) async => _demoUser;

  @override
  Future<AuthUser?> signInWithGoogle() async => _demoUser;

  @override
  Future<AuthUser?> signInWithApple() async => _demoUser;

  @override
  Future<String?> refreshSession() async => 'demo-access-token';

  @override
  Future<void> signOut() async {}

  @override
  Future<void> deleteAccount() async {}
}
