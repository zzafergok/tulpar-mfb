import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppBottomNavBar preview yüzeyini interaktif olarak gösterir.
class AppBottomNavBarDemo extends StatefulWidget {
  const AppBottomNavBarDemo({super.key});

  @override
  State<AppBottomNavBarDemo> createState() => _AppBottomNavBarDemoState();
}

class _AppBottomNavBarDemoState extends State<AppBottomNavBarDemo> {
  int _activeIndex = 0;
  bool _showBadge = false;

  List<AppBottomNavBarItem> get _items => [
    AppBottomNavBarItem(
      icon: const Icon(LucideIcons.layoutDashboard),
      label: 'Home',
      badgeCount: _showBadge ? 3 : null,
    ),
    const AppBottomNavBarItem(
      icon: Icon(LucideIcons.compass),
      label: 'Explore',
    ),
    const AppBottomNavBarItem(icon: Icon(LucideIcons.inbox), label: 'Inbox'),
    const AppBottomNavBarItem(
      icon: Icon(LucideIcons.circleUserRound),
      label: 'Profile',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppBottomNavBar',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Preview'),
          ExplorerDemoContainer(
            padding: EdgeInsets.zero,
            child: SizedBox(
              height: 120,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: AppBottomNavBar(
                  currentIndex: _activeIndex,
                  onTap: (index) => setState(() => _activeIndex = index),
                  items: _items,
                ),
              ),
            ),
          ),
          const ExplorerSectionHeader(title: 'Interactive'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                ExplorerControlRow(
                  label: 'Aktif Tab',
                  control: SizedBox(
                    width: 220,
                    child: AppRadioGroup(
                      direction: Axis.horizontal,
                      options: const [
                        AppRadioOption(label: '0', value: 0),
                        AppRadioOption(label: '1', value: 1),
                        AppRadioOption(label: '2', value: 2),
                        AppRadioOption(label: '3', value: 3),
                      ],
                      groupValue: _activeIndex,
                      onChanged: (value) =>
                          setState(() => _activeIndex = value as int),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Badge',
                  showDivider: false,
                  control: AppSwitch(
                    value: _showBadge,
                    onChanged: (value) => setState(() => _showBadge = value),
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
