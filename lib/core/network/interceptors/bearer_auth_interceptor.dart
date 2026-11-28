import 'dart:async';

import 'package:dio/dio.dart';

import '../../auth/auth_token_store.dart';

abstract interface class AccessTokenSource {
  Future<String?> readAccessToken();
}

class TokenStoreAccessTokenSource implements AccessTokenSource {
  const TokenStoreAccessTokenSource(this._tokenStore);

  final AuthTokenStore _tokenStore;

  @override
  Future<String?> readAccessToken() => _tokenStore.readAccessToken();
}

/// Attaches the stored JWT Bearer token to outgoing requests and refreshes it
/// once on `401 Unauthorized` responses before notifying [onUnauthenticated].
class BearerAuthInterceptor extends Interceptor {
  BearerAuthInterceptor({
    required AccessTokenSource tokenSource,
    this.onRefreshToken,
    this.onUnauthenticated,
    Dio? retryDio,
  }) : _tokenSource = tokenSource,
       _retryDio = retryDio;

  static const _retryFlagKey = '_tulparAuthRetried';

  final AccessTokenSource _tokenSource;
  final Future<String?> Function()? onRefreshToken;
  final FutureOr<void> Function()? onUnauthenticated;
  final Dio? _retryDio;

  Future<String?>? _pendingRefresh;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!options.headers.containsKey('Authorization')) {
      try {
        final token = await _tokenSource.readAccessToken();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
      } on Object catch (_) {
        // Proceed unauthenticated so backend enforces access control.
      }
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      handler.next(err);
      return;
    }

    final alreadyRetried = err.requestOptions.extra[_retryFlagKey] == true;
    final refreshCallback = onRefreshToken;

    if (!alreadyRetried && refreshCallback != null) {
      final newToken = await _refreshCoalesced(refreshCallback);
      if (newToken != null && newToken.isNotEmpty) {
        try {
          final retriedOptions = err.requestOptions.copyWith(
            headers: <String, dynamic>{
              ...err.requestOptions.headers,
              'Authorization': 'Bearer $newToken',
            },
            extra: <String, dynamic>{
              ...err.requestOptions.extra,
              _retryFlagKey: true,
            },
          );
          final client = _retryDio ?? Dio();
          final response = await client.fetch<dynamic>(retriedOptions);
          handler.resolve(response);
          return;
        } on DioException catch (retryError) {
          if (retryError.response?.statusCode == 401) {
            await onUnauthenticated?.call();
          }
          handler.next(retryError);
          return;
        } on Object catch (_) {
          // Fall through to unauthenticated handling.
        }
      }
    }

    await onUnauthenticated?.call();
    handler.next(err);
  }

  Future<String?> _refreshCoalesced(Future<String?> Function() refreshCallback) {
    final existing = _pendingRefresh;
    if (existing != null) return existing;

    final future = () async {
      try {
        return await refreshCallback();
      } on Object catch (_) {
        return null;
      } finally {
        _pendingRefresh = null;
      }
    }();

    _pendingRefresh = future;
    return future;
  }
}
