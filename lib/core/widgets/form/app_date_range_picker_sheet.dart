import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../primitive/app_button.dart';
import 'app_calendar_utils.dart';
import 'app_date_range_day_cell.dart';

export 'app_date_range_day_cell.dart';

class AppDateRangePickerSheet extends StatefulWidget {
  const AppDateRangePickerSheet({
    required this.initialRange,
    required this.firstDate,
    required this.lastDate,
    required this.applyLabel,
    super.key,
  });

  final DateTimeRange? initialRange;
  final DateTime firstDate;
  final DateTime lastDate;
  final String applyLabel;

  @override
  State<AppDateRangePickerSheet> createState() =>
      _AppDateRangePickerSheetState();
}

class _AppDateRangePickerSheetState extends State<AppDateRangePickerSheet> {
  late DateTime _displayedMonth;
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    _startDate = widget.initialRange == null
        ? null
        : dateOnly(widget.initialRange!.start);
    _endDate = widget.initialRange == null
        ? null
        : dateOnly(widget.initialRange!.end);
    _displayedMonth = DateTime(
      (_startDate ?? DateTime.now()).year,
      (_startDate ?? DateTime.now()).month,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final localizations = MaterialLocalizations.of(context);
    final weeks = buildCalendarWeeks(_displayedMonth, localizations);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(spacing.s4),
          decoration: BoxDecoration(
            color: colors.surfaceSunken,
            borderRadius: BorderRadius.circular(spacing.radiusXl),
            border: Border.all(color: colors.borderDefault),
          ),
          child: Column(
            children: [
              AppDateRangeHeader(
                displayedMonth: _displayedMonth,
                firstDate: widget.firstDate,
                lastDate: widget.lastDate,
                onMonthChanged: (newMonth) {
                  setState(() => _displayedMonth = newMonth);
                },
              ),
              SizedBox(height: spacing.s4),
              Row(
                children: List.generate(7, (index) {
                  final weekday = localizations.narrowWeekdays[index];
                  return Expanded(
                    child: Center(
                      child: Text(
                        weekday,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colors.textSecondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: spacing.s3),
              for (final week in weeks) ...[
                Row(
                  children: [
                    for (final day in week)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: AppDateRangeDayCell(
                            day: day,
                            startDate: _startDate,
                            endDate: _endDate,
                            firstDate: widget.firstDate,
                            lastDate: widget.lastDate,
                            onSelect: _onDaySelected,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
        SizedBox(height: spacing.s4),
        if (_startDate != null || _endDate != null)
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              _selectionLabel(localizations),
              style: theme.textTheme.labelMedium?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ),
        SizedBox(height: spacing.s6),
        AppButton.primary(
          isFullWidth: true,
          onPressed: _startDate != null && _endDate != null
              ? () => Navigator.of(
                  context,
                ).pop(DateTimeRange(start: _startDate!, end: _endDate!))
              : null,
          child: Text(widget.applyLabel),
        ),
      ],
    );
  }

  void _onDaySelected(DateTime day) {
    setState(() {
      if (_startDate == null || (_startDate != null && _endDate != null)) {
        _startDate = day;
        _endDate = null;
        return;
      }

      if (day.isBefore(_startDate!)) {
        _startDate = day;
        return;
      }

      _endDate = day;
    });
  }

  String _selectionLabel(MaterialLocalizations localizations) {
    final startText = _startDate == null
        ? '...'
        : localizations.formatShortDate(_startDate!);
    final endText = _endDate == null
        ? '...'
        : localizations.formatShortDate(_endDate!);
    return '$startText - $endText';
  }
}

class AppDateRangeHeader extends StatelessWidget {
  const AppDateRangeHeader({
    required this.displayedMonth,
    required this.firstDate,
    required this.lastDate,
    required this.onMonthChanged,
    super.key,
  });

  final DateTime displayedMonth;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<DateTime> onMonthChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final canGoPrevious = !isSameMonth(
      displayedMonth,
      DateTime(firstDate.year, firstDate.month),
    );
    final canGoNext = !isSameMonth(
      displayedMonth,
      DateTime(lastDate.year, lastDate.month),
    );

    return Row(
      children: [
        IconButton(
          onPressed: canGoPrevious
              ? () {
                  onMonthChanged(
                    DateTime(displayedMonth.year, displayedMonth.month - 1),
                  );
                }
              : null,
          icon: const Icon(Icons.chevron_left_rounded),
        ),
        Expanded(
          child: Text(
            MaterialLocalizations.of(context).formatMonthYear(displayedMonth),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        IconButton(
          onPressed: canGoNext
              ? () {
                  onMonthChanged(
                    DateTime(displayedMonth.year, displayedMonth.month + 1),
                  );
                }
              : null,
          icon: const Icon(Icons.chevron_right_rounded),
        ),
      ],
    );
  }
}
