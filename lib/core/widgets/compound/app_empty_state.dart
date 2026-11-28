import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../primitive/app_badge.dart';
import 'app_card.dart';

/// Boş veri ve açıklayıcı durum ekranlarını ortak bir yüzeyde toplar.
///
/// Liste ekranları, arama sonuçları, filtre boşlukları ve onboarding benzeri
/// yönlendirici yüzeylerde kullanılmak üzere tasarlanmıştır.
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    required this.title,
    required this.message,
    super.key,
    this.icon = LucideIcons.info,
    this.action,
    this.illustration,
    this.badgeLabel,
  });

  final String title;
  final String message;
  final IconData icon;
  final Widget? action;
  final Widget? illustration;
  final String? badgeLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: AppCard(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                illustration ??
                    AppBadge(
                      label: badgeLabel ?? title,
                      icon: icon,
                      tone: AppBadgeTone.primary,
                    ),
                SizedBox(height: spacing.s6),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                SizedBox(height: spacing.s3),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
                if (action != null) ...[SizedBox(height: spacing.s6), action!],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppStatePanel extends AppEmptyState {
  const AppStatePanel({
    required super.title,
    required super.message,
    super.key,
    super.icon,
    super.action,
  });
}
