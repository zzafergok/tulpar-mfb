import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_providers.dart';
import '../config/app_config.dart';
import '../logging/logging_providers.dart';
import 'api_client.dart';
import 'app_interceptors.dart';

final dioProvider = Provider<Dio>((ref) {
  final config = ref.watch(appConfigProvider);
  final logger = ref.watch(appLoggerProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
    ),
  );

  final tokenStore = ref.watch(authTokenStoreProvider);
  dio.interceptors.addAll([
    DemoDataInterceptor(config.useDemoData),
    BearerAuthInterceptor(
      tokenSource: TokenStoreAccessTokenSource(tokenStore),
      onRefreshToken: () => ref.read(authGatewayProvider).refreshSession(),
      onUnauthenticated: () {
        ref
          ..invalidate(authUserProvider)
          ..invalidate(authStatusProvider)
          ..invalidate(currentAuthUserProvider);
      },
    ),
    NetworkRetryInterceptor(dio: dio, logger: logger),
    AppLogInterceptor(logger, config.enableLogging),
  ]);

  return dio;
});

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.watch(dioProvider));
});
