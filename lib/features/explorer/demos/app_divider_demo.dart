import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppDivider inset varyantlarını gerçek liste bağlamında gösterir.
class AppDividerDemo extends StatelessWidget {
  const AppDividerDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const ExplorerDemoScaffold(
      title: 'AppDivider',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExplorerSectionHeader(title: 'Variants'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                AppListTile(title: Text('Full width divider above')),
                AppDivider(),
                AppListTile(title: Text('Inset left')),
                AppDivider(indent: 16),
                AppListTile(title: Text('Inset both sides')),
                AppDivider(indent: 16, endIndent: 16),
                AppListTile(title: Text('Son satır')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
