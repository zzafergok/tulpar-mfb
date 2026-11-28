import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppChip kullanım senaryolarını ve seçim davranışını gösterir.
class AppChipDemo extends StatefulWidget {
  const AppChipDemo({super.key});

  @override
  State<AppChipDemo> createState() => _AppChipDemoState();
}

class _AppChipDemoState extends State<AppChipDemo> {
  final Map<String, bool> _selected = {
    'Design': false,
    'Urgent': true,
    'High': true,
    'Medium': false,
    'Low': false,
  };

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppChip',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Variants'),
          const ExplorerDemoContainer(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                AppChip(label: 'Filter'),
                AppChip(label: 'Selected', isSelected: true),
                AppChip(label: 'Tag', leading: Icon(LucideIcons.tag)),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'States'),
          const ExplorerDemoContainer(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                AppChip(label: 'Normal'),
                IgnorePointer(
                  child: Opacity(
                    opacity: 0.45,
                    child: AppChip(label: 'Disabled'),
                  ),
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Interactive'),
          ExplorerDemoContainer(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _selected.entries
                  .map((entry) {
                    return AppChip(
                      label: entry.key,
                      isSelected: entry.value,
                      onTap: () {
                        setState(() {
                          _selected[entry.key] = !entry.value;
                        });
                      },
                    );
                  })
                  .toList(growable: false),
            ),
          ),
        ],
      ),
    );
  }
}
