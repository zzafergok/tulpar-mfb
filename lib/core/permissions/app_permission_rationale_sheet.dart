import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../widgets/compound/app_bottom_sheet_shell.dart';
import '../widgets/primitive/app_button.dart';
import 'app_permission.dart';

/// Sistem izin diyaloğu öncesinde kullanıcıya iznin neden gerektiğini
/// açıklayan modal bottom sheet bileşeni.
class AppPermissionRationaleSheet extends StatelessWidget {
  const AppPermissionRationaleSheet({
    required this.permission,
    required this.title,
    required this.description,
    required this.confirmLabel,
    required this.cancelLabel,
    super.key,
    this.icon,
  });

  final AppPermission permission;
  final String title;
  final String description;
  final String confirmLabel;
  final String cancelLabel;
  final IconData? icon;

  static Future<bool?> show(
    BuildContext context, {
    required AppPermission permission,
    required String title,
    required String description,
    required String confirmLabel,
    required String cancelLabel,
    IconData? icon,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AppPermissionRationaleSheet(
        permission: permission,
        title: title,
        description: description,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        icon: icon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return AppBottomSheetShell(
      title: title,
      showHeader: true,
      maxHeightFactor: 0.7,
      expandWhenKeyboardShown: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (icon != null) ...[
            Center(
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: colors.accentPrimarySubtle,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: colors.accentPrimary, size: 32),
              ),
            ),
            SizedBox(height: spacing.s4),
          ],
          Text(
            description,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.textSecondary,
              height: 1.5,
            ),
          ),
          SizedBox(height: spacing.s6),
          AppButton.primary(
            isFullWidth: true,
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmLabel),
          ),
          SizedBox(height: spacing.s3),
          AppButton.ghost(
            isFullWidth: true,
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelLabel),
          ),
          SizedBox(height: spacing.s4),
        ],
      ),
    );
  }
}
