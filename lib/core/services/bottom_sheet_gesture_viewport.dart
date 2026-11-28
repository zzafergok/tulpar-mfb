import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

class BottomSheetGestureViewport extends StatefulWidget {
  const BottomSheetGestureViewport({
    required this.child,
    required this.initialHeightFraction,
    required this.maxHeightFraction,
    required this.isDismissible,
    required this.expandWhenKeyboardShown,
    super.key,
  });

  final Widget child;
  final double initialHeightFraction;
  final double maxHeightFraction;
  final bool isDismissible;
  final bool expandWhenKeyboardShown;

  @override
  State<BottomSheetGestureViewport> createState() =>
      _BottomSheetGestureViewportState();
}

class _BottomSheetGestureViewportState extends State<BottomSheetGestureViewport>
    with SingleTickerProviderStateMixin {
  late final AnimationController _dragController;
  final GlobalKey _sheetKey = GlobalKey();
  double _sheetHeight = 0;

  static const SpringDescription _spring = SpringDescription(
    mass: 1,
    stiffness: 500,
    damping: 28,
  );

  @override
  void initState() {
    super.initState();
    _dragController = AnimationController.unbounded(vsync: this);
  }

  @override
  void dispose() {
    _dragController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final keyboardVisible = mediaQuery.viewInsets.bottom > 0;
    final availableHeight = screenHeight - mediaQuery.viewInsets.bottom;
    final shouldExpandForKeyboard =
        widget.expandWhenKeyboardShown && keyboardVisible;

    final maxHeight = shouldExpandForKeyboard
        ? availableHeight
        : screenHeight * widget.maxHeightFraction;
    final minHeight = shouldExpandForKeyboard
        ? 0.0
        : (screenHeight * widget.initialHeightFraction).clamp(0.0, maxHeight);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final renderBox =
          _sheetKey.currentContext?.findRenderObject() as RenderBox?;
      final nextHeight = renderBox?.size.height ?? 0;
      if (nextHeight != _sheetHeight && mounted) {
        setState(() => _sheetHeight = nextHeight);
      }
    });

    return AnimatedPadding(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      padding: EdgeInsets.only(bottom: mediaQuery.viewInsets.bottom),
      child: GestureDetector(
        onVerticalDragUpdate: _handleDragUpdate,
        onVerticalDragEnd: _handleDragEnd,
        behavior: HitTestBehavior.translucent,
        child: AnimatedBuilder(
          animation: _dragController,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, _dragController.value * _sheetHeight),
              child: child,
            );
          },
          child: ConstrainedBox(
            key: _sheetKey,
            constraints: BoxConstraints(
              minHeight: minHeight,
              maxHeight: maxHeight,
              minWidth: mediaQuery.size.width,
              maxWidth: mediaQuery.size.width,
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    if (!widget.isDismissible || _sheetHeight <= 0) return;
    if (details.delta.dy <= 0) return;

    final nextValue = (_dragController.value + details.delta.dy / _sheetHeight)
        .clamp(0.0, 1.0);
    _dragController.value = nextValue;
  }

  Future<void> _handleDragEnd(DragEndDetails details) async {
    if (!widget.isDismissible || _sheetHeight <= 0) return;

    if (_dragController.value >= 0.3) {
      await Navigator.of(context).maybePop();
      return;
    }

    final velocity = _sheetHeight == 0
        ? 0
        : -(details.primaryVelocity ?? 0) / _sheetHeight;
    final simulation = SpringSimulation(
      _spring,
      _dragController.value,
      0,
      velocity.toDouble(),
    );
    await _dragController.animateWith(simulation);
  }
}
