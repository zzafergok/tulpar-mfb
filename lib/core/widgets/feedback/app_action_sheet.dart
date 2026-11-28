import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../compound/app_bottom_sheet.dart';
import '../primitive/app_button.dart';

/// Bağlamsal aksiyon listesini bottom sheet içinde sunar.
///
/// Bir öğe için "daha fazla" menüsü, uzun basma seçenekleri ve paylaşım
/// benzeri contextual aksiyonlar için kullanılır.
class AppAction {
  const AppAction({
    required this.label,
    required this.onTap,
    this.icon,
    this.isDestructive = false,
    this.isEnabled = true,
  });

  final String label;
  final IconData? icon;
  final VoidCallback onTap;
  final bool isDestructive;
  final bool isEnabled;
}

class AppActionSheet extends StatelessWidget {
  const AppActionSheet({
    required this.actions,
    super.key,
    this.title,
    this.message,
    this.showCancelButton = true,
    this.cancelLabel = 'Cancel',
  });

  final String? title;
  final String? message;
  final List<AppAction> actions;
  final bool showCancelButton;
  final String cancelLabel;

  static Future<void> show(
    BuildContext context, {
    required List<AppAction> actions,
    String? title,
    String? message,
    bool showCancelButton = true,
    String cancelLabel = 'Cancel',
  }) {
    return AppBottomSheet.showCustom<void>(
      context,
      title: title,
      maxHeightFactor: 0.78,
      builder: (_) => AppActionSheet(
        title: title,
        message: message,
        actions: actions,
        showCancelButton: showCancelButton,
        cancelLabel: cancelLabel,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (message != null) ...[
          Text(
            message!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.textSecondary,
            ),
          ),
          SizedBox(height: spacing.s4),
        ],
        Container(
          decoration: BoxDecoration(
            color: colors.surfaceDefault,
            borderRadius: BorderRadius.circular(spacing.radiusXl),
            border: Border.all(color: colors.borderDefault),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < actions.length; i++) ...[
                _AppActionSheetTile(action: actions[i]),
                if (i != actions.length - 1)
                  Divider(height: 1, color: colors.borderDefault),
              ],
            ],
          ),
        ),
        if (showCancelButton) ...[
          SizedBox(height: spacing.s4),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: colors.surfaceDefault,
              borderRadius: BorderRadius.circular(spacing.radiusXl),
              border: Border.all(color: colors.borderDefault),
            ),
            child: AppButton.ghost(
              isFullWidth: true,
              onPressed: () => Navigator.of(context).maybePop(),
              child: Text(
                cancelLabel,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _AppActionSheetTile extends StatelessWidget {
  const _AppActionSheetTile({required this.action});

  final AppAction action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final foreground = action.isDestructive
        ? colors.semanticError
        : action.isEnabled
        ? colors.textPrimary
        : colors.textTertiary.withValues(alpha: 0.5);

    return Opacity(
      opacity: action.isEnabled ? 1 : 0.55,
      child: InkWell(
        onTap: action.isEnabled
            ? () {
                Navigator.of(context).pop();
                action.onTap();
              }
            : null,
        borderRadius: BorderRadius.circular(spacing.radiusXl),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.s4,
            vertical: spacing.s4,
          ),
          child: Row(
            children: [
              if (action.icon != null) ...[
                Icon(action.icon, size: 20, color: foreground),
                SizedBox(width: spacing.s3),
              ],
              Expanded(
                child: Text(
                  action.label,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
