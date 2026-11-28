import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tulpar_mfb/core/auth/auth_providers.dart';
import 'package:tulpar_mfb/core/localization/locale_controller.dart';
import 'package:tulpar_mfb/core/theme/app_theme.dart';
import 'package:tulpar_mfb/features/home/presentation/screens/profile_screen.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'ProfileScreen renders slivers and tabs without layout exceptions',
    (tester) async {
      tester.view.physicalSize = const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const testUser = AuthUser(
        id: 'usr-123',
        email: 'test@example.com',
        displayName: 'Alex Rivers',
        providerIds: ['password'],
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [currentAuthUserProvider.overrideWith((ref) => testUser)],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: ThemeMode.dark,
            locale: const Locale('en'),
            supportedLocales: AppLocaleSupport.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const ProfileScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Alex Rivers'), findsOneWidget);
      expect(find.text('test@example.com'), findsOneWidget);

      // Verify stats
      expect(find.text('42'), findsOneWidget);
      expect(find.text('1.2k'), findsOneWidget);

      // Tap second tab (Completed)
      await tester.tap(find.text('Completed'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );
}
