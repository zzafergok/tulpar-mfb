import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Etiket, sayısal bildirim ve dot durumlarını modern standartlarda sunar.
///
/// Liste ögeleri, app bar bildirim aksiyonları, avatar ve navigasyon rozeti
/// senaryolarında kullanılır. Tek haneli sayılarda tam daire, çoklu basamaklarda
/// kompakt yatay pill geometrisi uygular.
enum AppBadgeTone { neutral, primary, accent, success, warning, danger }

enum AppBadgeVariant { label, count, dot }

class AppBadge extends StatelessWidget {
  const AppBadge({
    required this.label,
    super.key,
    this.icon,
    this.tone = AppBadgeTone.neutral,
    this.variant = AppBadgeVariant.label,
    this.count,
    this.maxCount = 99,
    this.showBorder = true,
  });

  const AppBadge.count({
    required int this.count,
    super.key,
    this.label = '',
    this.icon,
    this.tone = AppBadgeTone.danger,
    this.maxCount = 99,
    this.showBorder = true,
  }) : variant = AppBadgeVariant.count;

  const AppBadge.dot({
    super.key,
    this.label = '',
    this.icon,
    this.tone = AppBadgeTone.danger,
    this.showBorder = true,
  }) : variant = AppBadgeVariant.dot,
       count = null,
       maxCount = 99;

  final String label;
  final IconData? icon;
  final AppBadgeTone tone;
  final AppBadgeVariant variant;
  final int? count;
  final int maxCount;
  final bool showBorder;

  /// Bir widget'ın (ikon, avatar, buton vb.) sağ üst köşesine badge iliştirir.
  static Widget anchor({
    required Widget child,
    AppBadge? badge,
    int? count,
    bool showDot = false,
    AppBadgeTone tone = AppBadgeTone.danger,
    double top = -4,
    double right = -4,
    int maxCount = 99,
  }) {
    final effectiveBadge =
        badge ??
        (showDot
            ? AppBadge.dot(tone: tone)
            : count != null && count > 0
            ? AppBadge.count(count: count, tone: tone, maxCount: maxCount)
            : null);

    if (effectiveBadge == null) return child;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(top: top, right: right, child: effectiveBadge),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final toneColor = switch (tone) {
      AppBadgeTone.primary => colors.accentPrimary,
      AppBadgeTone.accent => colors.accentTertiary,
      AppBadgeTone.success => colors.semanticSuccess,
      AppBadgeTone.warning => colors.semanticWarning,
      AppBadgeTone.danger => colors.semanticError,
      AppBadgeTone.neutral => colors.badgeNeutral,
    };

    if (variant == AppBadgeVariant.dot) {
      return Container(
        width: 9,
        height: 9,
        decoration: BoxDecoration(
          color: toneColor,
          shape: BoxShape.circle,
          border: showBorder
              ? Border.all(color: colors.bgPrimary, width: 1.5)
              : null,
          boxShadow: [
            BoxShadow(
              color: toneColor.withValues(alpha: 0.35),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
      );
    }

    if (variant == AppBadgeVariant.count) {
      final effectiveCount = count ?? 0;
      final text = effectiveCount > maxCount ? '$maxCount+' : '$effectiveCount';
      final isSingleChar = text.length == 1;

      return Container(
        height: 18,
        constraints: const BoxConstraints(minWidth: 18),
        padding: EdgeInsets.symmetric(horizontal: isSingleChar ? 0 : 5),
        decoration: BoxDecoration(
          color: toneColor,
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          border: showBorder
              ? Border.all(color: colors.bgPrimary, width: 1.5)
              : null,
          boxShadow: [
            BoxShadow(
              color: toneColor.withValues(alpha: 0.35),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          textAlign: TextAlign.center,
          maxLines: 1,
          softWrap: false,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            height: 1,
            letterSpacing: -0.2,
          ),
        ),
      );
    }

    final background = toneColor.withValues(alpha: 0.14);
    final foreground = toneColor;

    return Container(
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: toneColor.withValues(alpha: 0.25)),
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: foreground),
            const SizedBox(width: 4),
          ],
          Text(
            label.toUpperCase(),
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: foreground,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}
