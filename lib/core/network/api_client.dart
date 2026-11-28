import 'package:dio/dio.dart';

import '../errors/app_exception.dart';
import 'dio_exception_mapper.dart';

abstract interface class ApiClientInterface {
  /// Returns a new CancelToken that can be used to cancel requests.
  CancelToken newCancelToken();

  /// Performs a GET request expecting a list response.
  ///
  /// Throws [AppException] if the request fails or [UnexpectedException] for generic errors.
  Future<Response<List<dynamic>>> getList(
    String path, {
    CancelToken? cancelToken,
    Map<String, dynamic>? queryParameters,
  });

  /// Performs a GET request expecting a map (single object) response.
  ///
  /// Throws [AppException] if the request fails or [UnexpectedException] for generic errors.
  Future<Response<Map<String, dynamic>>> getOne(
    String path, {
    CancelToken? cancelToken,
    Map<String, dynamic>? queryParameters,
  });

  /// Performs a POST request with the provided data.
  ///
  /// Throws [AppException] if the request fails or [UnexpectedException] for generic errors.
  Future<Response<Map<String, dynamic>>> post(
    String path, {
    Object? data,
    CancelToken? cancelToken,
  });

  /// Performs a PUT request with the provided data.
  ///
  /// Throws [AppException] if the request fails or [UnexpectedException] for generic errors.
  Future<Response<Map<String, dynamic>>> put(
    String path, {
    Object? data,
    CancelToken? cancelToken,
  });

  /// Performs a PATCH request with the provided data.
  ///
  /// Throws [AppException] if the request fails or [UnexpectedException] for generic errors.
  Future<Response<Map<String, dynamic>>> patch(
    String path, {
    Object? data,
    CancelToken? cancelToken,
  });

  /// Performs a DELETE request.
  ///
  /// Throws [AppException] if the request fails or [UnexpectedException] for generic errors.
  Future<Response<void>> delete(String path, {CancelToken? cancelToken});

  /// Performs a POST request with multipart/form-data for file uploads.
  ///
  /// Throws [AppException] if the request fails or [UnexpectedException] for generic errors.
  Future<Response<Map<String, dynamic>>> postForm(
    String path,
    FormData data, {
    CancelToken? cancelToken,
  });
}

class ApiClient implements ApiClientInterface {
  ApiClient(this._dio);

  final Dio _dio;

  @override
  CancelToken newCancelToken() => CancelToken();

  @override
  Future<Response<List<dynamic>>> getList(
    String path, {
    CancelToken? cancelToken,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.get<List<dynamic>>(
        path,
        cancelToken: cancelToken,
        queryParameters: queryParameters,
      );
    } on DioException catch (error) {
      throw mapDioException(error);
    } on AppException {
      rethrow;
    } catch (error) {
      throw UnexpectedException(error.toString());
    }
  }

  @override
  Future<Response<Map<String, dynamic>>> getOne(
    String path, {
    CancelToken? cancelToken,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.get<Map<String, dynamic>>(
        path,
        cancelToken: cancelToken,
        queryParameters: queryParameters,
      );
    } on DioException catch (error) {
      throw mapDioException(error);
    } on AppException {
      rethrow;
    } catch (error) {
      throw UnexpectedException(error.toString());
    }
  }

  @override
  Future<Response<Map<String, dynamic>>> post(
    String path, {
    Object? data,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.post<Map<String, dynamic>>(
        path,
        data: data,
        cancelToken: cancelToken,
      );
    } on DioException catch (error) {
      throw mapDioException(error);
    } on AppException {
      rethrow;
    } catch (error) {
      throw UnexpectedException(error.toString());
    }
  }

  @override
  Future<Response<Map<String, dynamic>>> put(
    String path, {
    Object? data,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.put<Map<String, dynamic>>(
        path,
        data: data,
        cancelToken: cancelToken,
      );
    } on DioException catch (error) {
      throw mapDioException(error);
    } on AppException {
      rethrow;
    } catch (error) {
      throw UnexpectedException(error.toString());
    }
  }

  @override
  Future<Response<Map<String, dynamic>>> patch(
    String path, {
    Object? data,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.patch<Map<String, dynamic>>(
        path,
        data: data,
        cancelToken: cancelToken,
      );
    } on DioException catch (error) {
      throw mapDioException(error);
    } on AppException {
      rethrow;
    } catch (error) {
      throw UnexpectedException(error.toString());
    }
  }

  @override
  Future<Response<void>> delete(String path, {CancelToken? cancelToken}) async {
    try {
      return await _dio.delete<void>(path, cancelToken: cancelToken);
    } on DioException catch (error) {
      throw mapDioException(error);
    } on AppException {
      rethrow;
    } catch (error) {
      throw UnexpectedException(error.toString());
    }
  }

  @override
  Future<Response<Map<String, dynamic>>> postForm(
    String path,
    FormData data, {
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.post<Map<String, dynamic>>(
        path,
        data: data,
        cancelToken: cancelToken,
      );
    } on DioException catch (error) {
      throw mapDioException(error);
    } on AppException {
      rethrow;
    } catch (error) {
      throw UnexpectedException(error.toString());
    }
  }
}
