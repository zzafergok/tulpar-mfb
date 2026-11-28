import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppAppBar varyantlarını kısıtlı preview alanlarında gösterir.
class AppAppBarDemo extends StatelessWidget {
  const AppAppBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const ExplorerDemoScaffold(
      title: 'AppAppBar',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExplorerSectionHeader(title: 'Variants'),
          ExplorerDemoContainer(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _AppBarPreview(title: 'Standard'),
                SizedBox(height: 16),
                _AppBarPreview(title: 'Large Title', isLargeTitle: true),
                SizedBox(height: 16),
                _AppBarPreview(title: 'Back Button', showLeading: true),
                SizedBox(height: 16),
                _AppBarPreview(title: 'Actions', showActions: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AppBarPreview extends StatelessWidget {
  const _AppBarPreview({
    required this.title,
    this.isLargeTitle = false,
    this.showLeading = false,
    this.showActions = false,
  });

  final String title;
  final bool isLargeTitle;
  final bool showLeading;
  final bool showActions;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: isLargeTitle ? 96 : 76,
        child: Scaffold(
          appBar: AppAppBar(
            title: Text(title),
            isLargeTitle: isLargeTitle,
            leading: showLeading
                ? IconButton(
                    onPressed: () {},
                    icon: const Icon(LucideIcons.arrowLeft),
                  )
                : null,
            actions: showActions
                ? [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(LucideIcons.search),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(LucideIcons.ellipsisVertical),
                    ),
                  ]
                : null,
          ),
        ),
      ),
    );
  }
}
