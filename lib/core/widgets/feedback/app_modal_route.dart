import 'dart:ui' show clampDouble;

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

class AppModalRoute<T> extends PopupRoute<T> {
  AppModalRoute({
    required this.builder,
    required this.barrierDismissible,
    required this.barrierTint,
  });

  final WidgetBuilder builder;
  @override
  final bool barrierDismissible;
  final Color barrierTint;

  static final SpringSimulation _simulation = SpringSimulation(
    const SpringDescription(mass: 1, stiffness: 340, damping: 24),
    0,
    1,
    0,
  );

  @override
  Duration get transitionDuration => const Duration(milliseconds: 280);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 180);

  @override
  Color get barrierColor => barrierTint;

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return builder(context);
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
      curve: Curves.easeOutBack,
      reverseCurve: Curves.easeIn,
    );
    final springScale = Tween<double>(begin: 0.88, end: 1).animate(
      CurvedAnimation(
        parent: animation,
        curve: AppModalSpringCurve(_simulation),
      ),
    );

    return FadeTransition(
      opacity: curvedAnimation,
      child: ScaleTransition(scale: springScale, child: child),
    );
  }
}

class AppModalSpringCurve extends Curve {
  const AppModalSpringCurve(this.simulation);

  final SpringSimulation simulation;

  @override
  double transformInternal(double t) {
    return clampDouble(simulation.x(t * 0.3), 0, 1);
  }
}
