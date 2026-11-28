import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tulpar_mfb/core/app_state/app_startup_controller.dart';
import 'package:tulpar_mfb/core/storage/app_preferences.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_helpers/fakes.dart';

void main() {
  late FakeAppPreferences fakePreferences;

  ProviderContainer createContainer() {
    fakePreferences = FakeAppPreferences();
    final container = ProviderContainer(
      overrides: [appPreferencesProvider.overrideWithValue(fakePreferences)],
    );
    addTearDown(container.dispose);
    return container;
  }

  group('AppStartupController', () {
    test('starts in initial state and can be completed', () {
      final container = createContainer();

      expect(
        container.read(appStartupControllerProvider),
        AppStartupStatus.initial,
      );

      container
          .read(appStartupControllerProvider.notifier)
          .completeInitialCheck();

      expect(
        container.read(appStartupControllerProvider),
        AppStartupStatus.ready,
      );
    });
  });

  group('OnboardingCompletionController', () {
    test('reads false by default', () {
      final container = createContainer();

      expect(container.read(onboardingCompletionControllerProvider), false);
    });

    test('complete and reset persist state', () async {
      final container = createContainer();
      final controller = container.read(
        onboardingCompletionControllerProvider.notifier,
      );

      await controller.complete();
      expect(container.read(onboardingCompletionControllerProvider), true);

      await controller.reset();
      expect(container.read(onboardingCompletionControllerProvider), false);
    });
  });
}
