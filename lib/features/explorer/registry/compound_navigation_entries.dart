import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../demos/app_app_bar_demo.dart';
import '../demos/app_bottom_nav_bar_demo.dart';
import '../demos/app_bottom_sheet_demo.dart';
import '../demos/app_card_demo.dart';
import '../demos/app_empty_state_demo.dart';
import '../demos/app_fab_demo.dart';
import '../demos/app_list_tile_demo.dart';
import '../demos/app_skeleton_demo.dart';
import '../demos/app_slide_action_demo.dart';
import '../demos/app_snackbar_demo.dart';
import '../demos/app_tab_bar_demo.dart';
import 'component_entry.dart';

final ExplorerCategory compoundCategory = ExplorerCategory(
  name: 'Compound',
  icon: LucideIcons.layoutDashboard,
  components: [
    ComponentEntry(
      name: 'AppCard',
      description:
          'Kart yüzeyleri, press animasyonu ve media görünümünü sunar.',
      icon: LucideIcons.rectangleHorizontal,
      demoBuilder: (_) => const AppCardDemo(),
    ),
    ComponentEntry(
      name: 'AppListTile',
      description: 'Liste satırı kompozisyonlarını gösterir.',
      icon: LucideIcons.list,
      demoBuilder: (_) => const AppListTileDemo(),
    ),
    ComponentEntry(
      name: 'AppBottomSheet',
      description: 'Özel bottom sheet overlay davranışını test eder.',
      icon: LucideIcons.panelBottom,
      demoBuilder: (_) => const AppBottomSheetDemo(),
    ),
    ComponentEntry(
      name: 'AppEmptyState',
      description: 'Boş veri yüzeyi ve CTA kullanımını gösterir.',
      icon: LucideIcons.inbox,
      demoBuilder: (_) => const AppEmptyStateDemo(),
    ),
    ComponentEntry(
      name: 'AppSkeletonLoader',
      description: 'Skeleton alt bileşenlerini ve geçişi gösterir.',
      icon: LucideIcons.sparkles,
      demoBuilder: (_) => const AppSkeletonDemo(),
    ),
    ComponentEntry(
      name: 'AppSlideAction',
      description: 'Swipe ile aksiyon açan satırları test eder.',
      icon: LucideIcons.arrowLeftRight,
      demoBuilder: (_) => const AppSlideActionDemo(),
    ),
    ComponentEntry(
      name: 'AppSnackbar',
      description: 'Overlay snackbar varyantlarını gösterir.',
      icon: LucideIcons.messageSquare,
      demoBuilder: (_) => const AppSnackbarDemo(),
    ),
  ],
);

final ExplorerCategory navigationCategory = ExplorerCategory(
  name: 'Navigation',
  icon: LucideIcons.route,
  components: [
    ComponentEntry(
      name: 'AppBottomNavBar',
      description: 'Alt navigasyonun preview varyantlarını gösterir.',
      icon: LucideIcons.layoutDashboard,
      demoBuilder: (_) => const AppBottomNavBarDemo(),
    ),
    ComponentEntry(
      name: 'AppAppBar',
      description: 'Standart, large title ve aksiyonlu üst çubukları sunar.',
      icon: LucideIcons.monitor,
      demoBuilder: (_) => const AppAppBarDemo(),
    ),
    ComponentEntry(
      name: 'AppFAB',
      description:
          'Floating action button standart ve extended kullanımını gösterir.',
      icon: LucideIcons.badgePlus,
      demoBuilder: (_) => const AppFabDemo(),
    ),
    ComponentEntry(
      name: 'AppTabBar',
      description: 'Underline ve pill tab varyantlarını test eder.',
      icon: LucideIcons.tableRowsSplit,
      demoBuilder: (_) => const AppTabBarDemo(),
    ),
  ],
);
