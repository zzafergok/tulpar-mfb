import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import 'app_pressable.dart';

/// Standard back affordance used by detail and document screens.
class AppBackButton extends StatelessWidget {
  const AppBackButton({required this.onPressed, super.key, this.tooltip});

  final VoidCallback onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final button = AppPressable(
      onTap: onPressed,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: colors.surfaceDefault,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
          border: Border.all(
            color: colors.borderDefault.withValues(alpha: 0.65),
          ),
        ),
        child: Icon(Icons.arrow_back_rounded, color: colors.textPrimary),
      ),
    );

    final message = tooltip;
    return message == null ? button : Tooltip(message: message, child: button);
  }
}
