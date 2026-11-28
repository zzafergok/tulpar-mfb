import 'package:flutter/material.dart';

class AppPressable extends StatefulWidget {
  const AppPressable({
    required this.child,
    required this.onTap,
    this.isScaleEnabled = true,
    this.scaleAmount = 0.95,
    this.duration = const Duration(milliseconds: 150),
    super.key,
  });

  final Widget child;
  final VoidCallback onTap;
  final bool isScaleEnabled;
  final double scaleAmount;
  final Duration duration;

  @override
  State<AppPressable> createState() => _AppPressableState();
}

class _AppPressableState extends State<AppPressable> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: widget.duration,
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()
          ..scale(
            widget.isScaleEnabled && _isPressed ? widget.scaleAmount : 1.0,
          ),
        transformAlignment: Alignment.center,
        child: widget.child,
      ),
    );
  }
}
