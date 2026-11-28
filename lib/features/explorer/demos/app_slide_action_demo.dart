import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppSlideAction ile gerçek swipe davranışını test eder.
class AppSlideActionDemo extends StatelessWidget {
  const AppSlideActionDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppSlideAction',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppAlert(
            variant: AppAlertVariant.info,
            message: 'Herhangi bir öğede sola kaydırarak aksiyonları açın.',
          ),
          const ExplorerSectionHeader(title: 'Swipe'),
          ExplorerDemoContainer(
            child: Column(
              children: List.generate(3, (index) {
                return AppListTile(
                  title: Text('Kaydırılabilir öğe ${index + 1}'),
                  subtitle: const Text(
                    'Swipe left on any item to reveal actions',
                  ),
                  leading: const Icon(LucideIcons.inbox),
                  endActions: [
                    AppSlidableActionSpec(
                      icon: LucideIcons.archive,
                      label: 'Arşivle',
                      backgroundColor: Theme.of(
                        context,
                      ).colors.actionSwipeArchiveBackground,
                      onPressed: () {},
                    ),
                    AppSlidableActionSpec(
                      icon: LucideIcons.trash,
                      label: 'Sil',
                      backgroundColor: Theme.of(
                        context,
                      ).colors.actionSwipeDeleteBackground,
                      onPressed: () {},
                    ),
                  ],
                  padding: EdgeInsets.zero,
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
