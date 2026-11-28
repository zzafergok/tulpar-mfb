import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import 'app_card.dart';

class AppStatCard extends StatelessWidget {
  const AppStatCard({
    required this.label,
    required this.value,
    super.key,
    this.delta,
    this.isPositive = true,
  });

  final String label;
  final String value;
  final String? delta;
  final bool isPositive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return AppCard(
      variant: AppCardVariant.stat,
      minHeight: 72,
      padding: EdgeInsets.symmetric(
        horizontal: spacing.s4,
        vertical: spacing.s3,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.textSecondary,
            ),
          ),
          SizedBox(height: spacing.s1),
          Row(
            children: [
              Text(
                value,
                style: theme.textTheme.numeric.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: colors.textPrimary,
                ),
              ),
              if (delta != null) ...[
                const Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: spacing.s2,
                    vertical: spacing.s1,
                  ),
                  decoration: BoxDecoration(
                    color: isPositive
                        ? colors.semanticSuccessBg
                        : colors.semanticErrorBg,
                    borderRadius: BorderRadius.circular(spacing.radiusFull),
                  ),
                  child: Text(
                    delta!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isPositive
                          ? colors.semanticSuccess
                          : colors.semanticError,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
