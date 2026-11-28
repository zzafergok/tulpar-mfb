import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tulpar_mfb/core/localization/locale_controller.dart';
import 'package:tulpar_mfb/core/storage/app_preferences.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_helpers/fakes.dart';

void main() {
  late FakeAppPreferences fakePreferences;

  ProviderContainer createContainer({String? initialLocale}) {
    fakePreferences = FakeAppPreferences(initialLocaleCode: initialLocale);
    final container = ProviderContainer(
      overrides: [appPreferencesProvider.overrideWithValue(fakePreferences)],
    );
    addTearDown(container.dispose);
    return container;
  }

  group('LocaleController', () {
    test(
      'should initialize with fallback locale when no stored code exists',
      () {
        final container = createContainer();
        final locale = container.read(localeControllerProvider);

        expect(locale, AppLocaleSupport.fallback());
      },
    );

    test('should initialize with stored locale when valid', () {
      final container = createContainer(initialLocale: 'tr');
      final locale = container.read(localeControllerProvider);

      expect(locale.languageCode, 'tr');
    });

    test('should update state and persist when update is called', () async {
      final container = createContainer(initialLocale: 'en');
      final controller = container.read(localeControllerProvider.notifier);

      await controller.update(const Locale('tr'));

      expect(container.read(localeControllerProvider).languageCode, 'tr');
      expect(fakePreferences.localeCode, 'tr');
    });
  });
}
