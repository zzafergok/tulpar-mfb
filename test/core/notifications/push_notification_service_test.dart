import 'package:tulpar_mfb/core/notifications/push_notification_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('UnavailablePushNotificationService', () {
    test('returns unavailable status and no token', () async {
      const service = UnavailablePushNotificationService();

      expect(
        await service.authorizationStatus(),
        PushNotificationAuthorizationStatus.unavailable,
      );
      expect(
        await service.requestAuthorization(),
        PushNotificationAuthorizationStatus.unavailable,
      );
      expect(await service.getToken(), isNull);
    });

    test('exposes empty streams', () async {
      const service = UnavailablePushNotificationService();

      await expectLater(service.tokenRefreshStream, emitsDone);
      await expectLater(service.foregroundMessages, emitsDone);
      await expectLater(service.notificationOpenedApp, emitsDone);
    });
  });
}
