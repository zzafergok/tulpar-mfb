import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

/// Swipe aksiyonlarını tek yerde toplar ve liste satırlarında tekrarları azaltır.
///
/// Activity feed ve action-heavy listelerde kullanılması hedeflenir.
typedef AppSlideActionCallback = FutureOr<void> Function();

@immutable
class AppSlidableActionSpec {
  const AppSlidableActionSpec({
    required this.backgroundColor,
    required this.icon,
    required this.label,
    this.onPressed,
    this.removeOnPress = false,
  });

  final Color backgroundColor;
  final IconData icon;
  final String label;
  final AppSlideActionCallback? onPressed;
  final bool removeOnPress;
}

class AppSlideAction extends StatefulWidget {
  const AppSlideAction({
    required this.child,
    super.key,
    this.groupTag,
    this.startActions = const <AppSlidableActionSpec>[],
    this.endActions = const <AppSlidableActionSpec>[],
    this.height = 72,
    this.borderRadius = 14,
    this.startActionExtentRatio = 0.20,
    this.endActionExtentRatio = 0.40,
  });

  final Widget child;
  final Object? groupTag;
  final List<AppSlidableActionSpec> startActions;
  final List<AppSlidableActionSpec> endActions;
  final double height;
  final double borderRadius;
  final double startActionExtentRatio;
  final double endActionExtentRatio;

  @override
  State<AppSlideAction> createState() => _AppSlideActionState();
}

class _AppSlideActionState extends State<AppSlideAction>
    with TickerProviderStateMixin {
  bool _isRemoving = false;
  bool _didFireSwipeHaptic = false;

  Future<void> _runAction(AppSlidableActionSpec action) async {
    unawaited(HapticFeedback.mediumImpact());

    if (!action.removeOnPress) {
      await Future<void>.sync(() async => action.onPressed?.call());
      return;
    }

    setState(() => _isRemoving = true);
    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;
    await Future<void>.sync(() async => action.onPressed?.call());
  }

  List<Widget> _buildActions(List<AppSlidableActionSpec> actions) {
    return actions
        .map(
          (action) => CustomSlidableAction(
            padding: EdgeInsets.zero,
            onPressed: (_) => unawaited(_runAction(action)),
            backgroundColor: action.backgroundColor,
            child: _ActionContent(icon: action.icon, label: action.label),
          ),
        )
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerMove: (event) {
        if (event.delta.dx.abs() > 3 && !_didFireSwipeHaptic) {
          _didFireSwipeHaptic = true;
          unawaited(HapticFeedback.mediumImpact());
        }
      },
      onPointerUp: (_) => _didFireSwipeHaptic = false,
      onPointerCancel: (_) => _didFireSwipeHaptic = false,
      child: AnimatedSize(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 200),
          opacity: _isRemoving ? 0 : 1,
          child: SizedBox(
            height: _isRemoving ? 0 : widget.height,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              child: Slidable(
                groupTag: widget.groupTag,
                startActionPane: widget.startActions.isEmpty
                    ? null
                    : ActionPane(
                        motion: const StretchMotion(),
                        extentRatio: widget.startActionExtentRatio,
                        children: _buildActions(widget.startActions),
                      ),
                endActionPane: widget.endActions.isEmpty
                    ? null
                    : ActionPane(
                        motion: const StretchMotion(),
                        extentRatio: widget.endActionExtentRatio,
                        children: _buildActions(widget.endActions),
                      ),
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionContent extends StatelessWidget {
  const _ActionContent({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final safeIconSize = availableWidth.clamp(12.0, 18.0);
        final showLabel = availableWidth >= 44;

        return ClipRect(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white, size: safeIconSize),
                if (showLabel) ...[
                  const SizedBox(height: 3),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: availableWidth),
                    child: Text(
                      label,
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.clip,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class AppSlidableItem extends AppSlideAction {
  const AppSlidableItem({
    required super.child,
    super.key,
    super.groupTag,
    super.startActions,
    super.endActions,
    super.height,
    super.borderRadius,
    super.startActionExtentRatio,
    super.endActionExtentRatio,
  });
}
