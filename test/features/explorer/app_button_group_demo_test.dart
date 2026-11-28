import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tulpar_mfb/core/localization/locale_controller.dart';
import 'package:tulpar_mfb/core/storage/app_preferences.dart';
import 'package:tulpar_mfb/core/theme/app_theme.dart';
import 'package:tulpar_mfb/features/explorer/demos/app_button_group_demo.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_helpers/fakes.dart';

void main() {
  testWidgets(
    'AppButtonGroupDemo renders ExplorerDemoScaffold, app bar and controls',
    (tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appPreferencesProvider.overrideWithValue(
              FakeAppPreferences(initialThemeMode: ThemeMode.dark),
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
            home: const AppButtonGroupDemo(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('AppButtonGroup'), findsOneWidget);
      expect(find.textContaining('JOINED'), findsWidgets);
      expect(find.text('Gün'), findsOneWidget);

      // Tap single selection button 'Hafta'
      await tester.tap(find.text('Hafta'));
      await tester.pumpAndSettle();

      expect(find.text('Seçili: Week'), findsOneWidget);
    },
  );
}
