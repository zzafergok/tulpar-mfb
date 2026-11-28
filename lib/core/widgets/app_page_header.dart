import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../theme/app_spacing.dart';
import 'primitive/app_badge.dart';

class AppPageHeader extends StatelessWidget {
  const AppPageHeader({
    required this.eyebrow,
    required this.title,
    required this.description,
    super.key,
    this.trailing,
  });

  final String eyebrow;
  final String title;
  final String description;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm, bottom: AppSpacing.xl),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 780;

          return Flex(
            direction: compact ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppBadge(label: eyebrow, icon: LucideIcons.sparkles),
                    const SizedBox(height: AppSpacing.md),
                    Text(title, style: theme.textTheme.displaySmall),
                    const SizedBox(height: AppSpacing.sm),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 720),
                      child: Text(
                        description,
                        style: theme.textTheme.bodyLarge,
                      ),
                    ),
                  ],
                ),
              ),
              if (trailing != null) ...[
                if (compact)
                  const SizedBox(height: AppSpacing.md)
                else
                  const SizedBox(width: AppSpacing.lg),
                trailing!,
              ],
            ],
          );
        },
      ),
    );
  }
}
