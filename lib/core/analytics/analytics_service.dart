import '../config/app_config.dart';
import '../logging/app_logger.dart';

abstract interface class AnalyticsService {
  Future<void> logEvent(String name, {Map<String, Object>? parameters});

  Future<void> setUserId(String? userId);

  Future<void> setDefaultParameters(Map<String, Object> parameters);
}

class ConsoleAnalyticsService implements AnalyticsService {
  const ConsoleAnalyticsService(this._logger);

  final AppLogger _logger;

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    _logger.debug('Analytics event: $name ${parameters ?? const {}}');
  }

  @override
  Future<void> setDefaultParameters(Map<String, Object> parameters) async {
    _logger.debug('Analytics default params updated: ${parameters.keys.toList()}');
  }

  @override
  Future<void> setUserId(String? userId) async {
    _logger.debug('Analytics userId updated: ${userId ?? 'null'}');
  }
}

class NoopAnalyticsService implements AnalyticsService {
  const NoopAnalyticsService();

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {}

  @override
  Future<void> setDefaultParameters(Map<String, Object> parameters) async {}

  @override
  Future<void> setUserId(String? userId) async {}
}

AnalyticsService createAnalyticsService(
  AppConfig config, {
  AppLogger? logger,
}) {
  if (!config.enableAnalytics) {
    return const NoopAnalyticsService();
  }

  if (logger != null && config.enableLogging) {
    return ConsoleAnalyticsService(logger);
  }

  return const NoopAnalyticsService();
}
