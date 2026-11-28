import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Marka renkleriyle yüklenme durumunu gösterir.
///
/// Sayfa seviyesi loading, buton dışı bekleme akışları ve tam ekran bloklayıcı
/// overlay senaryolarında kullanılır.
class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({
    super.key,
    this.isFullscreen = false,
    this.label,
    this.size = 32,
  });

  final bool isFullscreen;
  final String? label;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    final indicator = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            strokeWidth: size <= 24 ? 2 : 3,
            valueColor: AlwaysStoppedAnimation<Color>(colors.accentPrimary),
          ),
        ),
        if (label != null) ...[
          SizedBox(height: spacing.s4),
          Text(
            label!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.textSecondary,
            ),
          ),
        ],
      ],
    );

    if (!isFullscreen) return indicator;

    return ColoredBox(
      color: colors.bgScrim,
      child: Center(
        child: Container(
          padding: EdgeInsets.all(spacing.s6),
          decoration: BoxDecoration(
            color: colors.bgSecondary,
            borderRadius: BorderRadius.circular(spacing.radiusXl),
          ),
          child: indicator,
        ),
      ),
    );
  }
}
