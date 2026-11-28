import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/design_tokens.dart';

class LoginGlassLogo extends StatelessWidget {
  const LoginGlassLogo({
    required this.spacing,
    required this.colors,
    super.key,
  });

  final AppSpacingTheme spacing;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        color: colors.bgOverlay.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(spacing.radius2xl),
        border: Border.all(
          color: colors.borderDefault.withValues(alpha: 0.4),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.accentPrimary.withValues(alpha: 0.15),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(spacing.radius2xl),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Center(
            child: Icon(
              LucideIcons.sparkles,
              size: 40,
              color: colors.accentPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

class LoginGlowBlur extends StatelessWidget {
  const LoginGlowBlur({required this.color, super.key});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 300,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
        child: const SizedBox.expand(),
      ),
    );
  }
}
