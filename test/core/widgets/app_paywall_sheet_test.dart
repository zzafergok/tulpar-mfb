import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/payments/payment_gateway.dart';
import 'package:tulpar_mfb/core/payments/payment_providers.dart';
import 'package:tulpar_mfb/core/theme/app_theme.dart';
import 'package:tulpar_mfb/core/widgets/compound/app_paywall_sheet.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

void main() {
  testWidgets('AppPaywallSheet renders title, features, and plans', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          paymentGatewayProvider.overrideWithValue(DemoPaymentGateway()),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: const Scaffold(body: AppPaywallSheet()),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Upgrade to Pro'), findsOneWidget);
    expect(find.text('Unlimited access to all features'), findsOneWidget);
    expect(find.text('Monthly'), findsOneWidget);
    expect(find.text('Annual Pro'), findsOneWidget);
    expect(find.text('Restore Purchases'), findsOneWidget);
  });
}
