import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/app_state/app_startup_controller.dart';
import '../../core/auth/auth_providers.dart';
import '../screens/not_found_screen.dart';
import 'app_route_data.dart';
import 'app_routes.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final goRouterProvider = Provider<GoRouter>((ref) {
  final startupStatus = ref.watch(appStartupControllerProvider);
  final onboardingCompleted = ref.watch(onboardingCompletionControllerProvider);
  final authStatus = ref.watch(authStatusProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: RoutePaths.splash,
    routes: $appRoutes,
    errorBuilder: (context, state) =>
        NotFoundScreen(location: state.uri.toString()),

    // Startup veya onboarding durumu değiştiğinde redirect mekanizmasını tetikler.
    refreshListenable: _RouterListenable(ref),

    redirect: (context, state) {
      final isSplash = state.matchedLocation == RoutePaths.splash;
      final isOnboarding = state.matchedLocation == RoutePaths.onboarding;
      final isLogin = state.matchedLocation == RoutePaths.login;

      if (startupStatus == AppStartupStatus.initial) {
        return isSplash ? null : RoutePaths.splash;
      }

      if (!onboardingCompleted) {
        if (isOnboarding) return null;
        return RoutePaths.onboarding;
      }

      if (authStatus == AuthStatus.unknown) {
        return isSplash ? null : RoutePaths.splash;
      }

      if (authStatus == AuthStatus.unauthenticated) {
        return isLogin ? null : RoutePaths.login;
      }

      if (isSplash || isOnboarding || isLogin) {
        return RoutePaths.home;
      }

      return null;
    },
  );
});

/// GoRouter'ın Riverpod provider'larındaki değişimleri dinleyebilmesi için
/// ChangeNotifier köprüsü.
class _RouterListenable extends ChangeNotifier {
  _RouterListenable(this._ref) {
    _ref
      ..listen(appStartupControllerProvider, (_, __) => notifyListeners())
      ..listen(
        onboardingCompletionControllerProvider,
        (_, __) => notifyListeners(),
      )
      ..listen(authStatusProvider, (_, __) => notifyListeners());
  }

  final Ref _ref;
}
