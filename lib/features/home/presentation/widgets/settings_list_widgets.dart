import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/design_tokens.dart';

class SettingsSectionHeader extends StatelessWidget {
  const SettingsSectionHeader({
    required this.title,
    super.key,
    this.isError = false,
  });

  final String title;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title,
        style: theme.textTheme.labelSmall?.copyWith(
          color: isError
              ? tokens.semanticError.withValues(alpha: 0.6)
              : tokens.textTertiary,
          fontWeight: FontWeight.w800,
          letterSpacing: 2,
          fontSize: 10,
        ),
      ),
    );
  }
}

class SettingsGroup extends StatelessWidget {
  const SettingsGroup({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).tokens;
    final spacing = Theme.of(context).spacing;
    final separatedChildren = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      separatedChildren.add(children[i]);
      if (i < children.length - 1) {
        separatedChildren.add(
          Padding(
            padding: EdgeInsets.symmetric(horizontal: spacing.s5),
            child: Divider(
              color: tokens.borderDefault.withValues(alpha: 0.3),
              height: 1,
            ),
          ),
        );
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        borderRadius: BorderRadius.circular(spacing.radiusXl),
        border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.5)),
      ),
      child: Column(children: separatedChildren),
    );
  }
}

class SettingsRowItem extends StatelessWidget {
  const SettingsRowItem({
    required this.icon,
    required this.label,
    super.key,
    this.value,
    this.valueWidget,
    this.isExternal = false,
    this.showChevron = true,
    this.labelColor,
    this.valueColor,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String? value;
  final Widget? valueWidget;
  final bool isExternal;
  final bool showChevron;
  final Color? labelColor;
  final Color? valueColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(spacing.radiusXl),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: spacing.s5,
          vertical: spacing.s4,
        ),
        child: Row(
          children: [
            Icon(icon, size: 22, color: labelColor ?? tokens.textSecondary),
            SizedBox(width: spacing.s4),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: labelColor ?? tokens.textPrimary,
                ),
              ),
            ),
            if (valueWidget != null) ...[
              SizedBox(width: spacing.s3),
              valueWidget!,
            ],
            if (value != null) ...[
              SizedBox(width: spacing.s2),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.sizeOf(context).width * 0.28,
                ),
                child: Text(
                  value!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.numeric.copyWith(
                    color: valueColor ?? tokens.textTertiary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
            if (showChevron) ...[
              SizedBox(width: spacing.s2),
              Icon(
                isExternal
                    ? LucideIcons.externalLink
                    : LucideIcons.chevronRight,
                size: 18,
                color: tokens.textTertiary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class SettingsBadge extends StatelessWidget {
  const SettingsBadge({required this.text, super.key, this.isPrimary = false});

  final String text;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: spacing.s2, vertical: 2),
      decoration: BoxDecoration(
        color: isPrimary
            ? tokens.accentPrimary.withValues(alpha: 0.1)
            : tokens.bgPrimary,
        borderRadius: BorderRadius.circular(spacing.radiusXs),
      ),
      child: Text(
        text,
        style: theme.textTheme.numeric.copyWith(
          color: isPrimary ? tokens.accentPrimary : tokens.textSecondary,
          fontSize: 9,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}
