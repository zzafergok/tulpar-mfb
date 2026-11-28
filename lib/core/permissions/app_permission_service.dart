import 'package:permission_handler/permission_handler.dart';

import 'app_permission.dart';

abstract interface class AppPermissionService {
  Future<AppPermissionStatus> check(AppPermission permission);

  Future<AppPermissionStatus> request(AppPermission permission);

  Future<bool> openSettings();
}

class PermissionHandlerAppPermissionService implements AppPermissionService {
  const PermissionHandlerAppPermissionService();

  @override
  Future<AppPermissionStatus> check(AppPermission permission) async {
    final status = await permission.toPlatformPermission().status;
    return status.toAppPermissionStatus();
  }

  @override
  Future<AppPermissionStatus> request(AppPermission permission) async {
    final status = await permission.toPlatformPermission().request();
    return status.toAppPermissionStatus();
  }

  @override
  Future<bool> openSettings() {
    return openAppSettings();
  }
}
