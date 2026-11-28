# Permissions and Push Notifications

This template keeps permission and push-notification concerns in `lib/core` so
features can request capabilities without importing platform plugins directly.

## Permission flow

- Use `appPermissionServiceProvider` from `core/permissions`.
- Check before requesting when the UI needs to explain why access is needed.
- If the status is `permanentlyDenied`, route the user to app settings through
  `openSettings()`.
- Declare only the permissions a product actually uses before publishing.

Example:

```dart
final service = ref.read(appPermissionServiceProvider);
final status = await service.request(AppPermission.camera);

if (status.isGranted) {
  // Continue with camera feature.
}
```

## Push notification flow

- `pushNotificationServiceProvider` wraps Firebase Cloud Messaging.
- `NotificationsPreferenceController` requests authorization before persisting
  the notification preference as enabled.
- The service is safe when Firebase has not been configured yet; it returns
  `unavailable` and no-op streams instead of crashing the template app.
- Use `foregroundPushNotificationProvider` for in-app foreground messages.
- Use `openedPushNotificationProvider` or `getInitialMessage()` for notification
  driven navigation.

Before shipping a real app:

- Run `flutterfire configure` and commit the generated platform config files
  according to your team's secret policy.
- Add APNs capability and Firebase Messaging setup in Apple Developer and
  Firebase Console.
- Replace template permission usage descriptions in `ios/Runner/Info.plist`
  with product-specific copy.
- Keep Android `POST_NOTIFICATIONS` declared for Android 13+ notification
  runtime permission.
