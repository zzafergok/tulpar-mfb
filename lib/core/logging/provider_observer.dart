import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_logger.dart';

final class AppProviderObserver extends ProviderObserver {
  AppProviderObserver(this._logger);

  final AppLogger _logger;

  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    _logger.debug(
      'Provider updated: ${context.provider.name ?? context.provider.runtimeType}',
    );
  }
}
