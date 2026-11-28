import 'package:dio/dio.dart';
import 'package:tulpar_mfb/app/app.dart';
import 'package:tulpar_mfb/app/shell/app_shell.dart';
import 'package:tulpar_mfb/core/auth/auth_providers.dart';
import 'package:tulpar_mfb/core/config/app_config.dart';
import 'package:tulpar_mfb/core/config/flavor.dart';
import 'package:tulpar_mfb/core/logging/app_logger.dart';
import 'package:tulpar_mfb/core/logging/error_reporter.dart';
import 'package:tulpar_mfb/core/logging/logging_providers.dart';
import 'package:tulpar_mfb/core/network/api_client.dart';
import 'package:tulpar_mfb/core/network/network_providers.dart';
import 'package:tulpar_mfb/core/storage/app_preferences.dart';
import 'package:tulpar_mfb/core/widgets/index.dart';
import 'package:tulpar_mfb/features/auth/presentation/screens/login_screen.dart';
import 'package:tulpar_mfb/features/home/presentation/screens/home_screen.dart';
import 'package:tulpar_mfb/features/home/presentation/screens/onboarding_screen.dart';
import 'package:tulpar_mfb/features/home/presentation/screens/splash_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../test/test_helpers/fakes.dart';

const _skipOnboardingText = 'SKIP';
const _googleSignInText = 'CONTINUE WITH GOOGLE';
const _homeGreetingText = 'Good morning,';

Future<void> _pumpRouteTransition(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 800));
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('app launches and completes the first-run auth flow', (
    tester,
  ) async {
    final authGateway = FakeAuthGateway();
    addTearDown(authGateway.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWithValue(
            AppConfig.forFlavor(Flavor.development),
          ),
          appPreferencesProvider.overrideWithValue(
            FakeAppPreferences(initialLocaleCode: 'en'),
          ),
          authGatewayProvider.overrideWithValue(authGateway),
          appLoggerProvider.overrideWithValue(const NoopAppLogger()),
          errorReporterProvider.overrideWithValue(const NoopErrorReporter()),
          apiClientProvider.overrideWithValue(ApiClient(Dio())),
          dioProvider.overrideWithValue(Dio()),
          imageWidgetBuilderProvider.overrideWithValue(testImageWidgetBuilder),
        ],
        child: const FlutterTemplateApp(),
      ),
    );

    await tester.pump();

    expect(find.byType(SplashScreen), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2600));
    await _pumpRouteTransition(tester);

    expect(find.byType(OnboardingScreen), findsOneWidget);
    await tester.tap(find.text(_skipOnboardingText));
    await _pumpRouteTransition(tester);

    expect(find.byType(LoginScreen), findsOneWidget);
    await tester.tap(find.text(_googleSignInText));
    await _pumpRouteTransition(tester);

    expect(find.byType(AppShell), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text(_homeGreetingText), findsOneWidget);
  });
}
