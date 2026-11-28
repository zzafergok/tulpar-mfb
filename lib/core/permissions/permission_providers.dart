import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_permission_service.dart';

final appPermissionServiceProvider = Provider<AppPermissionService>((ref) {
  return const PermissionHandlerAppPermissionService();
});
