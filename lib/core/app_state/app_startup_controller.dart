import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/app_preference_keys.dart';
import '../storage/app_preferences.dart';

part 'app_startup_controller.g.dart';

enum AppStartupStatus { initial, ready }

@riverpod
class AppStartupController extends _$AppStartupController {
  @override
  AppStartupStatus build() {
    return AppStartupStatus.initial;
  }

  void completeInitialCheck() {
    state = AppStartupStatus.ready;
  }
}

@riverpod
class OnboardingCompletionController extends _$OnboardingCompletionController {
  @override
  bool build() {
    return ref
            .watch(appPreferencesProvider)
            .getBool(AppPreferenceKeys.onboardingCompleted) ??
        false;
  }

  Future<void> complete() async {
    state = true;
    await ref
        .read(appPreferencesProvider)
        .setBool(AppPreferenceKeys.onboardingCompleted, true);
  }

  Future<void> reset() async {
    state = false;
    await ref
        .read(appPreferencesProvider)
        .setBool(AppPreferenceKeys.onboardingCompleted, false);
  }
}
