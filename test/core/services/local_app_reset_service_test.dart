import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tulpar_mfb/core/config/app_preference_keys.dart';
import 'package:tulpar_mfb/core/services/local_app_reset_service.dart';
import 'package:tulpar_mfb/core/storage/app_preferences.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_helpers/fakes.dart';

void main() {
  test('resetToDefaults clears app state preferences', () async {
    final fakePreferences = FakeAppPreferences(
      initialLocaleCode: 'tr',
      initialThemeMode: ThemeMode.dark,
      initialBools: {
        AppPreferenceKeys.onboardingCompleted: true,
        AppPreferenceKeys.notificationsEnabled: false,
      },
    );
    final container = ProviderContainer(
      overrides: [appPreferencesProvider.overrideWithValue(fakePreferences)],
    );
    addTearDown(container.dispose);

    await container.read(localAppResetServiceProvider).resetToDefaults();

    expect(fakePreferences.localeCode, isNull);
    expect(fakePreferences.themeMode, ThemeMode.system);
    expect(
      fakePreferences.getBool(AppPreferenceKeys.onboardingCompleted),
      false,
    );
    expect(
      fakePreferences.getBool(AppPreferenceKeys.notificationsEnabled),
      true,
    );
  });
}
