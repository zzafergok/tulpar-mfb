import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/app_preference_keys.dart';
import '../notifications/push_notification_providers.dart';
import '../notifications/push_notification_service.dart';
import 'app_preferences.dart';

part 'notifications_preference_controller.g.dart';

@riverpod
class NotificationsPreferenceController
    extends _$NotificationsPreferenceController {
  @override
  bool build() {
    return ref
            .watch(appPreferencesProvider)
            .getBool(AppPreferenceKeys.notificationsEnabled) ??
        true;
  }

  Future<void> update(bool enabled) async {
    final canEnable = !enabled || await _requestPushAuthorization();
    state = canEnable && enabled;
    await ref
        .read(appPreferencesProvider)
        .setBool(AppPreferenceKeys.notificationsEnabled, state);

    ref
      ..invalidate(pushNotificationAuthorizationProvider)
      ..invalidate(pushNotificationTokenProvider);
  }

  Future<void> toggle() async {
    await update(!state);
  }

  Future<bool> _requestPushAuthorization() async {
    final status = await ref
        .read(pushNotificationServiceProvider)
        .requestAuthorization();
    return status.allowsDelivery;
  }
}
