import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import 'app_calendar_utils.dart';

class AppDateRangeDayCell extends StatelessWidget {
  const AppDateRangeDayCell({
    required this.day,
    required this.startDate,
    required this.endDate,
    required this.firstDate,
    required this.lastDate,
    required this.onSelect,
    super.key,
  });

  final DateTime? day;
  final DateTime? startDate;
  final DateTime? endDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<DateTime> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    if (day == null) {
      return const AspectRatio(aspectRatio: 1, child: SizedBox());
    }

    final currentDay = day!;
    final isDisabled =
        currentDay.isBefore(firstDate) || currentDay.isAfter(lastDate);
    final isToday = isSameDate(currentDay, DateTime.now());
    final isStart = startDate != null && isSameDate(currentDay, startDate!);
    final isEnd = endDate != null && isSameDate(currentDay, endDate!);
    final isSelected = isStart || isEnd;
    final isInRange =
        startDate != null &&
        endDate != null &&
        currentDay.isAfter(startDate!) &&
        currentDay.isBefore(endDate!);

    final rangeDecoration = BoxDecoration(
      color: isInRange || isSelected
          ? colors.accentPrimarySubtle
          : Colors.transparent,
      borderRadius: BorderRadius.horizontal(
        left: Radius.circular(isStart ? spacing.radiusFull : 0),
        right: Radius.circular(isEnd ? spacing.radiusFull : 0),
      ),
    );

    return Opacity(
      opacity: isDisabled ? 0.45 : 1,
      child: InkWell(
        onTap: isDisabled ? null : () => onSelect(currentDay),
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        child: AspectRatio(
          aspectRatio: 1,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: DecoratedBox(decoration: rangeDecoration),
                ),
              ),
              Container(
                constraints: const BoxConstraints(
                  minWidth: 30,
                  minHeight: 30,
                  maxWidth: 38,
                  maxHeight: 38,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? colors.accentPrimary : Colors.transparent,
                  border: isToday && !isSelected
                      ? Border.all(color: colors.accentPrimarySubtle, width: 2)
                      : null,
                ),
                alignment: Alignment.center,
                child: Text(
                  '${currentDay.day}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: isSelected
                        ? colors.textOnAccent
                        : isDisabled
                        ? colors.textTertiary
                        : colors.textPrimary,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
