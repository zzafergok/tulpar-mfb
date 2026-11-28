import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppDatePicker alanını canlı seçimle test eder.
class AppDatePickerDemo extends StatefulWidget {
  const AppDatePickerDemo({super.key});

  @override
  State<AppDatePickerDemo> createState() => _AppDatePickerDemoState();
}

class _AppDatePickerDemoState extends State<AppDatePickerDemo> {
  DateTime? _selectedDate;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppDatePicker',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Picker'),
          AppDatePicker(
            initialDate: _selectedDate,
            labelText: 'Teslim Tarihi',
            onDateSelected: (value) => setState(() => _selectedDate = value),
          ),
          const SizedBox(height: 16),
          Text(
            _selectedDate == null
                ? 'Henüz tarih seçilmedi'
                : DateFormat('dd MMMM yyyy').format(_selectedDate!),
          ),
        ],
      ),
    );
  }
}
