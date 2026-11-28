import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/auth/auth_providers.dart';
import 'package:tulpar_mfb/core/config/app_config.dart';
import 'package:tulpar_mfb/core/config/flavor.dart';

import '../../test_helpers/fakes.dart';

void main() {
  test('authStatus is unknown while the auth session stream is loading', () {
    final fakeAuth = FakeAuthGateway();
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig.forFlavor(Flavor.production),
        ),
        authGatewayProvider.overrideWithValue(fakeAuth),
      ],
    );
    addTearDown(container.dispose);
    addTearDown(fakeAuth.close);

    expect(container.read(authStatusProvider), AuthStatus.unknown);
    expect(container.read(currentAuthUserProvider), isNull);
  });

  test('development config defaults to DemoAuthGateway user', () {
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig.forFlavor(Flavor.development),
        ),
      ],
    );
    addTearDown(container.dispose);

    expect(container.read(authStatusProvider), AuthStatus.authenticated);
    expect(container.read(currentAuthUserProvider)?.id, 'tulpar-mfb-demo-user');
  });

  test('signInWithEmail and registerWithEmail update current user', () async {
    final fakeAuth = FakeAuthGateway();
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig.forFlavor(Flavor.production),
        ),
        authGatewayProvider.overrideWithValue(fakeAuth),
      ],
    );
    addTearDown(container.dispose);
    addTearDown(fakeAuth.close);

    final controller = container.read(authControllerProvider.notifier);
    await controller.signInWithEmail(
      email: 'dev@tulpar.dev',
      password: 'Secret123!',
    );

    var user = container.read(currentAuthUserProvider);
    expect(container.read(authStatusProvider), AuthStatus.authenticated);
    expect(user?.id, 'rest-email-user');
    expect(user?.email, 'dev@tulpar.dev');

    await controller.registerWithEmail(
      email: 'new@tulpar.dev',
      password: 'Secret123!',
      name: 'New User',
    );

    user = container.read(currentAuthUserProvider);
    expect(container.read(authStatusProvider), AuthStatus.authenticated);
    expect(user?.id, 'rest-registered-user');
    expect(user?.displayName, 'New User');
  });

  test('signInWithGoogle authenticates with the REST gateway user', () async {
    final fakeAuth = FakeAuthGateway();
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig.forFlavor(Flavor.production),
        ),
        authGatewayProvider.overrideWithValue(fakeAuth),
      ],
    );
    addTearDown(container.dispose);
    addTearDown(fakeAuth.close);

    await container.read(authControllerProvider.notifier).signInWithGoogle();

    final user = container.read(currentAuthUserProvider);
    expect(container.read(authStatusProvider), AuthStatus.authenticated);
    expect(user?.id, 'rest-google-user');
    expect(user?.email, 'google@example.com');
    expect(user?.providerIds, contains('google.com'));
  });

  test('signInWithApple authenticates with the REST gateway user', () async {
    final fakeAuth = FakeAuthGateway();
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig.forFlavor(Flavor.production),
        ),
        authGatewayProvider.overrideWithValue(fakeAuth),
      ],
    );
    addTearDown(container.dispose);
    addTearDown(fakeAuth.close);

    await container.read(authControllerProvider.notifier).signInWithApple();

    final user = container.read(currentAuthUserProvider);
    expect(container.read(authStatusProvider), AuthStatus.authenticated);
    expect(user?.id, 'rest-apple-user');
    expect(user?.providerIds, contains('apple.com'));
  });

  test('signOut clears the REST session', () async {
    final fakeAuth = FakeAuthGateway(
      initialUser: const AuthUser(
        id: 'rest-user',
        email: 'user@example.com',
        providerIds: ['password'],
      ),
    );
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig.forFlavor(Flavor.production),
        ),
        authGatewayProvider.overrideWithValue(fakeAuth),
      ],
    );
    addTearDown(container.dispose);
    addTearDown(fakeAuth.close);

    expect(container.read(authStatusProvider), AuthStatus.authenticated);

    await container.read(authControllerProvider.notifier).signOut();

    expect(container.read(authStatusProvider), AuthStatus.unknown);
    expect(container.read(currentAuthUserProvider), isNull);
  });
}
