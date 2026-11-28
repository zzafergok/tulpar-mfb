import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'auth_user.dart';

class StoredAuthSession {
  const StoredAuthSession({
    required this.accessToken,
    this.refreshToken,
    this.user,
  });

  final String accessToken;
  final String? refreshToken;
  final AuthUser? user;
}

abstract interface class AuthTokenStore {
  Future<String?> readAccessToken();
  Future<String?> readRefreshToken();
  Future<AuthUser?> readUser();
  Future<void> saveSession(StoredAuthSession session);
  Future<void> clear();
}

class SecureAuthTokenStore implements AuthTokenStore {
  SecureAuthTokenStore({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  static const _accessTokenKey = 'tulpar_mfb_access_token';
  static const _refreshTokenKey = 'tulpar_mfb_refresh_token';
  static const _userKey = 'tulpar_mfb_auth_user';

  final FlutterSecureStorage _storage;

  @override
  Future<String?> readAccessToken() => _storage.read(key: _accessTokenKey);

  @override
  Future<String?> readRefreshToken() => _storage.read(key: _refreshTokenKey);

  @override
  Future<AuthUser?> readUser() async {
    final raw = await _storage.read(key: _userKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return AuthUser.fromJson(decoded);
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  @override
  Future<void> saveSession(StoredAuthSession session) async {
    await _storage.write(key: _accessTokenKey, value: session.accessToken);
    if (session.refreshToken != null) {
      await _storage.write(key: _refreshTokenKey, value: session.refreshToken);
    }
    if (session.user != null) {
      await _storage.write(
        key: _userKey,
        value: jsonEncode(session.user!.toJson()),
      );
    }
  }

  @override
  Future<void> clear() async {
    await Future.wait([
      _storage.delete(key: _accessTokenKey),
      _storage.delete(key: _refreshTokenKey),
      _storage.delete(key: _userKey),
    ]);
  }
}

class InMemoryAuthTokenStore implements AuthTokenStore {
  StoredAuthSession? _session;

  @override
  Future<String?> readAccessToken() async => _session?.accessToken;

  @override
  Future<String?> readRefreshToken() async => _session?.refreshToken;

  @override
  Future<AuthUser?> readUser() async => _session?.user;

  @override
  Future<void> saveSession(StoredAuthSession session) async {
    _session = session;
  }

  @override
  Future<void> clear() async {
    _session = null;
  }
}
