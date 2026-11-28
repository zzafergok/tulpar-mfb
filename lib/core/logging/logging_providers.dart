import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_logger.dart';
import 'error_reporter.dart';

final appLoggerProvider = Provider<AppLogger>((_) => const NoopAppLogger());

final errorReporterProvider = Provider<ErrorReporter>(
  (_) => const NoopErrorReporter(),
);
