import 'package:flutter/material.dart';

import '../../payments/payment_plan.dart';
import '../../theme/design_tokens.dart';

class PaywallPlanCard extends StatelessWidget {
  const PaywallPlanCard({
    required this.plan,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final PaymentPlan plan;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(spacing.radiusMd),
      child: Container(
        padding: EdgeInsets.all(spacing.s4),
        decoration: BoxDecoration(
          color: isSelected
              ? tokens.accentPrimary.withValues(alpha: 0.08)
              : tokens.bgSecondary,
          borderRadius: BorderRadius.circular(spacing.radiusMd),
          border: Border.all(
            color: isSelected
                ? tokens.accentPrimary
                : tokens.borderDefault.withValues(alpha: 0.5),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: spacing.s2,
                    runSpacing: 4,
                    children: [
                      Text(
                        plan.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (plan.badge != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: tokens.accentPrimary,
                            borderRadius: BorderRadius.circular(
                              spacing.radiusXs,
                            ),
                          ),
                          child: Text(
                            plan.badge!,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (plan.description != null) ...[
                    SizedBox(height: spacing.s1),
                    Text(
                      plan.description!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: tokens.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: spacing.s3),
            Text(
              plan.priceString,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: isSelected ? tokens.accentPrimary : tokens.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
