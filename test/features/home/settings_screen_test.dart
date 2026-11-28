import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tulpar_mfb/core/config/app_config.dart';
import 'package:tulpar_mfb/core/config/flavor.dart';
import 'package:tulpar_mfb/core/localization/locale_controller.dart';
import 'package:tulpar_mfb/core/logging/app_logger.dart';
import 'package:tulpar_mfb/core/logging/error_reporter.dart';
import 'package:tulpar_mfb/core/logging/logging_providers.dart';
import 'package:tulpar_mfb/core/services/version_service.dart';
import 'package:tulpar_mfb/core/storage/app_preferences.dart';
import 'package:tulpar_mfb/core/theme/app_theme.dart';
import 'package:tulpar_mfb/features/home/presentation/screens/settings_screen.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_helpers/fakes.dart';

void main() {
  testWidgets('settings screen does not overflow in Turkish on compact width', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWithValue(
            AppConfig.forFlavor(Flavor.development),
          ),
          appPreferencesProvider.overrideWithValue(
            FakeAppPreferences(
              initialLocaleCode: 'tr',
              initialThemeMode: ThemeMode.dark,
            ),
          ),
          appLoggerProvider.overrideWithValue(const NoopAppLogger()),
          errorReporterProvider.overrideWithValue(const NoopErrorReporter()),
          versionServiceProvider.overrideWithValue(
            FakeVersionService(currentVersionLabel: '1.1.0+2'),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: ThemeMode.dark,
          locale: const Locale('tr'),
          supportedLocales: AppLocaleSupport.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const SettingsScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Uygulama Durumunu Sıfırla'), findsOneWidget);
  });
}
