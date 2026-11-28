import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import 'app_logger.dart';
import 'error_reporter.dart';

/// Creates and initialises the app's backend-agnostic error reporting pipeline.
///
/// Custom remote error reporting adapters (e.g. Sentry or REST `/logs` sink)
/// can be registered inside `reporters` when `config.enableCrashReporting` is true.
Future<ErrorReporter> createAndInitialiseErrorReporter(
  AppConfig config, {
  AppLogger? logger,
}) async {
  final reporters = <ErrorReporter>[];

  if (config.enableLogging && logger != null) {
    reporters.add(LoggerErrorReporter(logger));
  }

  if (reporters.isEmpty) return const NoopErrorReporter();
  if (reporters.length == 1) return reporters.single;
  return CompositeErrorReporter(reporters);
}

/// Creates the app's synchronous fallback reporter.
ErrorReporter createErrorReporter(AppConfig _) {
  return const NoopErrorReporter();
}

class LoggerErrorReporter implements ErrorReporter {
  const LoggerErrorReporter(this._logger);

  final AppLogger _logger;

  @override
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  }) async {
    _logger.error(
      reason ?? 'Uncaught application error',
      error: error,
      stackTrace: stackTrace,
    );
  }

  @override
  Future<void> recordFlutterError(FlutterErrorDetails details) async {
    _logger.error(
      details.context?.toDescription() ?? 'Flutter framework error',
      error: details.exception,
      stackTrace: details.stack,
    );
  }
}
