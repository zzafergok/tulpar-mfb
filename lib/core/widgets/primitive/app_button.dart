import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Uygulamadaki tüm birincil ve ikincil çağrı alanlarını tek API altında toplar.
///
/// `primary`, `secondary`, `ghost` ve `icon` varyantlarını destekler.
/// Onboarding, detail, modal ve toolbar aksiyonlarında kullanılması hedeflenir.
enum AppButtonVariant { primary, secondary, ghost, icon }

class AppButton extends StatefulWidget {
  const AppButton({
    required this.onPressed,
    required this.child,
    super.key,
    this.variant = AppButtonVariant.primary,
    this.isFullWidth = false,
    this.isLoading = false,
    this.leading,
    this.height = 52,
    this.padding,
    this.semanticsLabel,
  });

  const AppButton.primary({
    required this.onPressed,
    required this.child,
    super.key,
    this.isFullWidth = false,
    this.isLoading = false,
    this.leading,
    this.height = 52,
    this.padding,
    this.semanticsLabel,
  }) : variant = AppButtonVariant.primary;

  const AppButton.secondary({
    required this.onPressed,
    required this.child,
    super.key,
    this.isFullWidth = false,
    this.isLoading = false,
    this.leading,
    this.height = 52,
    this.padding,
    this.semanticsLabel,
  }) : variant = AppButtonVariant.secondary;

  const AppButton.ghost({
    required this.onPressed,
    required this.child,
    super.key,
    this.isFullWidth = false,
    this.isLoading = false,
    this.leading,
    this.height = 52,
    this.padding,
    this.semanticsLabel,
  }) : variant = AppButtonVariant.ghost;

  const AppButton.icon({
    required this.onPressed,
    required this.child,
    super.key,
    this.isFullWidth = false,
    this.isLoading = false,
    this.leading,
    this.height = 48,
    this.padding,
    this.semanticsLabel,
  }) : variant = AppButtonVariant.icon;

  final VoidCallback? onPressed;
  final Widget child;
  final AppButtonVariant variant;
  final bool isFullWidth;
  final bool isLoading;
  final Widget? leading;
  final double height;
  final EdgeInsetsGeometry? padding;
  final String? semanticsLabel;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _isPressed = false;

  String? _getSemanticsLabel() {
    if (widget.semanticsLabel != null) return widget.semanticsLabel;
    if (widget.child is Text) {
      return (widget.child as Text).data;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    final content = widget.isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                widget.variant == AppButtonVariant.primary
                    ? colors.textOnAccent
                    : colors.accentPrimary,
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.leading != null) ...[
                widget.leading!,
                SizedBox(width: spacing.s2),
              ],
              Flexible(
                child: FittedBox(fit: BoxFit.scaleDown, child: widget.child),
              ),
            ],
          );

    return GestureDetector(
      onTapDown: (_) {
        if (widget.onPressed == null) return;
        setState(() => _isPressed = true);
        HapticFeedback.mediumImpact();
      },
      onTapUp: (_) {
        if (widget.onPressed == null) return;
        setState(() => _isPressed = false);
      },
      onTapCancel: () {
        if (widget.onPressed == null) return;
        setState(() => _isPressed = false);
      },
      onTap: widget.isLoading ? null : widget.onPressed,
      child: Semantics(
        button: true,
        enabled: widget.onPressed != null,
        label: _getSemanticsLabel(),
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeInOut,
          transform: _isPressed
              ? Matrix4.diagonal3Values(0.97, 0.97, 1)
              : Matrix4.identity(),
          transformAlignment: Alignment.center,
          height: widget.height,
          width: widget.isFullWidth ? double.infinity : null,
          padding:
              widget.padding ?? EdgeInsets.symmetric(horizontal: spacing.s4),
          decoration: _decoration(colors, spacing),
          child: Center(
            child: DefaultTextStyle.merge(
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium?.copyWith(
                color: _foreground(colors),
                fontWeight: FontWeight.w600,
              ),
              child: content,
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _decoration(AppColors colors, AppSpacingTheme spacing) {
    switch (widget.variant) {
      case AppButtonVariant.primary:
        return BoxDecoration(
          color: widget.onPressed == null
              ? colors.accentPrimaryDim.withValues(alpha: 0.5)
              : _isPressed
              ? colors.accentPrimaryDim
              : colors.accentPrimary,
          borderRadius: BorderRadius.circular(spacing.radiusXl),
          boxShadow: [
            BoxShadow(
              color: colors.accentPrimary.withValues(alpha: 0.35),
              offset: const Offset(0, 8),
              blurRadius: 24,
            ),
          ],
        );
      case AppButtonVariant.secondary:
        return BoxDecoration(
          color: _isPressed ? colors.surfaceRaised : colors.surfaceDefault,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
          border: Border.all(color: colors.borderStrong, width: 1.5),
        );
      case AppButtonVariant.ghost:
      case AppButtonVariant.icon:
        return BoxDecoration(
          color: _isPressed ? colors.surfaceRaised : Colors.transparent,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
        );
    }
  }

  Color _foreground(AppColors colors) {
    switch (widget.variant) {
      case AppButtonVariant.primary:
        return colors.textOnAccent;
      case AppButtonVariant.secondary:
        return colors.textPrimary;
      case AppButtonVariant.ghost:
      case AppButtonVariant.icon:
        return colors.accentPrimary;
    }
  }
}
