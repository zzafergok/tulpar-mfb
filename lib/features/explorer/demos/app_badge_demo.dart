import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppBadge overlay ve sayısal bildirim rozetlerini gerçek kullanım bağlamında gösterir.
class AppBadgeDemo extends StatelessWidget {
  const AppBadgeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return ExplorerDemoScaffold(
      title: 'AppBadge',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Variants'),
          const ExplorerDemoContainer(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                AppBadge.count(count: 1),
                AppBadge.count(count: 9),
                AppBadge.count(count: 99),
                AppBadge.count(count: 150),
                AppBadge.dot(),
                AppBadge.dot(tone: AppBadgeTone.success),
                AppBadge(label: 'Pro', tone: AppBadgeTone.primary),
                AppBadge(label: 'New', tone: AppBadgeTone.accent),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Usage Context'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // 1. Bildirim Zili ve Sağ Üstte Number Badge
                    AppBadge.anchor(
                      top: -6,
                      right: -8,
                      count: 5,
                      child: Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: colors.surfaceDefault,
                          borderRadius: BorderRadius.circular(spacing.radiusMd),
                          border: Border.all(color: colors.borderDefault),
                        ),
                        child: Icon(
                          LucideIcons.bell,
                          size: 22,
                          color: colors.textPrimary,
                        ),
                      ),
                    ),

                    // 2. Mesaj İkonu ve Sağ Üstte Dot Badge
                    AppBadge.anchor(
                      showDot: true,
                      tone: AppBadgeTone.success,
                      child: Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: colors.surfaceDefault,
                          borderRadius: BorderRadius.circular(spacing.radiusMd),
                          border: Border.all(color: colors.borderDefault),
                        ),
                        child: Icon(
                          LucideIcons.messageSquare,
                          size: 22,
                          color: colors.textPrimary,
                        ),
                      ),
                    ),

                    // 3. Avatar ve Sağ Üstte Bildirim Rozeti
                    AppBadge.anchor(
                      top: -2,
                      count: 3,
                      tone: AppBadgeTone.primary,
                      child: const AppAvatar(initials: 'ZG'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // 4. Liste Satırı / Menü İçinde Rozet
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: spacing.s4,
                    vertical: spacing.s3,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surfaceDefault,
                    borderRadius: BorderRadius.circular(spacing.radiusMd),
                    border: Border.all(color: colors.borderDefault),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        LucideIcons.inbox,
                        size: 20,
                        color: colors.accentPrimary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Gelen Kutusu',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const AppBadge.count(
                        count: 12,
                        tone: AppBadgeTone.primary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
