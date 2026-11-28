import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'bottom_sheet_gesture_viewport.dart';

export 'bottom_sheet_gesture_viewport.dart';

/// Tüm alt tabakaların navigatör üstü overlay akışını yöneten servis.
///
/// Açılan bottom sheet bileşenleri `AppModalRoute` benzeri özel bir popup
/// route ile açılır ve `ModalBarrier` yerine scrim animasyonunu kendi içinde
/// yönetir. Böylece alt navigasyon çubuğu da karar anında pasifize edilir.
class BottomSheetService {
  BottomSheetService._();

  static final BottomSheetService instance = BottomSheetService._();

  Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    bool isDismissible = true,
    bool enableDrag = true,
    double initialHeightFraction = 0.5,
    double maxHeightFraction = 0.9,
    bool expandWhenKeyboardShown = false,
  }) {
    final colors = Theme.of(context).colors;

    return Navigator.of(context, rootNavigator: true).push<T>(
      _BottomSheetRoute<T>(
        builder: builder,
        isDismissible: isDismissible,
        enableDrag: enableDrag,
        initialHeightFraction: initialHeightFraction,
        maxHeightFraction: maxHeightFraction,
        expandWhenKeyboardShown: expandWhenKeyboardShown,
        barrierTint: colors.bgScrim,
      ),
    );
  }
}

class _BottomSheetRoute<T> extends PopupRoute<T> {
  _BottomSheetRoute({
    required this.builder,
    required this.isDismissible,
    required this.enableDrag,
    required this.initialHeightFraction,
    required this.maxHeightFraction,
    required this.expandWhenKeyboardShown,
    required this.barrierTint,
  });

  final WidgetBuilder builder;
  final bool isDismissible;
  final bool enableDrag;
  final double initialHeightFraction;
  final double maxHeightFraction;
  final bool expandWhenKeyboardShown;
  final Color barrierTint;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 320);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 240);

  @override
  bool get barrierDismissible => isDismissible;

  @override
  Color get barrierColor => Colors.transparent;

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: isDismissible
                  ? () => Navigator.of(context).maybePop()
                  : null,
              child: AnimatedBuilder(
                animation: animation,
                builder: (context, _) {
                  return ColoredBox(
                    color: barrierTint.withValues(
                      alpha: (barrierTint.a * animation.value).clamp(0.0, 1.0),
                    ),
                  );
                },
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: BottomSheetGestureViewport(
              initialHeightFraction: initialHeightFraction,
              maxHeightFraction: maxHeightFraction,
              isDismissible: isDismissible && enableDrag,
              expandWhenKeyboardShown: expandWhenKeyboardShown,
              child: builder(context),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );

    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, 1),
        end: Offset.zero,
      ).animate(curvedAnimation),
      child: child,
    );
  }
}
