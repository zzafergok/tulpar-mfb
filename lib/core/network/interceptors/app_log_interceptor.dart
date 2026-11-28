import 'package:dio/dio.dart';

import '../../logging/app_logger.dart';

class AppLogInterceptor extends Interceptor {
  AppLogInterceptor(this._logger, this._enableLogging);

  final AppLogger _logger;
  final bool _enableLogging;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (_enableLogging) {
      _logger.info('🌐 [REQUEST] ${options.method} ${options.uri}');
      if (options.data != null) {
        _logger.debug('📦 Data: ${options.data}');
      }
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (_enableLogging) {
      _logger.info(
        '✅ [RESPONSE] ${response.statusCode} ${response.requestOptions.uri}',
      );
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (_enableLogging) {
      _logger.error(
        '❌ [ERROR] ${err.response?.statusCode} ${err.requestOptions.uri}',
        error: err,
        stackTrace: err.stackTrace,
      );
    }
    super.onError(err, handler);
  }
}
