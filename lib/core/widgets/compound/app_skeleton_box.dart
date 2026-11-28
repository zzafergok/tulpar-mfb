import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// Tüm skeleton yüzeylerinin atomic yapı taşı olan dikdörtgen placeholder'dır.
///
/// Kart, metin ve avatar skeleton'ları bu bileşenin üstüne inşa edilir.
/// Loader scope içindeyken ortak shimmer animasyonunu paylaşır.
class AppSkeletonShimmerScope extends InheritedNotifier<AnimationController> {
  const AppSkeletonShimmerScope({
    required AnimationController controller,
    required super.child,
    super.key,
  }) : super(notifier: controller);

  static AnimationController? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<AppSkeletonShimmerScope>()
        ?.notifier;
  }
}

class AppSkeletonBox extends StatelessWidget {
  const AppSkeletonBox({
    required this.width,
    required this.height,
    super.key,
    this.borderRadius = 8,
  });

  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final controller = AppSkeletonShimmerScope.maybeOf(context);
    if (controller != null) {
      return _AppSkeletonGradientSurface(
        animation: controller,
        width: width,
        height: height,
        borderRadius: borderRadius,
      );
    }

    return _StandaloneSkeletonBox(
      width: width,
      height: height,
      borderRadius: borderRadius,
    );
  }
}

class _StandaloneSkeletonBox extends StatefulWidget {
  const _StandaloneSkeletonBox({
    required this.width,
    required this.height,
    required this.borderRadius,
  });

  final double width;
  final double height;
  final double borderRadius;

  @override
  State<_StandaloneSkeletonBox> createState() => _StandaloneSkeletonBoxState();
}

class _StandaloneSkeletonBoxState extends State<_StandaloneSkeletonBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _AppSkeletonGradientSurface(
      animation: _controller,
      width: widget.width,
      height: widget.height,
      borderRadius: widget.borderRadius,
    );
  }
}

class _AppSkeletonGradientSurface extends StatelessWidget {
  const _AppSkeletonGradientSurface({
    required this.animation,
    required this.width,
    required this.height,
    required this.borderRadius,
  });

  final Animation<double> animation;
  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;

    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final progress = animation.value;
        final shimmerStart = -1.4 + (progress * 2.8);
        final shimmerEnd = shimmerStart + 1.2;

        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            gradient: LinearGradient(
              begin: Alignment(shimmerStart, -0.2),
              end: Alignment(shimmerEnd, 0.2),
              colors: [
                colors.surfaceDefault,
                colors.surfaceRaised,
                colors.surfaceDefault,
              ],
              stops: const [0.1, 0.45, 0.9],
            ),
          ),
        );
      },
    );
  }
}
