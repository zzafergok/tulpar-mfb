import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

class AppDatePickerMonthView extends StatelessWidget {
  const AppDatePickerMonthView({
    required this.displayedYear,
    required this.displayedMonth,
    required this.firstDate,
    required this.lastDate,
    required this.onSelectMonth,
    super.key,
  });

  final int displayedYear;
  final int displayedMonth;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<int> onSelectMonth;

  bool _isMonthEnabled(int month) {
    final firstOfMonth = DateTime(displayedYear, month);
    final lastOfMonth = DateTime(displayedYear, month + 1, 0);
    return !lastOfMonth.isBefore(firstDate) && !firstOfMonth.isAfter(lastDate);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();

    return Column(
      key: const ValueKey('datePickerMonthView'),
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var row = 0; row < 4; row++) ...[
          if (row > 0) SizedBox(height: theme.spacing.s2),
          Row(
            children: [
              for (var col = 0; col < 3; col++) ...[
                if (col > 0) SizedBox(width: theme.spacing.s2),
                Expanded(
                  child: _MonthCell(
                    month: row * 3 + col + 1,
                    displayedMonth: displayedMonth,
                    enabled: _isMonthEnabled(row * 3 + col + 1),
                    locale: locale,
                    onSelectMonth: onSelectMonth,
                  ),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}

class _MonthCell extends StatelessWidget {
  const _MonthCell({
    required this.month,
    required this.displayedMonth,
    required this.enabled,
    required this.locale,
    required this.onSelectMonth,
  });

  final int month;
  final int displayedMonth;
  final bool enabled;
  final String locale;
  final ValueChanged<int> onSelectMonth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final selected = month == displayedMonth;
    final label = DateFormat.MMMM(locale).format(DateTime(2000, month));

    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Material(
        color: selected ? colors.accentPrimary : Colors.transparent,
        borderRadius: BorderRadius.circular(spacing.radiusLg),
        child: InkWell(
          key: ValueKey('datePickerMonth-$month'),
          onTap: enabled ? () => onSelectMonth(month) : null,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: EdgeInsets.symmetric(
              horizontal: spacing.s2,
              vertical: spacing.s2,
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium?.copyWith(
                color: selected
                    ? colors.textOnAccent
                    : enabled
                    ? colors.textPrimary
                    : colors.textTertiary,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AppDatePickerYearView extends StatefulWidget {
  const AppDatePickerYearView({
    required this.firstDate,
    required this.lastDate,
    required this.displayedYear,
    required this.onSelectYear,
    super.key,
  });

  final DateTime firstDate;
  final DateTime lastDate;
  final int displayedYear;
  final ValueChanged<int> onSelectYear;

  @override
  State<AppDatePickerYearView> createState() => _AppDatePickerYearViewState();
}

class _AppDatePickerYearViewState extends State<AppDatePickerYearView> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    final years = [
      for (
        var year = widget.firstDate.year;
        year <= widget.lastDate.year;
        year++
      )
        year,
    ];
    final selectedIndex = years.indexOf(widget.displayedYear);
    final initialOffset = selectedIndex > 0 ? (selectedIndex ~/ 3) * 48.0 : 0.0;
    _scrollController = ScrollController(initialScrollOffset: initialOffset);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final years = [
      for (
        var year = widget.firstDate.year;
        year <= widget.lastDate.year;
        year++
      )
        year,
    ];

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: (screenHeight * 0.35).clamp(200.0, 360.0),
      ),
      child: GridView.builder(
        key: const ValueKey('datePickerYearView'),
        controller: _scrollController,
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 2.1,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: years.length,
        itemBuilder: (context, index) {
          final year = years[index];
          final selected = year == widget.displayedYear;
          return Material(
            color: selected ? colors.accentPrimary : Colors.transparent,
            borderRadius: BorderRadius.circular(spacing.radiusLg),
            child: InkWell(
              key: ValueKey('datePickerYear-$year'),
              onTap: () => widget.onSelectYear(year),
              borderRadius: BorderRadius.circular(spacing.radiusLg),
              child: Container(
                constraints: const BoxConstraints(minHeight: 44),
                alignment: Alignment.center,
                child: Text(
                  '$year',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: selected ? colors.textOnAccent : colors.textPrimary,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
