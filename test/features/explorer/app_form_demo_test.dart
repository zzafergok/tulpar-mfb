import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tulpar_mfb/core/localization/locale_controller.dart';
import 'package:tulpar_mfb/core/storage/app_preferences.dart';
import 'package:tulpar_mfb/core/theme/app_theme.dart';
import 'package:tulpar_mfb/features/explorer/demos/app_form_demo.dart';
import 'package:tulpar_mfb/features/explorer/widgets/explorer_section_header.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_helpers/fakes.dart';

void main() {
  testWidgets(
    'AppFormDemo renders form sections and handles submit validation',
    (tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appPreferencesProvider.overrideWithValue(
              FakeAppPreferences(initialThemeMode: ThemeMode.light),
            ),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: ThemeMode.light,
            locale: const Locale('tr'),
            supportedLocales: AppLocaleSupport.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const AppFormDemo(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Form Validation Demo'), findsOneWidget);
      expect(find.byType(ExplorerSectionHeader), findsNWidgets(3));

      // Tap submit button without filling form
      final submitBtn = find.text('Kaydı Tamamla');
      expect(submitBtn, findsOneWidget);

      await tester.ensureVisible(submitBtn);
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      // Validation error messages should appear
      expect(find.text('Ad Soyad boş bırakılamaz.'), findsOneWidget);
      expect(find.text('E-posta adresi zorunludur.'), findsOneWidget);
      expect(find.text('Kullanım şartlarını onaylamalısınız.'), findsOneWidget);
    },
  );
}
