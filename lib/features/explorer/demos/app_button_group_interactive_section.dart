import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/form/app_switch.dart';
import '../../../core/widgets/primitive/app_button_group.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';

class AppButtonGroupInteractiveSection extends StatefulWidget {
  const AppButtonGroupInteractiveSection({super.key});

  @override
  State<AppButtonGroupInteractiveSection> createState() =>
      _AppButtonGroupInteractiveSectionState();
}

class _AppButtonGroupInteractiveSectionState
    extends State<AppButtonGroupInteractiveSection> {
  bool _interactiveSingle = true;
  bool _interactiveJoined = true;
  bool _interactiveEnabled = true;
  Set<int> _interactiveSelection = {1};

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoContainer(
      child: Column(
        children: [
          AppButtonGroup<int>(
            items: const [
              AppButtonGroupItem(value: 0, label: 'Alpha'),
              AppButtonGroupItem(
                value: 1,
                label: 'Beta',
                icon: LucideIcons.zap,
              ),
              AppButtonGroupItem(value: 2, label: 'Gamma'),
            ],
            selectionMode: _interactiveSingle
                ? AppButtonGroupSelectionMode.single
                : AppButtonGroupSelectionMode.multiple,
            layout: _interactiveJoined
                ? AppButtonGroupLayout.joined
                : AppButtonGroupLayout.separated,
            enabled: _interactiveEnabled,
            selectedValues: _interactiveSelection,
            onSelectionChanged: (values) =>
                setState(() => _interactiveSelection = values),
          ),
          const SizedBox(height: 16),
          ExplorerControlRow(
            label: _interactiveSingle ? 'Tek Seçim' : 'Çoklu Seçim',
            control: AppSwitch(
              value: !_interactiveSingle,
              onChanged: (value) {
                setState(() {
                  _interactiveSingle = !value;
                  if (_interactiveSingle && _interactiveSelection.length > 1) {
                    _interactiveSelection = {_interactiveSelection.first};
                  }
                });
              },
            ),
          ),
          ExplorerControlRow(
            label: _interactiveJoined ? 'Yapışık' : 'Ayrık',
            control: AppSwitch(
              value: !_interactiveJoined,
              onChanged: (value) => setState(() => _interactiveJoined = !value),
            ),
          ),
          ExplorerControlRow(
            label: _interactiveEnabled ? 'Aktif' : 'Devre Dışı',
            showDivider: false,
            control: AppSwitch(
              value: _interactiveEnabled,
              onChanged: (value) => setState(() => _interactiveEnabled = value),
            ),
          ),
        ],
      ),
    );
  }
}

class ButtonGroupStateRow extends StatelessWidget {
  const ButtonGroupStateRow({
    required this.label,
    required this.child,
    super.key,
  });

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [Text(label), const SizedBox(height: 8), child],
    );
  }
}
