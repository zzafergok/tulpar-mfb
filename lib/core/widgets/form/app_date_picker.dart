import 'package:flutter/material.dart';

import '../compound/app_bottom_sheet.dart';
import '../primitive/app_text_field.dart';
import 'app_date_picker_sheet.dart';
import 'app_date_picker_views.dart';

export 'app_date_picker_sheet.dart';
export 'app_date_picker_views.dart';

/// Takvim tabanlı tek tarih seçimi alanını sunar.
///
/// Görev oluşturma, planlama ve teslim tarihi girişlerinde kullanılır.
/// Alan, `AppTextField` ile aynı görsel yüzeyi kullanır ve seçimi bottom
/// sheet içindeki temalı takvimden yapar.
class AppDatePicker extends StatelessWidget {
  const AppDatePicker({
    required this.onDateSelected,
    super.key,
    this.initialDate,
    this.firstDate,
    this.lastDate,
    this.labelText,
    this.hintText,
    this.sheetTitle,
    this.applyLabel,
    this.enabled = true,
  });

  final DateTime? initialDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final ValueChanged<DateTime> onDateSelected;
  final String? labelText;
  final String? hintText;
  final String? sheetTitle;
  final String? applyLabel;
  final bool enabled;

  DateTime get _resolvedInitialDate => dateOnly(initialDate ?? DateTime.now());
  DateTime get _resolvedFirstDate => dateOnly(firstDate ?? DateTime(1980));
  DateTime get _resolvedLastDate => dateOnly(lastDate ?? DateTime.now());

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);

    return AppTextField(
      label: labelText ?? '',
      value: initialDate == null
          ? ''
          : localizations.formatMediumDate(initialDate!),
      hintText: hintText ?? localizations.datePickerHelpText,
      enabled: enabled,
      readOnly: true,
      onTap: enabled ? () => _openPicker(context) : null,
      trailing: const Icon(Icons.calendar_today_rounded, size: 18),
    );
  }

  Future<void> _openPicker(BuildContext context) async {
    final localizations = MaterialLocalizations.of(context);

    final selected = await AppBottomSheet.showCustom<DateTime>(
      context,
      title: sheetTitle ?? labelText ?? localizations.datePickerHelpText,
      maxHeightFactor: 0.82,
      builder: (_) => AppDatePickerSheet(
        initialDate: _resolvedInitialDate,
        firstDate: _resolvedFirstDate,
        lastDate: _resolvedLastDate,
        applyLabel: applyLabel ?? localizations.okButtonLabel,
      ),
    );

    if (selected != null) {
      onDateSelected(selected);
    }
  }
}
