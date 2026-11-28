import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/design_tokens.dart';

class ProfileStatItem extends StatelessWidget {
  const ProfileStatItem({required this.value, required this.label, super.key});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: theme.textTheme.numeric.copyWith(
              fontSize: 20,
              color: tokens.accentPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: spacing.s1),
          Text(
            label.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall?.copyWith(
              color: tokens.textTertiary,
              letterSpacing: 1.5,
              fontSize: 9,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileStatDivider extends StatelessWidget {
  const ProfileStatDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).tokens;
    return Container(
      width: 1,
      height: 30,
      color: tokens.borderDefault.withValues(alpha: 0.3),
    );
  }
}

class ProfileTaskItemWidget extends StatelessWidget {
  const ProfileTaskItemWidget({
    required this.title,
    required this.time,
    required this.description,
    super.key,
  });

  final String title;
  final String time;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Padding(
      padding: EdgeInsets.only(bottom: spacing.s8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(top: spacing.s1),
            child: Icon(
              LucideIcons.circleCheck,
              color: tokens.semanticSuccess,
              size: 24,
            ),
          ),
          SizedBox(width: spacing.s4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: theme.textTheme.numeric.copyWith(
                        color: tokens.textTertiary,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: spacing.s1),
                Text(
                  description,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.05, end: 0);
  }
}
