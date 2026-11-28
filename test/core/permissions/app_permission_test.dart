import 'package:tulpar_mfb/core/permissions/app_permission.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppPermissionStatusX', () {
    test('isGranted is true only for granted status', () {
      expect(AppPermissionStatus.granted.isGranted, isTrue);
      expect(AppPermissionStatus.denied.isGranted, isFalse);
      expect(AppPermissionStatus.permanentlyDenied.isGranted, isFalse);
    });

    test('canAskAgain is true only for denied status', () {
      expect(AppPermissionStatus.denied.canAskAgain, isTrue);
      expect(AppPermissionStatus.granted.canAskAgain, isFalse);
      expect(AppPermissionStatus.permanentlyDenied.canAskAgain, isFalse);
      expect(AppPermissionStatus.restricted.canAskAgain, isFalse);
      expect(AppPermissionStatus.limited.canAskAgain, isFalse);
    });
  });
}
