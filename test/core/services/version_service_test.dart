import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/services/version_service.dart';

import '../../test_helpers/fakes.dart';

void main() {
  group('VersionService', () {
    test('buildVersionLabel appends build number when needed', () {
      final service = VersionService(Dio(), fakeConfig());

      expect(
        service.buildVersionLabel(version: '1.2.3', buildNumber: '7'),
        '1.2.3+7',
      );
      expect(
        service.buildVersionLabel(version: '1.2.3+7', buildNumber: '7'),
        '1.2.3+7',
      );
    });

    test('compareVersions handles segment ordering', () {
      final service = VersionService(Dio(), fakeConfig());

      expect(service.compareVersions('1.2.0', '1.1.9'), 1);
      expect(service.compareVersions('1.0.0', '1.0.0'), 0);
      expect(service.compareVersions('1.0.0', '1.0.5'), -1);
      expect(service.compareVersions('1.0', '1.0.0'), 0);
    });

    test('compareVersions ignores build metadata', () {
      final service = VersionService(Dio(), fakeConfig());

      expect(service.compareVersions('1.2.3+4', '1.2.3+9'), 0);
      expect(service.compareVersions('1.2.4+1', '1.2.3+99'), 1);
    });

    test('compareVersions orders prerelease versions below releases', () {
      final service = VersionService(Dio(), fakeConfig());

      expect(service.compareVersions('1.2.3-alpha', '1.2.3'), -1);
      expect(service.compareVersions('1.2.3', '1.2.3-alpha'), 1);
      expect(service.compareVersions('1.2.3-alpha.2', '1.2.3-alpha.10'), -1);
      expect(service.compareVersions('1.2.3-beta', '1.2.3-alpha'), 1);
    });
  });
}
