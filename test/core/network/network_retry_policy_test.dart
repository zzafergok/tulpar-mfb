import 'package:dio/dio.dart';
import 'package:tulpar_mfb/core/network/app_interceptors.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('retries idempotent timeout requests', () {
    const policy = NetworkRetryPolicy();
    final error = DioException(
      requestOptions: RequestOptions(method: 'GET'),
      type: DioExceptionType.connectionTimeout,
    );

    expect(policy.shouldRetry(error, 1), isTrue);
  });

  test(
    'does not retry non-idempotent requests unless explicitly retryable',
    () {
      const policy = NetworkRetryPolicy();
      final error = DioException(
        requestOptions: RequestOptions(method: 'POST'),
        type: DioExceptionType.connectionTimeout,
      );

      expect(policy.shouldRetry(error, 1), isFalse);

      error.requestOptions.extra['retryable'] = true;
      expect(policy.shouldRetry(error, 1), isTrue);
    },
  );

  test('does not retry after max attempts', () {
    const policy = NetworkRetryPolicy(maxAttempts: 2);
    final error = DioException(
      requestOptions: RequestOptions(method: 'GET'),
      type: DioExceptionType.connectionTimeout,
    );

    expect(policy.shouldRetry(error, 2), isFalse);
  });
}
