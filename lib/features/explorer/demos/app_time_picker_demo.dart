import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppTimePicker alanını 12/24 saat formatı ile test eder.
class AppTimePickerDemo extends StatefulWidget {
  const AppTimePickerDemo({super.key});

  @override
  State<AppTimePickerDemo> createState() => _AppTimePickerDemoState();
}

class _AppTimePickerDemoState extends State<AppTimePickerDemo> {
  TimeOfDay? _selectedTime;
  bool _use24HourFormat = false;

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);

    return ExplorerDemoScaffold(
      title: 'AppTimePicker',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Picker'),
          AppTimePicker(
            initialTime: _selectedTime,
            use24HourFormat: _use24HourFormat,
            labelText: 'Başlangıç Saati',
            onTimeSelected: (value) => setState(() => _selectedTime = value),
          ),
          const SizedBox(height: 16),
          Text(
            _selectedTime == null
                ? 'Henüz saat seçilmedi'
                : localizations.formatTimeOfDay(
                    _selectedTime!,
                    alwaysUse24HourFormat: _use24HourFormat,
                  ),
          ),
          const ExplorerSectionHeader(title: 'Interactive'),
          ExplorerDemoContainer(
            child: ExplorerControlRow(
              label: '24 Saat',
              showDivider: false,
              control: AppSwitch(
                value: _use24HourFormat,
                onChanged: (value) => setState(() => _use24HourFormat = value),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
