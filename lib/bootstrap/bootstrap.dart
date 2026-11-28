import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app/app.dart';
import '../core/config/app_config.dart';
import '../core/logging/app_logger.dart';
import '../core/logging/error_reporter_factory.dart';
import '../core/logging/logging_providers.dart';
import '../core/logging/provider_observer.dart';
import '../core/storage/app_preferences.dart';

Future<void> bootstrap({required AppConfig config}) async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();
  final appPreferences = SharedPreferencesAppPreferences(sharedPreferences);
  final logger = config.enableLogging
      ? ConsoleAppLogger()
      : const NoopAppLogger();

  final errorReporter = await createAndInitialiseErrorReporter(
    config,
    logger: logger,
  );

  FlutterError.onError = (details) {
    logger.error(
      'FlutterError caught by bootstrap.',
      error: details.exception,
      stackTrace: details.stack,
    );
    unawaited(errorReporter.recordFlutterError(details));
  };

  // Modern PlatformDispatcher error handling (Flutter 3.3+)
  PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
    logger.error(
      'PlatformDispatcher caught error.',
      error: error,
      stackTrace: stack,
    );
    unawaited(errorReporter.recordError(error, stack));
    return true;
  };

  await runZonedGuarded(
    () async {
      runApp(
        ProviderScope(
          overrides: [
            appConfigProvider.overrideWithValue(config),
            appPreferencesProvider.overrideWithValue(appPreferences),
            appLoggerProvider.overrideWithValue(logger),
            errorReporterProvider.overrideWithValue(errorReporter),
          ],
          observers: [AppProviderObserver(logger)],
          child: const FlutterTemplateApp(),
        ),
      );
    },
    (error, stackTrace) async {
      logger.error(
        'Uncaught zone error.',
        error: error,
        stackTrace: stackTrace,
      );
      await errorReporter.recordError(
        error,
        stackTrace,
        reason: 'runZonedGuarded',
      );
    },
  );
}
