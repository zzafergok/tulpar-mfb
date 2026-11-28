import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import 'app_calendar_utils.dart';

class AppDatePickerHeader extends StatelessWidget {
  const AppDatePickerHeader({
    required this.view,
    required this.displayedMonth,
    required this.firstDate,
    required this.lastDate,
    required this.onToggleView,
    required this.onPrevious,
    required this.onNext,
    super.key,
  });

  final DatePickerViewMode view;
  final DateTime displayedMonth;
  final DateTime firstDate;
  final DateTime lastDate;
  final VoidCallback onToggleView;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final canGoPrevious = view == DatePickerViewMode.months
        ? displayedMonth.year > firstDate.year
        : !isSameMonth(
            displayedMonth,
            DateTime(firstDate.year, firstDate.month),
          );
    final canGoNext = view == DatePickerViewMode.months
        ? displayedMonth.year < lastDate.year
        : !isSameMonth(displayedMonth, DateTime(lastDate.year, lastDate.month));

    final title = switch (view) {
      DatePickerViewMode.days => MaterialLocalizations.of(
        context,
      ).formatMonthYear(displayedMonth),
      DatePickerViewMode.months => '${displayedMonth.year}',
      DatePickerViewMode.years => '${firstDate.year} – ${lastDate.year}',
    };

    return Row(
      children: [
        Expanded(
          child: Semantics(
            button: true,
            value: title,
            child: InkWell(
              key: const Key('datePickerMonthYearButton'),
              onTap: onToggleView,
              borderRadius: BorderRadius.circular(theme.spacing.radiusMd),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      view == DatePickerViewMode.years
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      size: 18,
                      color: colors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (view != DatePickerViewMode.years)
          IconButton(
            onPressed: canGoPrevious ? onPrevious : null,
            icon: const Icon(Icons.chevron_left_rounded),
          ),
        if (view != DatePickerViewMode.years)
          IconButton(
            onPressed: canGoNext ? onNext : null,
            icon: const Icon(Icons.chevron_right_rounded),
          ),
      ],
    );
  }
}
