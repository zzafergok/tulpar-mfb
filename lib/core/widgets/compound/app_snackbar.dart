import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Üst seviye başarı, hata ve bilgi mesajlarını overlay üzerinden gösterir.
///
/// Form submit, task aksiyonları ve ayar değişikliklerinden sonra kısa geri
/// bildirim vermek için kullanılır.
enum AppSnackbarVariant { success, error, info }

class AppSnackbar {
  static OverlayEntry? _currentEntry;

  static void show(
    BuildContext context, {
    required String message,
    AppSnackbarVariant variant = AppSnackbarVariant.info,
  }) {
    _currentEntry?.remove();
    _currentEntry = null;

    final overlayState = Overlay.maybeOf(context);
    if (overlayState == null) return;

    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final tone = switch (variant) {
      AppSnackbarVariant.success => colors.semanticSuccess,
      AppSnackbarVariant.error => colors.semanticError,
      AppSnackbarVariant.info => colors.accentPrimary,
    };

    final entry = OverlayEntry(
      builder: (context) => Positioned(
        left: spacing.s6,
        right: spacing.s6,
        bottom: MediaQuery.of(context).padding.bottom + 88,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: spacing.s4,
              vertical: spacing.s3,
            ),
            decoration: BoxDecoration(
              color: colors.surfaceInverse,
              borderRadius: BorderRadius.circular(spacing.radiusLg),
              border: Border.all(color: tone.withValues(alpha: 0.4)),
            ),
            child: Text(
              message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.textInverse,
              ),
            ),
          ),
        ),
      ),
    );

    _currentEntry = entry;
    overlayState.insert(entry);
    Future<void>.delayed(const Duration(seconds: 3), () {
      _currentEntry?.remove();
      _currentEntry = null;
    });
  }
}
