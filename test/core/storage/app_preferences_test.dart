import 'package:flutter/material.dart';
import 'package:tulpar_mfb/core/storage/app_preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('SharedPreferencesAppPreferences', () {
    test('persists locale and theme', () async {
      SharedPreferences.setMockInitialValues({});
      final sharedPreferences = await SharedPreferences.getInstance();
      final preferences = SharedPreferencesAppPreferences(sharedPreferences);

      await preferences.setLocaleCode('tr');
      await preferences.setThemeMode(ThemeMode.dark);

      expect(preferences.localeCode, 'tr');
      expect(preferences.themeMode, ThemeMode.dark);
    });
  });
}
