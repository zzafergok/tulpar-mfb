import 'dart:ui';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';
import 'package:intl/intl.dart';

import '../logging/logging_providers.dart';
import '../storage/app_preferences.dart';

part 'locale_controller.g.dart';

class AppLocaleOption {
  const AppLocaleOption({
    required this.locale,
    required this.countryCode,
    required this.nativeLabel,
  });

  final Locale locale;
  final String countryCode;
  final String nativeLabel;

  String label(AppLocalizations l10n) {
    return switch (locale.languageCode) {
      'en' => l10n.localeEnglish,
      'tr' => l10n.localeTurkish,
      _ => nativeLabel,
    };
  }

  String get flagEmoji => String.fromCharCodes(
    countryCode.toUpperCase().codeUnits.map((codeUnit) => codeUnit + 127397),
  );
}

class AppLocaleSupport {
  static const supportedOptions = [
    AppLocaleOption(
      locale: Locale('en'),
      countryCode: 'gb',
      nativeLabel: 'English',
    ),
    AppLocaleOption(
      locale: Locale('tr'),
      countryCode: 'tr',
      nativeLabel: 'Türkçe',
    ),
  ];

  static final supportedLocales = supportedOptions
      .map((option) => option.locale)
      .toList(growable: false);

  static Locale fallback() => supportedLocales.first;

  static AppLocaleOption optionFor(Locale locale) {
    for (final option in supportedOptions) {
      if (option.locale.languageCode == locale.languageCode) {
        return option;
      }
    }
    return supportedOptions.first;
  }
}

@riverpod
class LocaleController extends _$LocaleController {
  @override
  Locale build() {
    final storedCode = ref.read(appPreferencesProvider).localeCode;
    final fallbackLocale = AppLocaleSupport.fallback();

    if (storedCode == null || storedCode.isEmpty) {
      return fallbackLocale;
    }

    for (final locale in AppLocaleSupport.supportedLocales) {
      if (locale.languageCode == storedCode) {
        return locale;
      }
    }

    final l10n = lookupAppLocalizations(fallbackLocale);
    ref
        .read(appLoggerProvider)
        .warning(
          l10n.localeControllerUnsupportedWarning(
            storedCode,
            fallbackLocale.languageCode,
          ),
        );
    return fallbackLocale;
  }

  Future<void> update(Locale locale) async {
    state = locale;
    Intl.defaultLocale = locale.languageCode;
    await ref.read(appPreferencesProvider).setLocaleCode(locale.languageCode);
  }
}
