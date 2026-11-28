import 'package:flutter/material.dart';

import '../compound/app_bottom_sheet.dart';
import '../primitive/app_text_field.dart';
import 'app_date_picker_views.dart';
import 'app_date_range_picker_sheet.dart';

export 'app_date_range_picker_sheet.dart';

/// Başlangıç ve bitiş tarihi seçimini tek bir takvim akışıyla sunar.
///
/// Rezervasyon, rapor filtreleme ve dönem bazlı analiz ekranlarında kullanılır.
/// Köprü highlight yaklaşımıyla seçili aralığın tamamını görsel olarak işler.
class AppDateRangePicker extends StatelessWidget {
  const AppDateRangePicker({
    required this.onRangeSelected,
    super.key,
    this.initialRange,
    this.firstDate,
    this.lastDate,
    this.startLabel,
    this.endLabel,
    this.sheetTitle,
    this.applyLabel,
  });

  final DateTimeRange? initialRange;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final ValueChanged<DateTimeRange> onRangeSelected;
  final String? startLabel;
  final String? endLabel;
  final String? sheetTitle;
  final String? applyLabel;

  DateTime get _resolvedFirstDate =>
      dateOnly(firstDate ?? DateTime(DateTime.now().year - 10));
  DateTime get _resolvedLastDate =>
      dateOnly(lastDate ?? DateTime(DateTime.now().year + 10, 12, 31));

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);
    final resolvedStartLabel = startLabel ?? localizations.dateRangeStartLabel;
    final resolvedEndLabel = endLabel ?? localizations.dateRangeEndLabel;

    return Row(
      children: [
        Expanded(
          child: AppTextField(
            label: resolvedStartLabel,
            value: initialRange == null
                ? ''
                : localizations.formatMediumDate(initialRange!.start),
            hintText: resolvedStartLabel,
            readOnly: true,
            onTap: () => _openPicker(context),
            trailing: const Icon(Icons.calendar_today_rounded, size: 18),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: AppTextField(
            label: resolvedEndLabel,
            value: initialRange == null
                ? ''
                : localizations.formatMediumDate(initialRange!.end),
            hintText: resolvedEndLabel,
            readOnly: true,
            onTap: () => _openPicker(context),
            trailing: const Icon(Icons.calendar_today_rounded, size: 18),
          ),
        ),
      ],
    );
  }

  Future<void> _openPicker(BuildContext context) async {
    final localizations = MaterialLocalizations.of(context);

    final selected = await AppBottomSheet.showCustom<DateTimeRange>(
      context,
      title: sheetTitle ?? localizations.dateRangePickerHelpText,
      maxHeightFactor: 0.84,
      builder: (_) => AppDateRangePickerSheet(
        initialRange: initialRange,
        firstDate: _resolvedFirstDate,
        lastDate: _resolvedLastDate,
        applyLabel: applyLabel ?? localizations.okButtonLabel,
      ),
    );

    if (selected != null) {
      onRangeSelected(selected);
    }
  }
}
