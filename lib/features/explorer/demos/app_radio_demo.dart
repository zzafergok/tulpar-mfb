import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppRadio atomunu tekil seçim göstergesi olarak sunar.
class AppRadioDemo extends StatefulWidget {
  const AppRadioDemo({super.key});

  @override
  State<AppRadioDemo> createState() => _AppRadioDemoState();
}

class _AppRadioDemoState extends State<AppRadioDemo> {
  bool _selected = true;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppRadio',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Atom'),
          ExplorerDemoContainer(
            child: AppRadio(
              selected: _selected,
              onTap: () => setState(() => _selected = !_selected),
              label: const Text('Option A'),
            ),
          ),
        ],
      ),
    );
  }
}
