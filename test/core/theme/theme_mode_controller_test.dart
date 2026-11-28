import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tulpar_mfb/core/storage/app_preferences.dart';
import 'package:tulpar_mfb/core/theme/theme_mode_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_helpers/fakes.dart';

void main() {
  late FakeAppPreferences fakePreferences;

  ProviderContainer createContainer({
    ThemeMode initialTheme = ThemeMode.system,
  }) {
    fakePreferences = FakeAppPreferences(initialThemeMode: initialTheme);
    final container = ProviderContainer(
      overrides: [appPreferencesProvider.overrideWithValue(fakePreferences)],
    );
    addTearDown(container.dispose);
    return container;
  }

  group('ThemeModeController', () {
    test('should initialize with system theme by default', () {
      final container = createContainer();
      final themeMode = container.read(themeModeControllerProvider);

      expect(themeMode, ThemeMode.system);
    });

    test('should initialize with stored theme mode', () {
      final container = createContainer(initialTheme: ThemeMode.dark);
      // FakeAppPreferences needs to be told 'dark' in its internal map or via initialThemeMode
      // My createContainer passes it as initialThemeMode.
      final themeMode = container.read(themeModeControllerProvider);

      expect(themeMode, ThemeMode.dark);
    });

    test('should update state and persist when update is called', () async {
      final container = createContainer(initialTheme: ThemeMode.light);
      final controller = container.read(themeModeControllerProvider.notifier);

      await controller.update(ThemeMode.dark);

      expect(container.read(themeModeControllerProvider), ThemeMode.dark);
      expect(fakePreferences.themeMode, ThemeMode.dark);
    });
  });
}
