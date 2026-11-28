import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tulpar_mfb/core/config/app_preference_keys.dart';
import 'package:tulpar_mfb/core/notifications/push_notification_message.dart';
import 'package:tulpar_mfb/core/notifications/push_notification_providers.dart';
import 'package:tulpar_mfb/core/notifications/push_notification_service.dart';
import 'package:tulpar_mfb/core/storage/app_preferences.dart';
import 'package:tulpar_mfb/core/storage/notifications_preference_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_helpers/fakes.dart';

void main() {
  ProviderContainer createContainer({
    required FakeAppPreferences preferences,
    required PushNotificationAuthorizationStatus authorizationStatus,
  }) {
    final container = ProviderContainer(
      overrides: [
        appPreferencesProvider.overrideWithValue(preferences),
        pushNotificationServiceProvider.overrideWithValue(
          _FakePushNotificationService(authorizationStatus),
        ),
      ],
    );
    addTearDown(container.dispose);
    return container;
  }

  test('reads true by default', () {
    final container = createContainer(
      preferences: FakeAppPreferences(),
      authorizationStatus: PushNotificationAuthorizationStatus.authorized,
    );

    expect(container.read(notificationsPreferenceControllerProvider), isTrue);
  });

  test('persists enabled when authorization is granted', () async {
    final preferences = FakeAppPreferences(
      initialBools: {AppPreferenceKeys.notificationsEnabled: false},
    );
    final container = createContainer(
      preferences: preferences,
      authorizationStatus: PushNotificationAuthorizationStatus.authorized,
    );

    await container
        .read(notificationsPreferenceControllerProvider.notifier)
        .update(true);

    expect(container.read(notificationsPreferenceControllerProvider), isTrue);
    expect(preferences.getBool(AppPreferenceKeys.notificationsEnabled), isTrue);
  });

  test('does not enable when authorization is denied', () async {
    final preferences = FakeAppPreferences(
      initialBools: {AppPreferenceKeys.notificationsEnabled: false},
    );
    final container = createContainer(
      preferences: preferences,
      authorizationStatus: PushNotificationAuthorizationStatus.denied,
    );

    await container
        .read(notificationsPreferenceControllerProvider.notifier)
        .update(true);

    expect(container.read(notificationsPreferenceControllerProvider), isFalse);
    expect(
      preferences.getBool(AppPreferenceKeys.notificationsEnabled),
      isFalse,
    );
  });
}

class _FakePushNotificationService implements PushNotificationService {
  const _FakePushNotificationService(this._authorizationStatus);

  final PushNotificationAuthorizationStatus _authorizationStatus;

  @override
  Future<PushNotificationAuthorizationStatus> authorizationStatus() async {
    return _authorizationStatus;
  }

  @override
  Future<PushNotificationAuthorizationStatus> requestAuthorization() async {
    return _authorizationStatus;
  }

  @override
  Future<String?> getToken() async => 'fake-fcm-token';

  @override
  Stream<String> get tokenRefreshStream => const Stream.empty();

  @override
  Stream<PushNotificationMessage> get foregroundMessages =>
      const Stream.empty();

  @override
  Stream<PushNotificationMessage> get notificationOpenedApp {
    return const Stream.empty();
  }

  @override
  Future<PushNotificationMessage?> getInitialMessage() async => null;

  @override
  Future<void> subscribeToTopic(String topic) async {}

  @override
  Future<void> unsubscribeFromTopic(String topic) async {}
}
