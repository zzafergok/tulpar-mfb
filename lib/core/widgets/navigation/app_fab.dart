import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Hızlı aksiyonları standart veya genişletilmiş FAB görünümüyle sunar.
///
/// Task oluşturma, yeni kayıt başlatma ve öne çıkan yaratma aksiyonlarında
/// kullanılması hedeflenir.
enum AppFabVariant { standard, extended }

class AppFab extends StatelessWidget {
  const AppFab({
    required this.onPressed,
    required this.icon,
    super.key,
    this.label,
    this.variant = AppFabVariant.standard,
    this.heroTag,
  });

  final VoidCallback? onPressed;
  final Widget icon;
  final Widget? label;
  final AppFabVariant variant;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;
    final spacing = Theme.of(context).spacing;

    if (variant == AppFabVariant.extended) {
      return FloatingActionButton.extended(
        onPressed: onPressed,
        heroTag: heroTag,
        backgroundColor: colors.accentPrimary,
        foregroundColor: colors.textOnAccent,
        icon: icon,
        label: label ?? const SizedBox.shrink(),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusFull),
        ),
      );
    }

    return FloatingActionButton(
      onPressed: onPressed,
      heroTag: heroTag,
      backgroundColor: colors.accentPrimary,
      foregroundColor: colors.textOnAccent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(spacing.radiusFull),
      ),
      child: icon,
    );
  }
}
