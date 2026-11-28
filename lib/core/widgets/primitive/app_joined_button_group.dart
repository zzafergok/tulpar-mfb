import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import 'app_button_group.dart';

class AppJoinedButtonGroup<T> extends StatelessWidget {
  const AppJoinedButtonGroup({
    required this.items,
    required this.selectedValues,
    required this.enabled,
    required this.height,
    required this.radius,
    required this.onItemTap,
    super.key,
  });

  final List<AppButtonGroupItem<T>> items;
  final Set<T> selectedValues;
  final bool enabled;
  final double height;
  final double radius;
  final ValueChanged<T> onItemTap;

  BorderRadius _borderRadiusForIndex(int index, int total, double radius) {
    if (total == 1) {
      return BorderRadius.circular(radius);
    }
    if (index == 0) {
      return BorderRadius.only(
        topLeft: Radius.circular(radius),
        bottomLeft: Radius.circular(radius),
      );
    }
    if (index == total - 1) {
      return BorderRadius.only(
        topRight: Radius.circular(radius),
        bottomRight: Radius.circular(radius),
      );
    }
    return BorderRadius.zero;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: colors.surfaceDefault,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: colors.borderDefault),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var index = 0; index < items.length; index++) ...[
            Expanded(
              child: ButtonGroupItemWidget<T>(
                item: items[index],
                isSelected: selectedValues.contains(items[index].value),
                groupEnabled: enabled,
                layout: AppButtonGroupLayout.joined,
                height: height,
                borderRadius: radius,
                joinedBorderRadius: _borderRadiusForIndex(
                  index,
                  items.length,
                  radius,
                ),
                onTap: () => onItemTap(items[index].value),
              ),
            ),
            if (index != items.length - 1)
              AppJoinedDivider(
                visible:
                    !selectedValues.contains(items[index].value) &&
                    !selectedValues.contains(items[index + 1].value),
              ),
          ],
        ],
      ),
    );
  }
}

class AppJoinedDivider extends StatelessWidget {
  const AppJoinedDivider({required this.visible, super.key});

  final bool visible;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeInOut,
      opacity: visible ? 1 : 0,
      child: Container(width: 1, color: colors.borderDefault),
    );
  }
}
