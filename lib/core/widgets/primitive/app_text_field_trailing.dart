import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import 'app_text_field_decoration.dart';

Widget? resolveEffectiveTrailing({
  required Widget? customTrailing,
  required bool isPassword,
  required bool isObscured,
  required VoidCallback onTogglePassword,
  required bool enableClearAction,
  required TextEditingController controller,
  required AppColors colors,
  required AppSpacingTheme spacing,
  required VoidCallback onClear,
}) {
  if (isPassword) {
    return IconButton(
      icon: Icon(
        isObscured ? LucideIcons.eye : LucideIcons.eyeOff,
        size: 20,
        color: colors.textSecondary,
      ),
      onPressed: onTogglePassword,
      tooltip: isObscured ? 'Şifreyi Göster' : 'Şifreyi Gizle',
    );
  }

  return buildTextFieldTrailing(
    trailing: customTrailing,
    enableClearAction: enableClearAction,
    controller: controller,
    colors: colors,
    spacing: spacing,
    onClear: onClear,
  );
}
