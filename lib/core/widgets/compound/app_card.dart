import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

export 'app_stat_card.dart';

/// Uygulamadaki yüzey kartlarını ortak geometri ve etkileşim davranışıyla sunar.
///
/// Standard, media ve stat varyantlarını destekler. Dashboard benzeri yüzeyler,
/// liste kartları, detail özetleri ve quick action alanlarında kullanılır.
enum AppCardVariant { standard, media, stat }

class AppCard extends StatefulWidget {
  const AppCard({
    required this.child,
    super.key,
    this.variant = AppCardVariant.standard,
    this.onTap,
    this.padding,
    this.borderRadius,
    this.backgroundColor,
    this.border,
    this.width,
    this.height,
    this.minHeight,
    this.title,
    this.subtitle,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.showTopHighlight = false,
    this.expandChild = false,
  });

  final Widget child;
  final AppCardVariant variant;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final BoxBorder? border;
  final double? width;
  final double? height;
  final double? minHeight;
  final String? title;
  final String? subtitle;
  final CrossAxisAlignment crossAxisAlignment;
  final bool showTopHighlight;
  final bool expandChild;

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final borderRadius =
        widget.borderRadius ??
        BorderRadius.circular(
          widget.variant == AppCardVariant.standard
              ? spacing.radiusXl
              : spacing.radiusMd,
        );

    return GestureDetector(
      onTapDown: (_) {
        if (widget.onTap == null) return;
        setState(() => _isPressed = true);
        HapticFeedback.lightImpact();
      },
      onTapUp: (_) {
        if (widget.onTap == null) return;
        setState(() => _isPressed = false);
      },
      onTapCancel: () {
        if (widget.onTap == null) return;
        setState(() => _isPressed = false);
      },
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? 0.98 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        child: Container(
          constraints: widget.minHeight != null
              ? BoxConstraints(minHeight: widget.minHeight!)
              : null,
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color:
                widget.backgroundColor ??
                (_isPressed ? colors.surfaceRaised : colors.surfaceDefault),
            borderRadius: borderRadius,
            border:
                widget.border ??
                Border.all(
                  color: widget.variant == AppCardVariant.standard
                      ? colors.borderDefault
                      : colors.borderStrong.withValues(alpha: 0.5),
                ),
            boxShadow: [
              BoxShadow(
                color: colors.shadow.withValues(
                  alpha: widget.variant == AppCardVariant.media ? 0.18 : 0.12,
                ),
                offset: const Offset(0, 8),
                blurRadius: widget.variant == AppCardVariant.media ? 18 : 30,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: borderRadius,
            child: _AppCardBody(
              variant: widget.variant,
              padding: widget.padding,
              title: widget.title,
              subtitle: widget.subtitle,
              crossAxisAlignment: widget.crossAxisAlignment,
              showTopHighlight: widget.showTopHighlight,
              expandChild: widget.expandChild,
              onTap: widget.onTap,
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

class _AppCardBody extends StatelessWidget {
  const _AppCardBody({
    required this.variant,
    required this.padding,
    required this.title,
    required this.subtitle,
    required this.crossAxisAlignment,
    required this.showTopHighlight,
    required this.expandChild,
    required this.onTap,
    required this.child,
  });

  final AppCardVariant variant;
  final EdgeInsetsGeometry? padding;
  final String? title;
  final String? subtitle;
  final CrossAxisAlignment crossAxisAlignment;
  final bool showTopHighlight;
  final bool expandChild;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    final content = Padding(
      padding:
          padding ??
          (variant == AppCardVariant.stat
              ? EdgeInsets.zero
              : EdgeInsets.all(spacing.s4)),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final canExpand = expandChild || constraints.maxHeight.isFinite;
          return Column(
            crossAxisAlignment: crossAxisAlignment,
            mainAxisSize: canExpand ? MainAxisSize.max : MainAxisSize.min,
            children: [
              if (title != null || subtitle != null) ...[
                if (title != null)
                  Text(
                    title!,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                    ),
                  ),
                if (subtitle != null) ...[
                  SizedBox(height: spacing.s1),
                  Text(
                    subtitle!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
                SizedBox(height: spacing.s4),
              ],
              if (canExpand) Expanded(child: child) else child,
            ],
          );
        },
      ),
    );

    if (!showTopHighlight) return content;

    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  colors.textInverse.withValues(alpha: 0.08),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Material(
          color: Colors.transparent,
          child: InkWell(onTap: onTap, child: content),
        ),
      ],
    );
  }
}
