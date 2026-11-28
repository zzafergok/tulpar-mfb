import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../compound/app_bottom_sheet.dart';
import '../primitive/app_text_field.dart';
import 'app_time_picker_sheet.dart';

export 'app_time_picker_sheet.dart' show AppTimePickerSheet;

/// Saat seçimi için bottom sheet tabanlı form alanını sunar.
///
/// Toplantı, hatırlatıcı ve görev planlama akışlarında kullanılır. Alan
/// dokunulduğunda wheel picker açılır ve seçim onay ile dışarı aktarılır.
class AppTimePicker extends StatelessWidget {
  const AppTimePicker({
    required this.onTimeSelected,
    super.key,
    this.initialTime,
    this.use24HourFormat = false,
    this.labelText,
    this.hintText = 'Select time',
    this.sheetTitle,
    this.applyLabel = 'Apply Time',
    this.enabled = true,
  });

  final TimeOfDay? initialTime;
  final ValueChanged<TimeOfDay> onTimeSelected;
  final bool use24HourFormat;
  final String? labelText;
  final String hintText;
  final String? sheetTitle;
  final String applyLabel;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final effective24HourFormat =
        use24HourFormat || MediaQuery.of(context).alwaysUse24HourFormat;

    return AppTextField(
      label: labelText ?? '',
      value: _formatTime(
        context,
        initialTime ?? TimeOfDay.now(),
        effective24HourFormat,
      ),
      hintText: hintText,
      enabled: enabled,
      readOnly: true,
      onTap: enabled ? () => _openPicker(context, effective24HourFormat) : null,
      trailing: const Icon(LucideIcons.clock3),
    );
  }

  Future<void> _openPicker(BuildContext context, bool use24Hour) async {
    final selected = await AppBottomSheet.showCustom<TimeOfDay>(
      context,
      title: sheetTitle ?? labelText ?? 'Select Time',
      maxHeightFactor: 0.62,
      builder: (_) => AppTimePickerSheet(
        initialTime: initialTime ?? TimeOfDay.now(),
        use24HourFormat: use24Hour,
        applyLabel: applyLabel,
      ),
    );

    if (selected != null) {
      onTimeSelected(selected);
    }
  }

  String _formatTime(BuildContext context, TimeOfDay time, bool use24Hour) {
    final materialLocalizations = MaterialLocalizations.of(context);
    return materialLocalizations.formatTimeOfDay(
      time,
      alwaysUse24HourFormat: use24Hour,
    );
  }
}
