import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../primitive/app_button.dart';

class AppModalAction {
  const AppModalAction({
    required this.label,
    required this.onTap,
    this.isDestructive = false,
    this.isPrimary = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool isDestructive;
  final bool isPrimary;
}

class AppModalActionButton extends StatelessWidget {
  const AppModalActionButton({required this.action, super.key});

  final AppModalAction action;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;

    if (action.isPrimary) {
      return AppButton.primary(
        isFullWidth: true,
        onPressed: action.onTap,
        child: Text(action.label),
      );
    }

    if (action.isDestructive) {
      return AppModalTextAction(
        label: action.label,
        color: colors.semanticError,
        onTap: action.onTap,
      );
    }

    return AppButton.secondary(
      isFullWidth: true,
      onPressed: action.onTap,
      child: Text(action.label),
    );
  }
}

class AppModalTextAction extends StatelessWidget {
  const AppModalTextAction({
    required this.label,
    required this.color,
    required this.onTap,
    super.key,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return SizedBox(
      width: double.infinity,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: spacing.s4,
              vertical: spacing.s4,
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
