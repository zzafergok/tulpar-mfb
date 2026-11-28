import 'package:dio/dio.dart';

import '../errors/app_exception.dart';

AppException mapDioException(DioException error) {
  if (error.type == DioExceptionType.connectionTimeout ||
      error.type == DioExceptionType.receiveTimeout ||
      error.type == DioExceptionType.sendTimeout ||
      error.type == DioExceptionType.connectionError) {
    return const NetworkException('Unable to reach the server.');
  }

  if (error.type == DioExceptionType.cancel) {
    return const NetworkException('Request was cancelled.');
  }

  final statusCode = error.response?.statusCode;
  if (statusCode != null) {
    return ServerException(
      'Server responded with an invalid status code.',
      statusCode: statusCode,
    );
  }

  return UnexpectedException(error.message ?? 'Unexpected network error.');
}
