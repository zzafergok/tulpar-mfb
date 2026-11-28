import 'package:flutter/material.dart';

class AppKeyboardDismissOnTap extends StatelessWidget {
  const AppKeyboardDismissOnTap({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: _handlePointerDown,
      child: child,
    );
  }

  void _handlePointerDown(PointerDownEvent event) {
    final primaryFocus = FocusManager.instance.primaryFocus;
    if (primaryFocus == null || !primaryFocus.hasFocus) return;

    final focusContext = primaryFocus.context;
    if (focusContext == null ||
        _containsGlobalPoint(focusContext, event.position)) {
      return;
    }

    primaryFocus.unfocus();
  }

  bool _containsGlobalPoint(BuildContext context, Offset point) {
    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return false;

    final topLeft = renderObject.localToGlobal(Offset.zero);
    final bounds = topLeft & renderObject.size;

    return bounds.contains(point);
  }
}
