import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppListTile varyantlarını ve canlı ayarlarını gösterir.
class AppListTileDemo extends StatefulWidget {
  const AppListTileDemo({super.key});

  @override
  State<AppListTileDemo> createState() => _AppListTileDemoState();
}

class _AppListTileDemoState extends State<AppListTileDemo> {
  String _title = 'Demo satırı';
  String _subtitle = 'İkincil açıklama';
  bool _showLeading = true;
  bool _showTrailing = true;
  bool _enabled = true;
  bool _switchValue = true;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppListTile',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Variants'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                const AppListTile(title: Text('Title only')),
                const AppDivider(),
                const AppListTile(
                  title: Text('Title + Subtitle'),
                  subtitle: Text('Alt açıklama'),
                ),
                const AppDivider(),
                const AppListTile(
                  title: Text('Leading avatar'),
                  leading: AppAvatar(initials: 'AV'),
                ),
                const AppDivider(),
                const AppListTile(
                  title: Text('Leading icon'),
                  leading: Icon(LucideIcons.star),
                ),
                const AppDivider(),
                const AppListTile(title: Text('Trailing chevron')),
                const AppDivider(),
                AppListTile(
                  title: const Text('Trailing switch'),
                  trailing: AppSwitch(
                    value: _switchValue,
                    onChanged: (value) => setState(() => _switchValue = value),
                  ),
                ),
                const AppDivider(),
                const AppListTile(
                  title: Text('Trailing badge'),
                  trailing: AppBadge.count(count: 4),
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Interactive'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                AppListTile(
                  title: Text(_title),
                  subtitle: _subtitle.isEmpty ? null : Text(_subtitle),
                  leading: _showLeading
                      ? const Icon(LucideIcons.folderOpen)
                      : null,
                  trailing: _showTrailing
                      ? const Icon(LucideIcons.chevronRight)
                      : null,
                  onTap: _enabled ? () {} : null,
                ),
                const SizedBox(height: 16),
                ExplorerControlRow(
                  label: 'Title',
                  control: SizedBox(
                    width: 180,
                    child: AppTextField(
                      value: _title,
                      onChanged: (value) => setState(() => _title = value),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Subtitle',
                  control: SizedBox(
                    width: 180,
                    child: AppTextField(
                      value: _subtitle,
                      onChanged: (value) => setState(() => _subtitle = value),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Show Leading',
                  control: AppSwitch(
                    value: _showLeading,
                    onChanged: (value) => setState(() => _showLeading = value),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Show Trailing',
                  control: AppSwitch(
                    value: _showTrailing,
                    onChanged: (value) => setState(() => _showTrailing = value),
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
