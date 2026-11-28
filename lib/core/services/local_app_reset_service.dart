import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_preference_keys.dart';
import '../storage/app_preferences.dart';

final localAppResetServiceProvider = Provider<LocalAppResetService>((ref) {
  return LocalAppResetService(ref.read(appPreferencesProvider));
});

class LocalAppResetService {
  LocalAppResetService(this._preferences);

  final AppPreferences _preferences;

  Future<void> resetToDefaults() async {
    await Future.wait<void>(AppPreferenceKeys.all.map(_preferences.remove));
    await Future.wait<void>([
      _preferences.setThemeMode(ThemeMode.system),
      _preferences.setBool(AppPreferenceKeys.onboardingCompleted, false),
      _preferences.setBool(AppPreferenceKeys.notificationsEnabled, true),
    ]);
  }
}
