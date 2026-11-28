import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/auth/auth_gateway.dart';
import 'package:tulpar_mfb/core/auth/auth_token_store.dart';

class _StubAdapter implements HttpClientAdapter {
  _StubAdapter(this._handler);

  final Future<ResponseBody> Function(RequestOptions options) _handler;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    requests.add(options);
    return _handler(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _jsonResponse(Map<String, dynamic> body, {int statusCode = 200}) {
  return ResponseBody.fromString(
    jsonEncode(body),
    statusCode,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}

void main() {
  test('signInWithEmail stores TULPAR-BN envelope tokens and user', () async {
    final store = InMemoryAuthTokenStore();
    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com/api/v1'))
      ..httpClientAdapter = _StubAdapter((options) async {
        if (options.path == '/auth/login') {
          return _jsonResponse({
            'success': true,
            'data': {
              'user': {
                'id': 'usr_1',
                'email': 'zafer@tulpar.dev',
                'name': 'Zafer',
                'role': 'admin',
              },
              'tokens': {
                'accessToken': 'access-123',
                'refreshToken': 'refresh-456',
              },
            },
          });
        }
        return _jsonResponse({}, statusCode: 404);
      });

    final gateway = RestAuthGateway(dio: dio, tokenStore: store);
    final user = await gateway.signInWithEmail(
      email: 'zafer@tulpar.dev',
      password: 'Password123!',
    );

    expect(user?.id, 'usr_1');
    expect(user?.role, 'admin');
    expect(await store.readAccessToken(), 'access-123');
    expect(await store.readRefreshToken(), 'refresh-456');
  });

  test('refreshSession rotates tokens and updates secure store', () async {
    final store = InMemoryAuthTokenStore();
    await store.saveSession(
      const StoredAuthSession(
        accessToken: 'expired-access',
        refreshToken: 'old-refresh',
      ),
    );

    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com/api/v1'))
      ..httpClientAdapter = _StubAdapter((options) async {
        if (options.path == '/auth/me') {
          return _jsonResponse({
            'data': {
              'id': 'usr_1',
              'email': 'zafer@tulpar.dev',
            },
          });
        }
        if (options.path == '/auth/refresh') {
          return _jsonResponse({
            'data': {
              'accessToken': 'fresh-access',
              'refreshToken': 'fresh-refresh',
            },
          });
        }
        return _jsonResponse({}, statusCode: 404);
      });

    final gateway = RestAuthGateway(dio: dio, tokenStore: store);
    final newToken = await gateway.refreshSession();

    expect(newToken, 'fresh-access');
    expect(await store.readAccessToken(), 'fresh-access');
    expect(await store.readRefreshToken(), 'fresh-refresh');
  });

  test('signOut posts logout and clears local token store', () async {
    final store = InMemoryAuthTokenStore();
    await store.saveSession(
      const StoredAuthSession(
        accessToken: 'access-1',
        refreshToken: 'refresh-1',
      ),
    );

    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com/api/v1'));
    final adapter = _StubAdapter((_) async => _jsonResponse({'success': true}));
    dio.httpClientAdapter = adapter;

    final gateway = RestAuthGateway(dio: dio, tokenStore: store);
    await gateway.signOut();

    expect(adapter.requests.any((r) => r.path == '/auth/logout'), isTrue);
    expect(await store.readAccessToken(), isNull);
    expect(await store.readRefreshToken(), isNull);
    expect(gateway.currentUser, isNull);
  });
}
