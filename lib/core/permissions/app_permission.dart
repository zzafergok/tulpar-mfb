import 'package:permission_handler/permission_handler.dart';

enum AppPermission {
  camera,
  microphone,
  photos,
  locationWhenInUse,
  notifications,
}

enum AppPermissionStatus {
  granted,
  denied,
  permanentlyDenied,
  restricted,
  limited,
}

extension AppPermissionStatusX on AppPermissionStatus {
  bool get isGranted => this == AppPermissionStatus.granted;

  bool get canAskAgain => switch (this) {
    AppPermissionStatus.denied => true,
    AppPermissionStatus.granted ||
    AppPermissionStatus.permanentlyDenied ||
    AppPermissionStatus.restricted ||
    AppPermissionStatus.limited => false,
  };
}

extension PermissionStatusMapper on PermissionStatus {
  AppPermissionStatus toAppPermissionStatus() {
    if (isGranted) return AppPermissionStatus.granted;
    if (isPermanentlyDenied) return AppPermissionStatus.permanentlyDenied;
    if (isRestricted) return AppPermissionStatus.restricted;
    if (isLimited) return AppPermissionStatus.limited;
    return AppPermissionStatus.denied;
  }
}

extension AppPermissionMapper on AppPermission {
  Permission toPlatformPermission() {
    return switch (this) {
      AppPermission.camera => Permission.camera,
      AppPermission.microphone => Permission.microphone,
      AppPermission.photos => Permission.photos,
      AppPermission.locationWhenInUse => Permission.locationWhenInUse,
      AppPermission.notifications => Permission.notification,
    };
  }
}
