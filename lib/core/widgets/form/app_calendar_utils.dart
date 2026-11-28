import 'package:flutter/material.dart';

enum DatePickerViewMode { days, months, years }

bool isSameDate(DateTime left, DateTime right) {
  return left.year == right.year &&
      left.month == right.month &&
      left.day == right.day;
}

bool isSameMonth(DateTime left, DateTime right) {
  return left.year == right.year && left.month == right.month;
}

DateTime dateOnly(DateTime value) =>
    DateTime(value.year, value.month, value.day);

List<List<DateTime?>> buildCalendarWeeks(
  DateTime displayedMonth,
  MaterialLocalizations localizations,
) {
  final daysInMonth = DateUtils.getDaysInMonth(
    displayedMonth.year,
    displayedMonth.month,
  );
  final offset = DateUtils.firstDayOffset(
    displayedMonth.year,
    displayedMonth.month,
    localizations,
  );

  final cells = List<DateTime?>.filled(offset, null, growable: true);
  for (var day = 1; day <= daysInMonth; day++) {
    cells.add(DateTime(displayedMonth.year, displayedMonth.month, day));
  }
  while (cells.length % 7 != 0) {
    cells.add(null);
  }

  return [
    for (var index = 0; index < cells.length; index += 7)
      cells.sublist(index, index + 7),
  ];
}
