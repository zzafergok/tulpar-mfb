import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// İçerik akışı içinde kalıcı bilgilendirme banner'ı sunar.
///
/// Oturum uyarıları, başarı mesajları ve kullanıcı aksiyon bekleyen hata
/// durumlarında kullanılır. Toast gibi kaybolmaz; görünürlüğü koşul çözülene
/// veya kullanıcı kapatana kadar sürer.
enum AppAlertVariant { info, warning, success, error }

class AppAlert extends StatefulWidget {
  const AppAlert({
    required this.variant,
    required this.message,
    super.key,
    this.title,
    this.action,
    this.dismissible = false,
    this.onDismiss,
  });

  final AppAlertVariant variant;
  final String message;
  final String? title;
  final Widget? action;
  final bool dismissible;
  final VoidCallback? onDismiss;

  @override
  State<AppAlert> createState() => _AppAlertState();
}

class _AppAlertState extends State<AppAlert>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
      reverseDuration: const Duration(milliseconds: 200),
    )..forward();
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _offset = Tween<Offset>(
      begin: const Offset(0, -0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final style = _styleFor(colors);

    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _offset,
        child: Container(
          decoration: BoxDecoration(
            color: style.background,
            borderRadius: BorderRadius.circular(spacing.radiusMd),
            border: Border.all(color: style.border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 3,
                decoration: BoxDecoration(
                  color: style.accent,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(spacing.radiusMd),
                    bottomLeft: Radius.circular(spacing.radiusMd),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    spacing.s4,
                    spacing.s4,
                    spacing.s4,
                    spacing.s4,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 1),
                        child: Icon(style.icon, size: 18, color: style.accent),
                      ),
                      SizedBox(width: spacing.s3),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (widget.title != null)
                              Text(
                                widget.title!,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  color: colors.textPrimary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            if (widget.title != null)
                              SizedBox(height: spacing.s1),
                            Text(
                              widget.message,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.textPrimary,
                              ),
                            ),
                            if (widget.action != null) ...[
                              SizedBox(height: spacing.s3),
                              widget.action!,
                            ],
                          ],
                        ),
                      ),
                      if (widget.dismissible)
                        IconButton(
                          onPressed: _dismiss,
                          splashRadius: 18,
                          icon: Icon(
                            LucideIcons.x,
                            size: 18,
                            color: colors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _dismiss() async {
    await _controller.reverse();
    if (!mounted) return;
    widget.onDismiss?.call();
  }

  _AppAlertStyle _styleFor(AppColors colors) {
    return switch (widget.variant) {
      AppAlertVariant.info => _AppAlertStyle(
        accent: colors.semanticInfo,
        background: colors.semanticInfo.withValues(alpha: 0.12),
        border: colors.semanticInfo.withValues(alpha: 0.35),
        icon: LucideIcons.info,
      ),
      AppAlertVariant.warning => _AppAlertStyle(
        accent: colors.semanticWarning,
        background: colors.semanticWarning.withValues(alpha: 0.12),
        border: colors.semanticWarning.withValues(alpha: 0.35),
        icon: LucideIcons.triangleAlert,
      ),
      AppAlertVariant.success => _AppAlertStyle(
        accent: colors.semanticSuccess,
        background: colors.semanticSuccess.withValues(alpha: 0.12),
        border: colors.semanticSuccess.withValues(alpha: 0.35),
        icon: LucideIcons.circleCheck,
      ),
      AppAlertVariant.error => _AppAlertStyle(
        accent: colors.semanticError,
        background: colors.semanticError.withValues(alpha: 0.12),
        border: colors.semanticError.withValues(alpha: 0.35),
        icon: LucideIcons.circleAlert,
      ),
    };
  }
}

class _AppAlertStyle {
  const _AppAlertStyle({
    required this.accent,
    required this.background,
    required this.border,
    required this.icon,
  });

  final Color accent;
  final Color background;
  final Color border;
  final IconData icon;
}
