import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

class DemoDataInterceptor extends Interceptor {
  DemoDataInterceptor(this._useDemoData);

  final bool _useDemoData;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final isDemoItemsRequest = options.path == '/demo-items';

    if (!_useDemoData || !isDemoItemsRequest) {
      super.onRequest(options, handler);
      return;
    }

    unawaited(_resolveDemoItems(options, handler));
  }

  Future<void> _resolveDemoItems(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final rawJson = await rootBundle.loadString('assets/mock/demo_items.json');
    final data = jsonDecode(rawJson);

    handler.resolve(
      Response<List<dynamic>>(
        requestOptions: options,
        data: data is List ? data : const <dynamic>[],
        statusCode: 200,
      ),
    );
  }
}
