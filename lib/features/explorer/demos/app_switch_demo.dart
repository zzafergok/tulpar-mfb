import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppSwitch'i gerçek liste satırı bağlamında gösterir.
class AppSwitchDemo extends StatefulWidget {
  const AppSwitchDemo({super.key});

  @override
  State<AppSwitchDemo> createState() => _AppSwitchDemoState();
}

class _AppSwitchDemoState extends State<AppSwitchDemo> {
  bool _notifications = true;
  bool _darkMode = false;
  bool _autoSync = true;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppSwitch',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'List Context'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                AppListTile(
                  title: const Text('Notifications enabled'),
                  trailing: AppSwitch(
                    value: _notifications,
                    onChanged: (value) =>
                        setState(() => _notifications = value),
                  ),
                ),
                const AppDivider(),
                AppListTile(
                  title: const Text('Dark mode'),
                  trailing: AppSwitch(
                    value: _darkMode,
                    onChanged: (value) => setState(() => _darkMode = value),
                  ),
                ),
                const AppDivider(),
                AppListTile(
                  title: const Text('Auto-sync'),
                  trailing: AppSwitch(
                    value: _autoSync,
                    onChanged: (value) => setState(() => _autoSync = value),
                  ),
                ),
                const AppDivider(),
                AppListTile(
                  title: const Text('Disabled switch'),
                  trailing: AppSwitch(
                    value: true,
                    enabled: false,
                    onChanged: (_) {},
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
