import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppCheckboxGroup'un select all ve çoklu seçim davranışını gösterir.
class AppCheckboxGroupDemo extends StatefulWidget {
  const AppCheckboxGroupDemo({super.key});

  @override
  State<AppCheckboxGroupDemo> createState() => _AppCheckboxGroupDemoState();
}

class _AppCheckboxGroupDemoState extends State<AppCheckboxGroupDemo> {
  List<String> _selectedValues = ['A', 'C', 'D'];

  static const _options = [
    AppCheckboxOption(label: 'Option A', value: 'A'),
    AppCheckboxOption(label: 'Option B', value: 'B'),
    AppCheckboxOption(label: 'Option C', value: 'C'),
    AppCheckboxOption(label: 'Option D', value: 'D'),
    AppCheckboxOption(label: 'Option E', value: 'E'),
  ];

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppCheckboxGroup',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Group'),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCheckboxGroup(
                  options: _options,
                  selectedValues: _selectedValues,
                  showSelectAll: true,
                  onChanged: (value) => setState(
                    () => _selectedValues = List<String>.from(value),
                  ),
                ),
                const SizedBox(height: 12),
                Text('${_selectedValues.length} of 5 selected'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
