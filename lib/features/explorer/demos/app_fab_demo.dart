import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppFab bileşenini gerçek konumuna yakın biçimde gösterir.
class AppFabDemo extends StatefulWidget {
  const AppFabDemo({super.key});

  @override
  State<AppFabDemo> createState() => _AppFabDemoState();
}

class _AppFabDemoState extends State<AppFabDemo> {
  String _label = '';
  bool _enabled = true;

  @override
  Widget build(BuildContext context) {
    final isExtended = _label.trim().isNotEmpty;

    return ExplorerDemoScaffold(
      title: 'AppFAB',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Preview'),
          ExplorerDemoContainer(
            padding: EdgeInsets.zero,
            child: SizedBox(
              height: 260,
              child: Stack(
                children: [
                  const Positioned(
                    top: 20,
                    left: 20,
                    right: 20,
                    child: Text('FAB demo alanı'),
                  ),
                  Positioned(
                    right: 20,
                    bottom: 20,
                    child: AppFab(
                      heroTag: 'explorer-fab',
                      onPressed: _enabled ? () {} : null,
                      icon: const Icon(LucideIcons.plus),
                      variant: isExtended
                          ? AppFabVariant.extended
                          : AppFabVariant.standard,
                      label: isExtended ? Text(_label) : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ExplorerSectionHeader(title: 'Interactive'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                ExplorerControlRow(
                  label: 'Etiket',
                  control: SizedBox(
                    width: 180,
                    child: AppTextField(
                      value: _label,
                      onChanged: (value) => setState(() => _label = value),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Enabled',
                  showDivider: false,
                  control: AppSwitch(
                    value: _enabled,
                    onChanged: (value) => setState(() => _enabled = value),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
