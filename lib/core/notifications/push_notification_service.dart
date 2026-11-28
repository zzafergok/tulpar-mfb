import 'dart:async';

import 'push_notification_message.dart';

enum PushNotificationAuthorizationStatus {
  notDetermined,
  denied,
  authorized,
  provisional,
  unavailable,
}

extension PushNotificationAuthorizationStatusX
    on PushNotificationAuthorizationStatus {
  bool get allowsDelivery {
    return this == PushNotificationAuthorizationStatus.authorized ||
        this == PushNotificationAuthorizationStatus.provisional;
  }
}

/// Platform-agnostic push notification contract.
///
/// Adopt an APNs/WebPush/OneSignal/backend-websocket adapter by implementing
/// [PushNotificationService] without coupling feature code to any vendor SDK.
abstract interface class PushNotificationService {
  Future<PushNotificationAuthorizationStatus> authorizationStatus();

  Future<PushNotificationAuthorizationStatus> requestAuthorization();

  Future<String?> getToken();

  Stream<String> get tokenRefreshStream;

  Stream<PushNotificationMessage> get foregroundMessages;

  Stream<PushNotificationMessage> get notificationOpenedApp;

  Future<PushNotificationMessage?> getInitialMessage();

  Future<void> subscribeToTopic(String topic);

  Future<void> unsubscribeFromTopic(String topic);
}

class UnavailablePushNotificationService implements PushNotificationService {
  const UnavailablePushNotificationService();

  @override
  Future<PushNotificationAuthorizationStatus> authorizationStatus() async {
    return PushNotificationAuthorizationStatus.unavailable;
  }

  @override
  Future<PushNotificationAuthorizationStatus> requestAuthorization() async {
    return PushNotificationAuthorizationStatus.unavailable;
  }

  @override
  Future<String?> getToken() async => null;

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
