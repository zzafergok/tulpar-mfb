import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppRadioGroup'un dikey ve yatay yerleşimini gösterir.
class AppRadioGroupDemo extends StatefulWidget {
  const AppRadioGroupDemo({super.key});

  @override
  State<AppRadioGroupDemo> createState() => _AppRadioGroupDemoState();
}

class _AppRadioGroupDemoState extends State<AppRadioGroupDemo> {
  String _verticalValue = 'A';
  String _horizontalValue = 'A';

  static const _options = [
    AppRadioOption(label: 'Option A', value: 'A'),
    AppRadioOption(label: 'Option B', value: 'B'),
    AppRadioOption(label: 'Option C', value: 'C'),
    AppRadioOption(label: 'Option D', value: 'D'),
  ];

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppRadioGroup',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Vertical'),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppRadioGroup(
                  options: _options,
                  groupValue: _verticalValue,
                  onChanged: (value) =>
                      setState(() => _verticalValue = value as String),
                ),
                const SizedBox(height: 12),
                Text('Seçili değer: $_verticalValue'),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Horizontal'),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppRadioGroup(
                  options: _options,
                  direction: Axis.horizontal,
                  groupValue: _horizontalValue,
                  onChanged: (value) =>
                      setState(() => _horizontalValue = value as String),
                ),
                const SizedBox(height: 12),
                Text('Seçili değer: $_horizontalValue'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
