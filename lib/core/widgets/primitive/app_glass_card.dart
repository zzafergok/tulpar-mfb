import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// A premium card with Glassmorphism effects (blur, opacity, subtle borders).
class AppGlassCard extends StatelessWidget {
  const AppGlassCard({
    required this.child,
    super.key,
    this.padding,
    this.borderRadius,
    this.borderOpacity = 0.1,
    this.bgOpacity = 0.05,
    this.blurSigma = 10.0,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final double borderOpacity;
  final double bgOpacity;
  final double blurSigma;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final theme = Theme.of(context);
    final colors = theme.colors;
    final effectiveRadius = borderRadius ?? BorderRadius.circular(24);
    final useSolidFallback =
        mediaQuery.highContrast ||
        defaultTargetPlatform == TargetPlatform.android;

    final content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: useSolidFallback
            ? colors.bgSecondary.withValues(alpha: 0.96)
            : colors.bgSecondary.withValues(alpha: bgOpacity.clamp(0.52, 0.86)),
        borderRadius: effectiveRadius,
        border: Border.all(
          color: colors.borderDefault.withValues(
            alpha: useSolidFallback ? 0.10 : borderOpacity.clamp(0.08, 0.24),
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );

    if (useSolidFallback) {
      return ClipRRect(borderRadius: effectiveRadius, child: content);
    }

    return ClipRRect(
      borderRadius: effectiveRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: content,
      ),
    );
  }
}
