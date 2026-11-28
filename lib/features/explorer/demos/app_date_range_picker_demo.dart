import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppDateRangePicker alanını canlı değer çıktısıyla gösterir.
class AppDateRangePickerDemo extends StatefulWidget {
  const AppDateRangePickerDemo({super.key});

  @override
  State<AppDateRangePickerDemo> createState() => _AppDateRangePickerDemoState();
}

class _AppDateRangePickerDemoState extends State<AppDateRangePickerDemo> {
  DateTimeRange? _range;

  @override
  Widget build(BuildContext context) {
    final formatter = DateFormat('dd MMM');

    return ExplorerDemoScaffold(
      title: 'AppDateRangePicker',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Range'),
          AppDateRangePicker(
            initialRange: _range,
            onRangeSelected: (value) => setState(() => _range = value),
          ),
          const SizedBox(height: 16),
          Text(
            _range == null
                ? 'Henüz aralık seçilmedi'
                : 'Start: ${formatter.format(_range!.start)} — End: ${formatter.format(_range!.end)}',
          ),
        ],
      ),
    );
  }
}
