import 'package:dio/dio.dart';
import 'package:tulpar_mfb/core/errors/app_exception.dart';
import 'package:tulpar_mfb/core/network/dio_exception_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('mapDioException', () {
    test('maps timeout to NetworkException', () {
      final exception = DioException(
        requestOptions: RequestOptions(),
        type: DioExceptionType.connectionTimeout,
      );

      final result = mapDioException(exception);

      expect(result, isA<NetworkException>());
    });

    test('maps bad response to ServerException', () {
      final exception = DioException.badResponse(
        statusCode: 500,
        requestOptions: RequestOptions(),
        response: Response<dynamic>(
          requestOptions: RequestOptions(),
          statusCode: 500,
        ),
      );

      final result = mapDioException(exception);

      expect(result, isA<ServerException>());
    });
  });
}
