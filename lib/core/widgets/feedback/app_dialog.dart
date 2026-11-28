import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../primitive/app_button.dart';

/// Onay ve bilgilendirme diyaloglarını ortak tema diliyle sunar.
///
/// Silme onayı, oturum sonlandırma ve kısa bilgilendirme akışlarında
/// kullanılması hedeflenir.
class AppDialog {
  static Future<bool?> showConfirm(
    BuildContext context, {
    required String title,
    required String message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => _DialogShell(
        title: title,
        message: message,
        actions: [
          AppButton.ghost(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelLabel),
          ),
          AppButton.primary(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
  }

  static Future<void> showAlert(
    BuildContext context, {
    required String title,
    required String message,
    String buttonLabel = 'OK',
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => _DialogShell(
        title: title,
        message: message,
        actions: [
          AppButton.primary(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(buttonLabel),
          ),
        ],
      ),
    );
  }

  static Future<bool?> showDestructive(
    BuildContext context, {
    required String title,
    required String message,
    String confirmLabel = 'Delete',
    String cancelLabel = 'Cancel',
  }) {
    final colors = Theme.of(context).colors;

    return showDialog<bool>(
      context: context,
      builder: (context) => _DialogShell(
        title: title,
        message: message,
        actions: [
          AppButton.ghost(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelLabel),
          ),
          AppButton(
            onPressed: () => Navigator.of(context).pop(true),
            variant: AppButtonVariant.secondary,
            child: Text(
              confirmLabel,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: colors.semanticError,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DialogShell extends StatelessWidget {
  const _DialogShell({
    required this.title,
    required this.message,
    required this.actions,
  });

  final String title;
  final String message;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return AlertDialog(
      backgroundColor: colors.bgSecondary,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(spacing.radiusXl),
      ),
      title: Text(
        title,
        style: theme.textTheme.titleLarge?.copyWith(color: colors.textPrimary),
      ),
      content: Text(
        message,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: colors.textSecondary,
        ),
      ),
      actions: actions,
    );
  }
}
