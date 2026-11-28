import 'package:flutter/foundation.dart';

abstract interface class ErrorReporter {
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  });

  Future<void> recordFlutterError(FlutterErrorDetails details);
}

class CompositeErrorReporter implements ErrorReporter {
  const CompositeErrorReporter(this._reporters);

  final List<ErrorReporter> _reporters;

  @override
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  }) async {
    await Future.wait(
      _reporters.map(
        (reporter) => reporter.recordError(error, stackTrace, reason: reason),
      ),
    );
  }

  @override
  Future<void> recordFlutterError(FlutterErrorDetails details) async {
    await Future.wait(
      _reporters.map((reporter) => reporter.recordFlutterError(details)),
    );
  }
}

class NoopErrorReporter implements ErrorReporter {
  const NoopErrorReporter();

  @override
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  }) async {}

  @override
  Future<void> recordFlutterError(FlutterErrorDetails details) async {}
}
