import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/app_config.dart';
import 'auth_gateway.dart';
import 'auth_token_store.dart';
import 'auth_user.dart';

export 'auth_gateway.dart';
export 'auth_token_store.dart';
export 'auth_user.dart';

part 'auth_providers.g.dart';

final authTokenStoreProvider = Provider<AuthTokenStore>((ref) {
  return SecureAuthTokenStore();
});

final authGatewayProvider = Provider<AuthGateway>((ref) {
  final config = ref.watch(appConfigProvider);
  if (config.useDemoAuth) {
    return const DemoAuthGateway();
  }

  final authDio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
    ),
  );

  return RestAuthGateway(
    dio: authDio,
    tokenStore: ref.watch(authTokenStoreProvider),
  );
});

@Riverpod(keepAlive: true)
Stream<AuthUser?> authUser(Ref ref) {
  return ref.watch(authGatewayProvider).authStateChanges();
}

@Riverpod(keepAlive: true)
AuthUser? currentAuthUser(Ref ref) {
  final gateway = ref.watch(authGatewayProvider);
  return ref
      .watch(authUserProvider)
      .when(
        data: (user) => user,
        loading: () => gateway.currentUser,
        error: (_, __) => gateway.currentUser,
      );
}

@Riverpod(keepAlive: true)
AuthStatus authStatus(Ref ref) {
  final gateway = ref.watch(authGatewayProvider);
  final user = ref.watch(authUserProvider);

  return user.when(
    data: (value) =>
        value == null ? AuthStatus.unauthenticated : AuthStatus.authenticated,
    loading: () => gateway.currentUser == null
        ? AuthStatus.unknown
        : AuthStatus.authenticated,
    error: (_, __) => AuthStatus.unauthenticated,
  );
}

@Riverpod(keepAlive: true)
class ActiveAuthMethod extends _$ActiveAuthMethod {
  @override
  AuthMethod build() => AuthMethod.none;

  AuthMethod get current => state;

  set current(AuthMethod method) => state = method;
}

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  FutureOr<void> build() {
    // Session state is sourced from RestAuthGateway via authUserProvider.
  }

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    await _run(AuthMethod.email, () {
      return ref
          .read(authGatewayProvider)
          .signInWithEmail(email: email, password: password);
    });
  }

  Future<void> registerWithEmail({
    required String email,
    required String password,
    String? name,
  }) async {
    await _run(AuthMethod.email, () {
      return ref
          .read(authGatewayProvider)
          .registerWithEmail(email: email, password: password, name: name);
    });
  }

  Future<void> signInWithGoogle() async {
    await _run(AuthMethod.google, () {
      return ref.read(authGatewayProvider).signInWithGoogle();
    });
  }

  Future<void> signInWithApple() async {
    await _run(AuthMethod.apple, () {
      return ref.read(authGatewayProvider).signInWithApple();
    });
  }

  Future<void> signOut() async {
    await _run(AuthMethod.signOut, () {
      return ref.read(authGatewayProvider).signOut();
    });
  }

  Future<void> deleteAccount() async {
    await _run(AuthMethod.deleteAccount, () {
      return ref.read(authGatewayProvider).deleteAccount();
    });
  }

  Future<void> _run(AuthMethod method, Future<void> Function() action) async {
    ref.read(activeAuthMethodProvider.notifier).current = method;
    state = const AsyncValue.loading();

    try {
      await action();
      ref
        ..invalidate(authUserProvider)
        ..invalidate(authStatusProvider)
        ..invalidate(currentAuthUserProvider);
      state = const AsyncValue.data(null);
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    } finally {
      ref.read(activeAuthMethodProvider.notifier).current = AuthMethod.none;
    }
  }
}
