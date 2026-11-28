import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../../../../app/router/app_route_data.dart';
import '../../../../core/auth/auth_providers.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';
import '../widgets/home_placeholders.dart';
import '../widgets/profile_widgets.dart';

/// Showcase screen. Uses static/local data intentionally.
/// To connect to a real data source, follow the standard Clean Architecture pattern:
/// provider → use case → repository → data source.
class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(currentAuthUserProvider);
    final userLabel = user?.displayLabel ?? l10n.profilePlaceholderName;
    final userHandle = user?.email ?? user?.id ?? l10n.profilePlaceholderHandle;

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Custom Header
          SliverToBoxAdapter(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Gradient Background
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        tokens.accentPrimary.withValues(alpha: 0.15),
                        tokens.bgPrimary,
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: spacing.s4 + MediaQuery.of(context).padding.top,
                  right: spacing.s4,
                  child: IconButton(
                    onPressed: () =>
                        const SettingsRouteData().push<void>(context),
                    icon: Container(
                      padding: EdgeInsets.all(spacing.s2),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        LucideIcons.settings,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),

                // Avatar and Name Section
                Positioned(
                  bottom: -60,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: tokens.accentPrimary,
                                width: 2.5,
                              ),
                              color: tokens.bgPrimary,
                            ),
                            child: HomePlaceholderAvatar(
                              label: userLabel,
                              size: 80,
                              showOnlineIndicator: true,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: spacing.s4),
                      Text(
                        userLabel,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -1,
                        ),
                      ),
                      Text(
                        userHandle,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: spacing.s12 * 2)),

          // Stats Horizontal Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.s6),
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: spacing.s4,
                  horizontal: spacing.s2,
                ),
                decoration: BoxDecoration(
                  color: tokens.bgSecondary,
                  borderRadius: BorderRadius.circular(spacing.radius2xl),
                  border: Border.all(
                    color: tokens.borderDefault.withValues(alpha: 0.5),
                  ),
                ),
                child: Row(
                  children: [
                    ProfileStatItem(
                      value: '42',
                      label: l10n.profileStatProjects,
                    ),
                    const ProfileStatDivider(),
                    ProfileStatItem(
                      value: '1.2k',
                      label: l10n.profileStatActivities,
                    ),
                    const ProfileStatDivider(),
                    ProfileStatItem(value: '98', label: l10n.profileStatScore),
                  ],
                ),
              ),
            ),
          ),

          // Tab Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: spacing.s10, bottom: spacing.s4),
              child: AppTabBar(
                backgroundColor: tokens.bgPrimary,
                tabs: [
                  l10n.profileTabPosts,
                  l10n.profileTabCompleted,
                  l10n.profileTabSaved,
                ],
                selectedIndex: _selectedTabIndex,
                onSelected: (index) {
                  setState(() {
                    _selectedTabIndex = index;
                  });
                },
              ),
            ),
          ),

          // Task List (Asymmetric Layout)
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              spacing.s6,
              spacing.s4,
              spacing.s6,
              120,
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                ProfileTaskItemWidget(
                  title: l10n.profileActivityOneTitle,
                  time: l10n.profileActivityOneTime,
                  description: l10n.profileActivityOneDescription,
                ),
                ProfileTaskItemWidget(
                  title: l10n.profileActivityTwoTitle,
                  time: l10n.profileActivityTwoTime,
                  description: l10n.profileActivityTwoDescription,
                ),
                ProfileTaskItemWidget(
                  title: l10n.profileActivityThreeTitle,
                  time: l10n.profileActivityThreeTime,
                  description: l10n.profileActivityThreeDescription,
                ),
                ProfileTaskItemWidget(
                  title: l10n.profileActivityFourTitle,
                  time: l10n.profileActivityFourTime,
                  description: l10n.profileActivityFourDescription,
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
