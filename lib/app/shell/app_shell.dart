import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/config/app_config.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/system_ui_style.dart';
import '../../core/widgets/index.dart';
import 'tab_scroll_reset_scope.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  final _tabScrollResetRevision = ValueNotifier<int>(0);

  void _onItemTapped(int index) {
    _tabScrollResetRevision.value++;
    widget.navigationShell.goBranch(index, initialLocation: true);
  }

  @override
  void dispose() {
    _tabScrollResetRevision.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(appConfigProvider);
    final theme = Theme.of(context);
    final colors = theme.colors;

    final items = <AppBottomNavBarItem>[
      const AppBottomNavBarItem(
        icon: Icon(LucideIcons.layoutDashboard),
        label: 'Home',
      ),
      const AppBottomNavBarItem(
        icon: Icon(LucideIcons.circleUserRound),
        label: 'Profile',
      ),
      if (config.showExplorer)
        const AppBottomNavBarItem(
          icon: Icon(LucideIcons.blocks),
          label: 'Explorer',
        ),
    ];

    return AnnotatedRegion(
      value: appSystemUiOverlayStyle(theme),
      child: Scaffold(
        backgroundColor: colors.bgPrimary,
        extendBody: true,
        resizeToAvoidBottomInset: true,
        body: ColoredBox(
          color: colors.bgPrimary,
          child: TabScrollResetScope(
            resetRevision: _tabScrollResetRevision,
            child: widget.navigationShell,
          ),
        ),
        bottomNavigationBar: AppBottomNavBar(
          currentIndex: widget.navigationShell.currentIndex,
          onTap: _onItemTapped,
          items: items,
        ),
      ),
    );
  }
}
