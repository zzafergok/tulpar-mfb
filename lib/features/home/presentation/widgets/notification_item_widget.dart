import 'package:flutter/material.dart';

import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/primitive/index.dart';
import 'home_placeholders.dart';
import 'notification_models.dart';

class NotificationItemWidget extends StatelessWidget {
  const NotificationItemWidget({
    required this.item,
    required this.isUnread,
    super.key,
  });

  final NotificationItemData item;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Container(
      margin: EdgeInsets.only(bottom: spacing.s3),
      padding: EdgeInsets.all(spacing.s4),
      decoration: BoxDecoration(
        color: isUnread
            ? tokens.accentPrimary.withValues(alpha: 0.05)
            : tokens.bgSecondary,
        borderRadius: BorderRadius.circular(spacing.radiusXl),
        border: Border.all(
          color: isUnread
              ? tokens.accentPrimary.withValues(alpha: 0.2)
              : tokens.borderDefault.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (item.avatarLabel != null)
            HomePlaceholderAvatar(label: item.avatarLabel!, size: 44)
          else if (item.icon != null)
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: item.iconColor != null
                    ? item.iconColor!.withValues(alpha: 0.1)
                    : tokens.bgTertiary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                item.icon,
                size: 20,
                color: item.iconColor ?? tokens.textSecondary,
              ),
            ),
          SizedBox(width: spacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: tokens.textPrimary,
                          ),
                          children: [
                            TextSpan(
                              text: item.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(
                              text: item.action,
                              style: TextStyle(
                                color: tokens.textSecondary,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: spacing.s2),
                    AppBadge(label: item.time),
                  ],
                ),
                SizedBox(height: spacing.s2),
                Text(
                  item.subtext,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          if (isUnread) ...[
            SizedBox(width: spacing.s2),
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: tokens.accentPrimary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
