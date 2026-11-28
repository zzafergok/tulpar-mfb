import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/auth/auth_token_store.dart';
import 'package:tulpar_mfb/core/network/interceptors/bearer_auth_interceptor.dart';

class _StubHttpClientAdapter implements HttpClientAdapter {
  _StubHttpClientAdapter(this._onFetch);

  final Future<ResponseBody> Function(RequestOptions options) _onFetch;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    requests.add(options);
    return _onFetch(options);
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('attaches Bearer token from token store when missing', () async {
    final tokenStore = InMemoryAuthTokenStore();
    await tokenStore.saveSession(
      const StoredAuthSession(accessToken: 'jwt-access-token'),
    );

    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
    final adapter = _StubHttpClientAdapter((options) async {
      return ResponseBody.fromString(
        jsonEncode({'ok': true}),
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    });
    dio.httpClientAdapter = adapter;
    dio.interceptors.add(
      BearerAuthInterceptor(
        tokenSource: TokenStoreAccessTokenSource(tokenStore),
        retryDio: dio,
      ),
    );

    final response = await dio.get<Map<String, dynamic>>('/profile');

    expect(response.statusCode, 200);
    expect(
      adapter.requests.single.headers['Authorization'],
      'Bearer jwt-access-token',
    );
  });

  test('refreshes token once on 401 and retries the request', () async {
    final tokenStore = InMemoryAuthTokenStore();
    await tokenStore.saveSession(
      const StoredAuthSession(accessToken: 'stale-token'),
    );

    var refreshCount = 0;
    var unauthenticatedCalled = false;
    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
    final adapter = _StubHttpClientAdapter((options) async {
      final authHeader = options.headers['Authorization'];
      if (authHeader == 'Bearer fresh-token') {
        return ResponseBody.fromString(
          jsonEncode({'ok': true}),
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      }
      return ResponseBody.fromString(
        jsonEncode({'error': 'Unauthorized'}),
        401,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    });
    dio.httpClientAdapter = adapter;
    dio.interceptors.add(
      BearerAuthInterceptor(
        tokenSource: TokenStoreAccessTokenSource(tokenStore),
        retryDio: dio,
        onRefreshToken: () async {
          refreshCount += 1;
          await tokenStore.saveSession(
            const StoredAuthSession(accessToken: 'fresh-token'),
          );
          return 'fresh-token';
        },
        onUnauthenticated: () {
          unauthenticatedCalled = true;
        },
      ),
    );

    final response = await dio.get<Map<String, dynamic>>('/profile');

    expect(response.statusCode, 200);
    expect(refreshCount, 1);
    expect(unauthenticatedCalled, isFalse);
    expect(adapter.requests, hasLength(2));
  });

  test('invokes onUnauthenticated when refresh fails after 401', () async {
    final tokenStore = InMemoryAuthTokenStore();
    await tokenStore.saveSession(
      const StoredAuthSession(accessToken: 'stale-token'),
    );

    var unauthenticatedCalled = false;
    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'))
      ..httpClientAdapter = _StubHttpClientAdapter((_) async {
        return ResponseBody.fromString(
          jsonEncode({'error': 'Unauthorized'}),
          401,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });
    dio.interceptors.add(
      BearerAuthInterceptor(
        tokenSource: TokenStoreAccessTokenSource(tokenStore),
        retryDio: dio,
        onRefreshToken: () async => null,
        onUnauthenticated: () {
          unauthenticatedCalled = true;
        },
      ),
    );

    await expectLater(
      () => dio.get<Map<String, dynamic>>('/profile'),
      throwsA(isA<DioException>()),
    );
    expect(unauthenticatedCalled, isTrue);
  });
}
