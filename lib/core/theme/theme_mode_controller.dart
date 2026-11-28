import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../storage/app_preferences.dart';

part 'theme_mode_controller.g.dart';

@riverpod
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() {
    return ref.watch(appPreferencesProvider).themeMode;
  }

  Future<void> update(ThemeMode themeMode) async {
    state = themeMode;
    await ref.read(appPreferencesProvider).setThemeMode(themeMode);
  }
}
