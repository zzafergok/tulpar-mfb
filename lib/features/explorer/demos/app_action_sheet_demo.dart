import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppActionSheet içindeki contextual aksiyonları gösterir.
class AppActionSheetDemo extends StatelessWidget {
  const AppActionSheetDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppActionSheet',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Open'),
          AppButton.primary(
            isFullWidth: true,
            onPressed: () {
              AppActionSheet.show(
                context,
                title: 'Dosya Aksiyonları',
                message: 'Bu öğe için yapılabilecek işlemleri seçin.',
                actions: [
                  AppAction(
                    label: 'Aç',
                    icon: LucideIcons.externalLink,
                    onTap: () {},
                  ),
                  AppAction(
                    label: 'Paylaş',
                    icon: LucideIcons.share,
                    onTap: () {},
                  ),
                  AppAction(
                    label: 'Yinelenemez',
                    icon: LucideIcons.ban,
                    isEnabled: false,
                    onTap: () {},
                  ),
                  AppAction(
                    label: 'Sil',
                    icon: LucideIcons.trash,
                    isDestructive: true,
                    onTap: () {},
                  ),
                ],
              );
            },
            child: const Text('Show Action Sheet'),
          ),
        ],
      ),
    );
  }
}
