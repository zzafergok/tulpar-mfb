import 'dart:ui';

import 'package:flutter/material.dart';

import '../../theme/design_tokens.dart';
import '../../theme/system_ui_style.dart';

/// Uygulama üst çubuğunu standart ve geniş başlık varyantlarıyla sunar.
///
/// Feed, profile, search ve detail ekranlarının tümünde ortak app bar
/// davranışını korumak için tasarlanmıştır.
class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.bottom,
    this.showBlur = true,
    this.isTransparent = false,
    this.isLargeTitle = false,
    this.toolbarHeight,
  });

  final Widget? title;
  final Widget? leading;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;
  final bool showBlur;
  final bool isTransparent;
  final bool isLargeTitle;
  final double? toolbarHeight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final layout = theme.layout;
    final isIos =
        theme.platform == TargetPlatform.iOS ||
        theme.platform == TargetPlatform.macOS;

    final effectiveHeight =
        toolbarHeight ??
        (isLargeTitle ? layout.appBarHeight * 1.2 : layout.appBarHeight);

    final appBar = AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: effectiveHeight,
      systemOverlayStyle: appSystemUiOverlayStyle(theme),
      leading: leading,
      title: DefaultTextStyle.merge(
        style:
            (isLargeTitle
                    ? theme.textTheme.headlineSmall
                    : theme.textTheme.titleLarge)
                ?.copyWith(
                  color: colors.textPrimary,
                  fontWeight: isIos ? FontWeight.w600 : FontWeight.w700,
                  fontSize: isLargeTitle ? 28 : (isIos ? 17 : 20),
                ),
        child: title ?? const SizedBox.shrink(),
      ),
      actions: actions,
      bottom: bottom,
    );

    final content = ColoredBox(
      color: isTransparent
          ? Colors.transparent
          : colors.bgOverlay.withValues(alpha: showBlur ? 0.7 : 1),
      child: appBar,
    );

    if (!showBlur || isTransparent) {
      return ClipRect(child: content);
    }

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: content,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
    (toolbarHeight ?? (isLargeTitle ? 96 : 56)) +
        (bottom?.preferredSize.height ?? 0),
  );
}
