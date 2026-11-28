import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppAvatar boyutlarını, image fallback ve online dot durumlarını gösterir.
class AppAvatarDemo extends StatelessWidget {
  const AppAvatarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const ExplorerDemoScaffold(
      title: 'AppAvatar',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExplorerSectionHeader(title: 'Variants'),
          ExplorerDemoContainer(
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                AppAvatar(
                  imageProvider: AssetImage('assets/design/profile_avatar.png'),
                ),
                AppAvatar(initials: 'AS'),
                AppAvatar(initials: 'JD'),
                AppAvatar(initials: 'ZK'),
                AppAvatar(initials: 'SM', size: AppAvatarSize.sm),
                AppAvatar(initials: 'MD'),
                AppAvatar(initials: 'LG', size: AppAvatarSize.lg),
                AppAvatar(initials: 'XL', size: AppAvatarSize.xl),
              ],
            ),
          ),
          ExplorerSectionHeader(title: 'States'),
          ExplorerDemoContainer(
            child: Row(
              children: [
                AppAvatar(
                  initials: 'ON',
                  size: AppAvatarSize.lg,
                  showOnlineIndicator: true,
                ),
                SizedBox(width: 20),
                AppAvatar(initials: 'OFF', size: AppAvatarSize.lg),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
