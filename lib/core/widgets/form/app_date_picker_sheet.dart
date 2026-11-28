import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../primitive/app_button.dart';
import 'app_date_picker_header.dart';
import 'app_date_picker_views.dart';

class AppDatePickerSheet extends StatefulWidget {
  const AppDatePickerSheet({
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
    required this.applyLabel,
    super.key,
  });

  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final String applyLabel;

  @override
  State<AppDatePickerSheet> createState() => _AppDatePickerSheetState();
}

class _AppDatePickerSheetState extends State<AppDatePickerSheet> {
  late DateTime _displayedMonth;
  late DateTime _selectedDate;
  DatePickerViewMode _view = DatePickerViewMode.days;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
    _displayedMonth = DateTime(_selectedDate.year, _selectedDate.month);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final localizations = MaterialLocalizations.of(context);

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
            mainAxisSize: MainAxisSize.min,
            children: [
              AppDatePickerHeader(
                view: _view,
                displayedMonth: _displayedMonth,
                firstDate: widget.firstDate,
                lastDate: widget.lastDate,
                onToggleView: () {
                  setState(() {
                    _view = _view == DatePickerViewMode.years
                        ? DatePickerViewMode.days
                        : DatePickerViewMode.years;
                  });
                },
                onPrevious: () => setState(_moveBackward),
                onNext: () => setState(_moveForward),
              ),
              SizedBox(height: spacing.s3),
              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  switchInCurve: Curves.easeOut,
                  switchOutCurve: Curves.easeOut,
                  child: switch (_view) {
                    DatePickerViewMode.days => AppDatePickerDayView(
                      displayedMonth: _displayedMonth,
                      selectedDate: _selectedDate,
                      firstDate: widget.firstDate,
                      lastDate: widget.lastDate,
                      onSelectDate: (date) =>
                          setState(() => _selectedDate = date),
                    ),
                    DatePickerViewMode.months => AppDatePickerMonthView(
                      displayedYear: _displayedMonth.year,
                      displayedMonth: _displayedMonth.month,
                      firstDate: widget.firstDate,
                      lastDate: widget.lastDate,
                      onSelectMonth: _selectMonth,
                    ),
                    DatePickerViewMode.years => AppDatePickerYearView(
                      firstDate: widget.firstDate,
                      lastDate: widget.lastDate,
                      displayedYear: _displayedMonth.year,
                      onSelectYear: _selectYear,
                    ),
                  },
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: spacing.s4),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            localizations.formatFullDate(_selectedDate),
            style: theme.textTheme.labelMedium?.copyWith(
              color: colors.textSecondary,
            ),
          ),
        ),
        SizedBox(height: spacing.s6),
        AppButton.primary(
          key: const Key('datePickerApplyButton'),
          isFullWidth: true,
          onPressed: () => Navigator.of(context).pop(_selectedDate),
          child: Text(widget.applyLabel),
        ),
      ],
    );
  }

  void _moveBackward() {
    _displayedMonth = _view == DatePickerViewMode.months
        ? DateTime(_displayedMonth.year - 1, _displayedMonth.month)
        : DateTime(_displayedMonth.year, _displayedMonth.month - 1);
  }

  void _moveForward() {
    _displayedMonth = _view == DatePickerViewMode.months
        ? DateTime(_displayedMonth.year + 1, _displayedMonth.month)
        : DateTime(_displayedMonth.year, _displayedMonth.month + 1);
  }

  void _selectYear(int year) {
    setState(() {
      final month = _validMonthForYear(year, _displayedMonth.month);
      _displayedMonth = DateTime(year, month);
      _view = DatePickerViewMode.months;
    });
  }

  int _validMonthForYear(int year, int preferredMonth) {
    final minimum = year == widget.firstDate.year ? widget.firstDate.month : 1;
    final maximum = year == widget.lastDate.year ? widget.lastDate.month : 12;
    return preferredMonth.clamp(minimum, maximum);
  }

  void _selectMonth(int month) {
    final year = _displayedMonth.year;
    final maximumDay = DateUtils.getDaysInMonth(year, month);
    var selected = DateTime(
      year,
      month,
      _selectedDate.day.clamp(1, maximumDay),
    );
    if (selected.isBefore(widget.firstDate)) selected = widget.firstDate;
    if (selected.isAfter(widget.lastDate)) selected = widget.lastDate;

    setState(() {
      _displayedMonth = DateTime(year, month);
      _selectedDate = dateOnly(selected);
      _view = DatePickerViewMode.days;
    });
  }
}
