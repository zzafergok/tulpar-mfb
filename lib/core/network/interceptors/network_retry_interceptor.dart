import 'dart:async';

import 'package:dio/dio.dart';

import '../../logging/app_logger.dart';

class NetworkRetryPolicy {
  const NetworkRetryPolicy({
    this.maxAttempts = 3,
    this.baseDelay = const Duration(milliseconds: 250),
  });

  final int maxAttempts;
  final Duration baseDelay;

  bool shouldRetry(DioException error, int attempt) {
    if (attempt >= maxAttempts) return false;

    final method = error.requestOptions.method.toUpperCase();
    final isIdempotent = const {'GET', 'HEAD', 'OPTIONS'}.contains(method);
    final isExplicitlyRetryable =
        error.requestOptions.extra['retryable'] == true;
    if (!isIdempotent && !isExplicitlyRetryable) return false;

    final statusCode = error.response?.statusCode;
    if (statusCode == null) {
      return error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.sendTimeout ||
          error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.unknown;
    }

    return statusCode == 408 || statusCode == 429 || statusCode >= 500;
  }

  Duration delayFor(int attempt) {
    final multiplier = 1 << (attempt - 1);
    return baseDelay * multiplier;
  }
}

class NetworkRetryInterceptor extends Interceptor {
  NetworkRetryInterceptor({
    required Dio dio,
    required AppLogger logger,
    this.policy = const NetworkRetryPolicy(),
  }) : _dio = dio,
       _logger = logger;

  final Dio _dio;
  final AppLogger _logger;
  final NetworkRetryPolicy policy;

  static const _attemptKey = 'retryAttempt';

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    unawaited(_retry(err, handler));
  }

  Future<void> _retry(DioException err, ErrorInterceptorHandler handler) async {
    final attempt = (err.requestOptions.extra[_attemptKey] as int? ?? 0) + 1;
    if (!policy.shouldRetry(err, attempt)) {
      handler.next(err);
      return;
    }

    final delay = policy.delayFor(attempt);
    _logger.warning(
      'Retrying ${err.requestOptions.method} ${err.requestOptions.uri} '
      'after ${delay.inMilliseconds}ms (attempt $attempt/${policy.maxAttempts}).',
    );
    await Future<void>.delayed(delay);

    try {
      final retryOptions = err.requestOptions..extra[_attemptKey] = attempt;
      final response = await _dio.fetch<dynamic>(retryOptions);
      handler.resolve(response);
    } on DioException catch (error) {
      handler.next(error);
    } catch (error, stackTrace) {
      handler.next(
        DioException(
          requestOptions: err.requestOptions,
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
