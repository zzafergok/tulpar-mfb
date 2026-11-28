import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/app_preference_keys.dart';

abstract interface class AppPreferences {
  String? get localeCode;
  ThemeMode get themeMode;
  bool? getBool(String key);
  String? getString(String key);

  Future<void> setBool(String key, bool value);
  Future<void> setLocaleCode(String? value);
  Future<void> setThemeMode(ThemeMode themeMode);
  Future<void> setString(String key, String value);
  Future<void> remove(String key);
}

class SharedPreferencesAppPreferences implements AppPreferences {
  SharedPreferencesAppPreferences(this._preferences);

  final SharedPreferences _preferences;

  @override
  String? get localeCode =>
      _preferences.getString(AppPreferenceKeys.localeCode);

  @override
  ThemeMode get themeMode {
    final rawValue = _preferences.getString(AppPreferenceKeys.themeMode);
    return switch (rawValue) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  @override
  bool? getBool(String key) => _preferences.getBool(key);

  @override
  String? getString(String key) => _preferences.getString(key);

  @override
  Future<void> setBool(String key, bool value) async {
    await _preferences.setBool(key, value);
  }

  @override
  Future<void> setLocaleCode(String? value) async {
    if (value == null || value.isEmpty) {
      await _preferences.remove(AppPreferenceKeys.localeCode);
      return;
    }

    await _preferences.setString(AppPreferenceKeys.localeCode, value);
  }

  @override
  Future<void> setThemeMode(ThemeMode themeMode) async {
    final value = switch (themeMode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _preferences.setString(AppPreferenceKeys.themeMode, value);
  }

  @override
  Future<void> setString(String key, String value) async {
    await _preferences.setString(key, value);
  }

  @override
  Future<void> remove(String key) async {
    await _preferences.remove(key);
  }
}

final appPreferencesProvider = Provider<AppPreferences>(
  (_) => throw UnimplementedError('AppPreferences must be overridden.'),
);
