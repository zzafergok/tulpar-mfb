import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import 'app_slide_action.dart';

/// Liste satırlarını ortak spacing, leading ve trailing davranışıyla sunar.
///
/// Profil ayarları, arama sonuçları ve bildirim listeleri için tasarlanmıştır.
/// İstenirse swipe aksiyonlarıyla birlikte de kullanılabilir.
class AppListTile extends StatelessWidget {
  const AppListTile({
    required this.title,
    super.key,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.padding,
    this.startActions = const <AppSlidableActionSpec>[],
    this.endActions = const <AppSlidableActionSpec>[],
  });

  final Widget title;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final List<AppSlidableActionSpec> startActions;
  final List<AppSlidableActionSpec> endActions;

  @override
  Widget build(BuildContext context) {
    final content = _TileBody(
      title: title,
      subtitle: subtitle,
      leading: leading,
      trailing: trailing,
      onTap: onTap,
      padding: padding,
    );

    if (startActions.isEmpty && endActions.isEmpty) {
      return content;
    }

    return AppSlideAction(
      startActions: startActions,
      endActions: endActions,
      child: content,
    );
  }
}

class _TileBody extends StatelessWidget {
  const _TileBody({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.padding,
  });

  final Widget title;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return InkWell(
      onTap: onTap,
      splashColor: colors.accentPrimarySubtle,
      highlightColor: Colors.transparent,
      child: Padding(
        padding:
            padding ??
            EdgeInsets.symmetric(horizontal: spacing.s6, vertical: spacing.s3),
        child: Row(
          children: [
            if (leading != null) ...[
              IconTheme(
                data: IconThemeData(color: colors.textSecondary, size: 20),
                child: leading!,
              ),
              SizedBox(width: spacing.s4),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DefaultTextStyle.merge(
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                    child: title,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    DefaultTextStyle.merge(
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.textSecondary,
                        fontSize: 13,
                      ),
                      child: subtitle!,
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) ...[
              SizedBox(width: spacing.s4),
              DefaultTextStyle.merge(
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colors.textTertiary,
                ),
                child: trailing!,
              ),
            ] else if (onTap != null) ...[
              SizedBox(width: spacing.s4),
              Icon(
                LucideIcons.chevronRight,
                size: 20,
                color: colors.textTertiary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class AppGroupedListSection extends StatelessWidget {
  const AppGroupedListSection({
    required this.title,
    required this.children,
    super.key,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.s6,
            vertical: spacing.s2,
          ),
          child: Text(
            title.toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.textTertiary,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: spacing.s6),
          decoration: BoxDecoration(
            color: colors.bgSecondary,
            borderRadius: BorderRadius.circular(spacing.radiusXl),
            border: Border.all(color: colors.borderDefault),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(spacing.radiusXl),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: children.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                color: colors.borderDefault,
                indent: spacing.s6,
              ),
              itemBuilder: (context, index) => children[index],
            ),
          ),
        ),
        SizedBox(height: spacing.s8),
      ],
    );
  }
}
