import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/index.dart';

/// Demo ekranlarındaki bölüm başlıklarını standartlaştırır.
///
/// Variants, States ve Interactive gibi bölüm etiketleri için kullanılır.
/// Küçük uppercase etiket ve altında hairline divider çizer.
class ExplorerSectionHeader extends StatelessWidget {
  const ExplorerSectionHeader({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Padding(
      padding: EdgeInsets.only(top: spacing.s4, bottom: spacing.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.textTertiary,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.6,
              fontSize: 11,
            ),
          ),
          SizedBox(height: spacing.s2),
          const AppDivider(),
        ],
      ),
    );
  }
}
