import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'push_notification_message.dart';
import 'push_notification_service.dart';

final pushNotificationServiceProvider = Provider<PushNotificationService>((
  ref,
) {
  return const UnavailablePushNotificationService();
});

final pushNotificationAuthorizationProvider =
    FutureProvider<PushNotificationAuthorizationStatus>((ref) {
      return ref.watch(pushNotificationServiceProvider).authorizationStatus();
    });

final pushNotificationTokenProvider = FutureProvider<String?>((ref) {
  return ref.watch(pushNotificationServiceProvider).getToken();
});

final pushNotificationTokenRefreshProvider = StreamProvider<String>((ref) {
  return ref.watch(pushNotificationServiceProvider).tokenRefreshStream;
});

final foregroundPushNotificationProvider =
    StreamProvider<PushNotificationMessage>((ref) {
      return ref.watch(pushNotificationServiceProvider).foregroundMessages;
    });

final openedPushNotificationProvider = StreamProvider<PushNotificationMessage>((
  ref,
) {
  return ref.watch(pushNotificationServiceProvider).notificationOpenedApp;
});
