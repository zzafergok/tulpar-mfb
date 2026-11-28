import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../logging/logging_providers.dart';
import 'analytics_service.dart';

final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  return createAnalyticsService(
    ref.watch(appConfigProvider),
    logger: ref.watch(appLoggerProvider),
  );
});
