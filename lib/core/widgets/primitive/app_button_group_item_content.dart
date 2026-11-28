import 'package:flutter/material.dart';

import 'app_button_group.dart';

class ButtonGroupItemContent<T> extends StatelessWidget {
  const ButtonGroupItemContent({
    required this.item,
    required this.isSelected,
    required this.layout,
    required this.foreground,
    required this.isJoined,
    super.key,
  });

  final AppButtonGroupItem<T> item;
  final bool isSelected;
  final AppButtonGroupLayout layout;
  final Color foreground;
  final bool isJoined;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasIcon = item.icon != null;
    final hasLabel = item.label != null;
    final showCheck = layout == AppButtonGroupLayout.separated && isSelected;

    if (hasIcon && !hasLabel && !showCheck) {
      return Icon(item.icon, size: 18, color: foreground);
    }

    final textStyle = theme.textTheme.labelMedium?.copyWith(
      color: foreground,
      fontSize: 13,
      fontWeight: isJoined ? FontWeight.w600 : FontWeight.w500,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (layout == AppButtonGroupLayout.separated)
          AnimatedSize(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeInOut,
            alignment: Alignment.centerLeft,
            child: showCheck
                ? Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 150),
                      curve: Curves.easeInOut,
                      opacity: showCheck ? 1 : 0,
                      child: Icon(
                        Icons.check_rounded,
                        size: 12,
                        color: foreground,
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        if (hasIcon) ...[
          Icon(item.icon, size: hasLabel ? 16 : 18, color: foreground),
          if (hasLabel) const SizedBox(width: 6),
        ],
        if (hasLabel)
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                item.label!,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: textStyle,
              ),
            ),
          ),
      ],
    );
  }
}
