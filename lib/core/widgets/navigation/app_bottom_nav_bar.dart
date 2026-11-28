import 'dart:ui';

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../primitive/app_badge.dart';

/// Alt sekme navigasyonunu blur, aktif animasyon ve badge desteğiyle sunar.
///
/// Shell içindeki ana ekran geçişlerinde kullanılır. Home, explore, tasks ve
/// profile gibi üst seviye rotalar için tasarlanmıştır.
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    required this.currentIndex,
    required this.onTap,
    required this.items,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<AppBottomNavBarItem> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.s6,
        0,
        spacing.s6,
        bottomPadding > 0 ? bottomPadding * 0.8 : spacing.s4,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: 64,
            decoration: BoxDecoration(
              color: colors.bgOverlay.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(spacing.radiusFull),
              border: Border.all(color: colors.borderStrong),
            ),
            padding: EdgeInsets.symmetric(horizontal: spacing.s4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(items.length, (index) {
                final item = items[index];
                final isSelected = index == currentIndex;

                var semanticsLabel = item.label;
                if (item.badgeCount != null && item.badgeCount! > 0) {
                  semanticsLabel += ', ${item.badgeCount} unread';
                } else if (item.showBadgeDot) {
                  semanticsLabel += ', has notification';
                }

                return Semantics(
                  container: true,
                  button: true,
                  selected: isSelected,
                  label: semanticsLabel,
                  child: GestureDetector(
                    onTap: () => onTap(index),
                    behavior: HitTestBehavior.opaque,
                    child: ExcludeSemantics(
                      child: _NavItemIcon(
                        item: item,
                        isSelected: isSelected,
                        activeColor: colors.accentPrimary,
                        inactiveColor: colors.textTertiary,
                        subtleAccent: colors.accentPrimarySubtle,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItemIcon extends StatefulWidget {
  const _NavItemIcon({
    required this.item,
    required this.isSelected,
    required this.activeColor,
    required this.inactiveColor,
    required this.subtleAccent,
  });

  final AppBottomNavBarItem item;
  final bool isSelected;
  final Color activeColor;
  final Color inactiveColor;
  final Color subtleAccent;

  @override
  State<_NavItemIcon> createState() => _NavItemIconState();
}

class _NavItemIconState extends State<_NavItemIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1, end: 1.15), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.15, end: 1), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
  }

  @override
  void didUpdateWidget(covariant _NavItemIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected && !oldWidget.isSelected) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ScaleTransition(
          scale: _scaleAnimation,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? widget.subtleAccent
                  : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: IconTheme(
              data: IconThemeData(
                color: widget.isSelected
                    ? widget.activeColor
                    : widget.inactiveColor,
                size: 24,
                fill: widget.isSelected ? 1 : 0,
              ),
              child: widget.item.icon,
            ),
          ),
        ),
        if (widget.item.badgeCount != null && widget.item.badgeCount! > 0)
          const Positioned(top: 6, right: 6, child: SizedBox.shrink()),
        if (widget.item.badgeCount != null && widget.item.badgeCount! > 0)
          Positioned(
            top: 6,
            right: 6,
            child: AppBadge.count(count: widget.item.badgeCount!),
          )
        else if (widget.item.showBadgeDot)
          const Positioned(top: 8, right: 10, child: AppBadge.dot()),
      ],
    );
  }
}

class AppBottomNavBarItem {
  const AppBottomNavBarItem({
    required this.icon,
    required this.label,
    this.badgeCount,
    this.showBadgeDot = false,
  });

  final Widget icon;
  final String label;
  final int? badgeCount;
  final bool showBadgeDot;
}
