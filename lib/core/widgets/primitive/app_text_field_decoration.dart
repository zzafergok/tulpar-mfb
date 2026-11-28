import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

BoxDecoration resolveTextFieldBoxDecoration({
  required AppColors colors,
  required bool enabled,
  required bool isSearch,
  required bool isFocused,
  required String? errorText,
  required double borderRadius,
  Color? backgroundColor,
  Color? borderColor,
}) {
  final bgColor =
      backgroundColor ??
      (enabled
          ? (isSearch ? colors.surfaceSunken : colors.surfaceRaised)
          : colors.surfaceRaised.withValues(alpha: 0.7));

  final resolvedBorderColor = !enabled
      ? colors.borderDefault.withValues(alpha: 0.6)
      : errorText != null
      ? colors.semanticError
      : isFocused
      ? colors.accentPrimary
      : borderColor ?? colors.borderDefault.withValues(alpha: 0.1);

  return BoxDecoration(
    color: bgColor,
    borderRadius: BorderRadius.circular(borderRadius),
    border: Border.all(
      color: resolvedBorderColor,
      width: isFocused ? 2.0 : 1.0,
    ),
  );
}

Widget? buildTextFieldTrailing({
  required Widget? trailing,
  required bool enableClearAction,
  required TextEditingController controller,
  required AppColors colors,
  required AppSpacingTheme spacing,
  required VoidCallback onClear,
}) {
  if (trailing != null) return trailing;
  if (!enableClearAction || controller.text.isEmpty) return null;

  return IconButton(
    onPressed: onClear,
    icon: const Icon(LucideIcons.x, size: 16),
    splashRadius: spacing.s4,
    color: colors.textSecondary,
  );
}
