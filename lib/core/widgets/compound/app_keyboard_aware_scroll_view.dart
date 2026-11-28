import 'package:flutter/material.dart';

/// Scrollable content wrapper that keeps form content reachable when the
/// software keyboard covers the bottom of the viewport.
class AppKeyboardAwareScrollView extends StatelessWidget {
  const AppKeyboardAwareScrollView({
    required this.child,
    super.key,
    this.padding = EdgeInsets.zero,
    this.keyboardPadding = 24,
    this.includeKeyboardInset = true,
    this.physics,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double keyboardPadding;
  final bool includeKeyboardInset;
  final ScrollPhysics? physics;

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final resolvedPadding = padding.resolve(Directionality.of(context));

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          physics: physics ?? const ClampingScrollPhysics(),
          padding: resolvedPadding.copyWith(
            bottom:
                resolvedPadding.bottom +
                (includeKeyboardInset ? viewInsets.bottom : 0) +
                keyboardPadding,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: child,
          ),
        );
      },
    );
  }
}
