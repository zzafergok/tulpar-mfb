import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppTabBar'ın underline ve pill varyantlarını canlı olarak gösterir.
class AppTabBarDemo extends StatefulWidget {
  const AppTabBarDemo({super.key});

  @override
  State<AppTabBarDemo> createState() => _AppTabBarDemoState();
}

class _AppTabBarDemoState extends State<AppTabBarDemo> {
  static const _tabs = ['Overview', 'Specs', 'Files', 'Notes'];
  int _underlineIndex = 0;
  int _pillIndex = 0;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppTabBar',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Underline'),
          ExplorerDemoContainer(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                AppTabBar(
                  tabs: _tabs,
                  selectedIndex: _underlineIndex,
                  onSelected: (index) =>
                      setState(() => _underlineIndex = index),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('Aktif içerik: ${_tabs[_underlineIndex]}'),
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Pill'),
          ExplorerDemoContainer(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                AppTabBar(
                  tabs: _tabs,
                  variant: AppTabBarVariant.pill,
                  selectedIndex: _pillIndex,
                  onSelected: (index) => setState(() => _pillIndex = index),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('Aktif içerik: ${_tabs[_pillIndex]}'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
