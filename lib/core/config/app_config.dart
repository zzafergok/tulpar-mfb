import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'flavor.dart';

/// Uygulama genelinde environment ve compile-time flag'leri taşır.
///
/// Network, backend auth, logging ve debug-only araçlar aynı merkezden okunur.
class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.apiBaseUrl,
    required this.versionConfigUrl,
    required this.enableLogging,
    required this.enableAnalytics,
    required this.enableCrashReporting,
    required this.useDemoData,
    required this.showExplorer,
    this.useDemoAuth = false,
  });

  factory AppConfig.forFlavor(Flavor flavor) {
    const apiBaseUrlOverride = String.fromEnvironment('API_BASE_URL');
    const versionConfigUrlOverride = String.fromEnvironment(
      'VERSION_CONFIG_URL',
    );
    const enableAnalyticsOverride = bool.fromEnvironment('ENABLE_ANALYTICS');
    const enableCrashReportingOverride = bool.fromEnvironment(
      'ENABLE_CRASH_REPORTING',
    );
    const useRestAuthOverride = bool.fromEnvironment('USE_REST_AUTH');

    return AppConfig(
      flavor: flavor,
      apiBaseUrl: apiBaseUrlOverride.isNotEmpty
          ? apiBaseUrlOverride
          : switch (flavor) {
              Flavor.development => 'http://localhost:3001/api/v1',
              Flavor.staging => 'https://staging.api.local/api/v1',
              Flavor.production => 'https://api.local/api/v1',
            },
      versionConfigUrl: versionConfigUrlOverride.isNotEmpty
          ? versionConfigUrlOverride
          : switch (flavor) {
              Flavor.development => '',
              Flavor.staging => '',
              Flavor.production => '',
            },
      enableLogging: flavor != Flavor.production,
      enableAnalytics: flavor == Flavor.production || enableAnalyticsOverride,
      enableCrashReporting:
          flavor == Flavor.production || enableCrashReportingOverride,
      useDemoData: flavor == Flavor.development,
      showExplorer: flavor != Flavor.production && kDebugMode,
      useDemoAuth:
          flavor == Flavor.development &&
          !useRestAuthOverride &&
          apiBaseUrlOverride.isEmpty,
    );
  }

  final Flavor flavor;
  final String apiBaseUrl;
  final String versionConfigUrl;
  final bool enableLogging;
  final bool enableAnalytics;
  final bool enableCrashReporting;
  final bool useDemoData;
  final bool showExplorer;
  final bool useDemoAuth;
}

final appConfigProvider = Provider<AppConfig>(
  (_) => throw UnimplementedError(
    'appConfigProvider must be overridden in bootstrap. '
    'Use: appConfigProvider.overrideWithValue(config)',
  ),
);
