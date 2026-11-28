import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/primitive/app_button_group.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';
import 'app_button_group_interactive_section.dart';

class AppButtonGroupDemo extends StatefulWidget {
  const AppButtonGroupDemo({super.key});

  @override
  State<AppButtonGroupDemo> createState() => _AppButtonGroupDemoState();
}

class _AppButtonGroupDemoState extends State<AppButtonGroupDemo> {
  String _joinedSingleSelection = 'Day';
  String _separatedSingleSelection = 'List';
  Set<String> _joinedMultiSelection = {'Sal', 'Per'};
  Set<String> _separatedMultiSelection = {'Bold', 'Italic'};

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppButtonGroup',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Joined (Yapışık) — Tekli Seçim'),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppButtonGroup<String>(
                  items: const [
                    AppButtonGroupItem(value: 'Day', label: 'Gün'),
                    AppButtonGroupItem(value: 'Week', label: 'Hafta'),
                    AppButtonGroupItem(value: 'Month', label: 'Ay'),
                    AppButtonGroupItem(value: 'Year', label: 'Yıl'),
                  ],
                  selectedValues: {_joinedSingleSelection},
                  onSelectionChanged: (values) {
                    if (values.isNotEmpty) {
                      setState(() => _joinedSingleSelection = values.first);
                    }
                  },
                ),
                const SizedBox(height: 12),
                Text('Seçili: $_joinedSingleSelection'),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Separated (Ayrık) — Tekli Seçim'),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppButtonGroup<String>(
                  layout: AppButtonGroupLayout.separated,
                  items: const [
                    AppButtonGroupItem(
                      value: 'List',
                      label: 'Liste',
                      icon: LucideIcons.list,
                    ),
                    AppButtonGroupItem(
                      value: 'Grid',
                      label: 'Grid',
                      icon: LucideIcons.layoutGrid,
                    ),
                    AppButtonGroupItem(
                      value: 'Gallery',
                      label: 'Galeri',
                      icon: LucideIcons.image,
                    ),
                  ],
                  selectedValues: {_separatedSingleSelection},
                  onSelectionChanged: (values) {
                    if (values.isNotEmpty) {
                      setState(() => _separatedSingleSelection = values.first);
                    }
                  },
                ),
                const SizedBox(height: 12),
                Text('Seçili: $_separatedSingleSelection'),
              ],
            ),
          ),
          const ExplorerSectionHeader(
            title: 'Joined — Çoklu Seçim (Multi-Select)',
          ),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppButtonGroup<String>(
                  selectionMode: AppButtonGroupSelectionMode.multiple,
                  items: const [
                    AppButtonGroupItem(value: 'Pzt', label: 'Pzt'),
                    AppButtonGroupItem(value: 'Sal', label: 'Sal'),
                    AppButtonGroupItem(value: 'Çar', label: 'Çar'),
                    AppButtonGroupItem(value: 'Per', label: 'Per'),
                    AppButtonGroupItem(value: 'Cum', label: 'Cum'),
                    AppButtonGroupItem(value: 'Cmt', label: 'Cmt'),
                    AppButtonGroupItem(value: 'Paz', label: 'Paz'),
                  ],
                  selectedValues: _joinedMultiSelection,
                  onSelectionChanged: (values) =>
                      setState(() => _joinedMultiSelection = values),
                ),
                const SizedBox(height: 12),
                Text(
                  'Seçili Günler: '
                  '${_joinedMultiSelection.toList()..sort((a, b) => _weekdayOrder(a).compareTo(_weekdayOrder(b)))}',
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(
            title: 'Separated — Çoklu Seçim (Multi-Select Toolbar)',
          ),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppButtonGroup<String>(
                  layout: AppButtonGroupLayout.separated,
                  selectionMode: AppButtonGroupSelectionMode.multiple,
                  items: const [
                    AppButtonGroupItem(
                      value: 'Bold',
                      label: 'Kalın',
                      icon: LucideIcons.bold,
                    ),
                    AppButtonGroupItem(
                      value: 'Italic',
                      label: 'İtalik',
                      icon: LucideIcons.italic,
                    ),
                    AppButtonGroupItem(
                      value: 'Underline',
                      label: 'Altı Çizili',
                      icon: LucideIcons.underline,
                    ),
                  ],
                  selectedValues: _separatedMultiSelection,
                  onSelectionChanged: (values) =>
                      setState(() => _separatedMultiSelection = values),
                ),
                const SizedBox(height: 12),
                Text('Formatlar: ${_separatedMultiSelection.join(', ')}'),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'State Varyantları'),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ButtonGroupStateRow(
                  label: 'Normal',
                  child: AppButtonGroup<int>(
                    items: const [
                      AppButtonGroupItem(value: 1, label: 'A'),
                      AppButtonGroupItem(value: 2, label: 'B'),
                      AppButtonGroupItem(value: 3, label: 'C'),
                    ],
                    selectedValues: const {2},
                    onSelectionChanged: (_) {},
                  ),
                ),
                const SizedBox(height: 16),
                ButtonGroupStateRow(
                  label: 'Orta Eleman Disabled',
                  child: AppButtonGroup<int>(
                    items: const [
                      AppButtonGroupItem(value: 1, label: 'A'),
                      AppButtonGroupItem(value: 2, label: 'B', enabled: false),
                      AppButtonGroupItem(value: 3, label: 'C'),
                    ],
                    selectedValues: const {1},
                    onSelectionChanged: (_) {},
                  ),
                ),
                const SizedBox(height: 16),
                ButtonGroupStateRow(
                  label: 'Grup Disabled',
                  child: AppButtonGroup<int>(
                    items: const [
                      AppButtonGroupItem(value: 1, label: 'A'),
                      AppButtonGroupItem(value: 2, label: 'B'),
                      AppButtonGroupItem(value: 3, label: 'C'),
                    ],
                    selectedValues: const {3},
                    enabled: false,
                    onSelectionChanged: (_) {},
                  ),
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Interactive Controls'),
          const AppButtonGroupInteractiveSection(),
        ],
      ),
    );
  }

  int _weekdayOrder(String day) {
    const order = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
    return order.indexOf(day);
  }
}
