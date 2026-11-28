import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

class AppBottomSheetShell extends StatelessWidget {
  const AppBottomSheetShell({
    required this.child,
    required this.showHeader,
    required this.maxHeightFactor,
    required this.expandWhenKeyboardShown,
    super.key,
    this.title,
    this.titleStyle,
    this.contentPadding,
  });

  final Widget child;
  final bool showHeader;
  final double maxHeightFactor;
  final bool expandWhenKeyboardShown;
  final String? title;
  final TextStyle? titleStyle;
  final EdgeInsetsGeometry? contentPadding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final mediaQuery = MediaQuery.of(context);
    final keyboardVisible = mediaQuery.viewInsets.bottom > 0;
    final bottomInset = mediaQuery.padding.bottom;
    final contentBottomPadding = bottomInset > 0 ? bottomInset : spacing.s4;
    final sheetRadius = BorderRadius.vertical(
      top: Radius.circular(spacing.radius2xl),
    );
    final handleColor = theme.brightness == Brightness.dark
        ? colors.textInverse.withValues(alpha: 0.20)
        : colors.textPrimary.withValues(alpha: 0.15);

    return Material(
      key: const Key('theme-aware-bottom-sheet-shell'),
      color: colors.bgSecondary,
      borderRadius: sheetRadius,
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: mediaQuery.size.width,
        child: SafeArea(
          top: false,
          bottom: false,
          child: Padding(
            padding: EdgeInsets.only(bottom: bottomInset),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 36,
                          height: 4,
                          decoration: BoxDecoration(
                            color: handleColor,
                            borderRadius: BorderRadius.circular(
                              spacing.radiusFull,
                            ),
                          ),
                        ),
                      ),
                      if (showHeader) ...[
                        SizedBox(height: spacing.s3),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                title ?? '',
                                style:
                                    titleStyle ??
                                    theme.textTheme.titleLarge?.copyWith(
                                      color: colors.textPrimary,
                                      fontWeight: FontWeight.w700,
                                      height: 1.2,
                                    ),
                              ),
                            ),
                            SizedBox(width: spacing.s3),
                            SizedBox(
                              width: 32,
                              height: 32,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: colors.surfaceRaised,
                                  borderRadius: BorderRadius.circular(
                                    spacing.radiusMd,
                                  ),
                                ),
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  splashRadius: 16,
                                  onPressed: () =>
                                      Navigator.of(context).maybePop(),
                                  icon: Icon(
                                    Icons.close,
                                    size: 18,
                                    color: colors.textSecondary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                Flexible(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: keyboardVisible && expandWhenKeyboardShown
                          ? mediaQuery.size.height -
                                mediaQuery.viewInsets.bottom
                          : mediaQuery.size.height * maxHeightFactor,
                    ),
                    child: SingleChildScrollView(
                      padding:
                          contentPadding ??
                          EdgeInsets.fromLTRB(
                            spacing.s5,
                            showHeader ? spacing.s2 + 2 : spacing.s4,
                            spacing.s5,
                            contentBottomPadding,
                          ),
                      child: child,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
