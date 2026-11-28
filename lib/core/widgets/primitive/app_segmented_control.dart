import 'package:flutter/material.dart';
import '../../theme/design_tokens.dart';

/// Apple tarzı, kayan arka plan (sliding background) animasyonuna sahip
/// yüksek kaliteli (premium) segmented control bileşeni.
///
/// [values] ve [labels] üzerinden çalışır. Seçili olan öğe [selectedValue]
/// ile belirtilir ve seçim değiştiğinde [onValueChanged] tetiklenir.
class AppSegmentedControl<T> extends StatelessWidget {
  const AppSegmentedControl({
    required this.values,
    required this.labels,
    required this.selectedValue,
    required this.onValueChanged,
    super.key,
    this.height = 34,
    this.padding = const EdgeInsets.all(4),
    this.borderRadius,
    this.itemWidth = 84, // Her bir öğe için varsayılan genişlik
  }) : assert(
         values.length == labels.length,
         'Values and labels must have same length',
       );

  final List<T> values;
  final Map<T, String> labels;
  final T selectedValue;
  final ValueChanged<T> onValueChanged;
  final double height;
  final EdgeInsets padding;
  final double? borderRadius;
  final double itemWidth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final resolvedRadius = borderRadius ?? spacing.radiusMd;
    final selectedIndex = values.indexOf(selectedValue);
    final totalWidth = itemWidth * values.length;

    return Container(
      width: totalWidth + padding.horizontal,
      height: height + padding.vertical,
      padding: padding,
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        borderRadius: BorderRadius.circular(resolvedRadius),
      ),
      child: Stack(
        children: [
          // Sliding active background
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            left: selectedIndex * itemWidth,
            width: itemWidth,
            top: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: tokens.bgPrimary,
                borderRadius: BorderRadius.circular(resolvedRadius - 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),

          // Interactive labels
          Row(
            children: [
              for (final value in values)
                SizedBox(
                  width: itemWidth,
                  child: GestureDetector(
                    onTap: () => onValueChanged(value),
                    behavior: HitTestBehavior.opaque,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelMedium!.copyWith(
                            color: value == selectedValue
                                ? tokens.textPrimary
                                : tokens.textSecondary,
                            fontWeight: value == selectedValue
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              labels[value]!,
                              maxLines: 1,
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
