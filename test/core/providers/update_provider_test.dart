import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/models/app_version_config.dart';
import 'package:tulpar_mfb/core/providers/update_provider.dart';
import 'package:tulpar_mfb/core/services/version_service.dart';

import '../../test_helpers/fakes.dart';

void main() {
  test(
    'updateStatus marks update required when current version is below minimum',
    () async {
      final container = ProviderContainer(
        overrides: [
          versionServiceProvider.overrideWithValue(
            FakeVersionService(
              versionConfig: const AppVersionConfig(
                minVersion: '2.0.0',
                latestVersion: '2.1.0',
                storeUrl: 'https://example.com/store',
              ),
            ),
          ),
        ],
      );
      addTearDown(container.dispose);

      final status = await container.read(updateStatusProvider.future);

      expect(status.isUpdateRequired, isTrue);
      expect(status.isUpdateAvailable, isTrue);
      expect(status.storeUrl, 'https://example.com/store');
    },
  );

  test('updateStatus returns defaults when no remote config exists', () async {
    final container = ProviderContainer(
      overrides: [
        versionServiceProvider.overrideWithValue(FakeVersionService()),
      ],
    );
    addTearDown(container.dispose);

    final status = await container.read(updateStatusProvider.future);

    expect(status.isUpdateRequired, isFalse);
    expect(status.isUpdateAvailable, isFalse);
    expect(status.storeUrl, isNull);
  });
}
