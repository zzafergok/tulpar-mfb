import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/router/app_route_data.dart';
import '../../../../core/auth/auth_providers.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../../../shared/widgets/layout/responsive_grid.dart';
import '../widgets/home_placeholders.dart';

/// Simplified Home Screen.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final showExplorer = ref.watch(appConfigProvider).showExplorer;
    final user = ref.watch(currentAuthUserProvider);
    final userLabel = user?.displayLabel ?? l10n.homeRoleLabel;

    return Scaffold(
      appBar: AppAppBar(
        title: Row(
          children: [
            HomePlaceholderAvatar(label: userLabel),
            SizedBox(width: spacing.s3),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.homeGreeting,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                Text(
                  userLabel,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(LucideIcons.bell, color: tokens.textPrimary),
            onPressed: () => const NotificationsRouteData().push<void>(context),
          ),
          IconButton(
            icon: Icon(LucideIcons.settings, color: tokens.textPrimary),
            onPressed: () => const SettingsRouteData().push<void>(context),
          ),
          SizedBox(width: spacing.s2),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: spacing.s10),
            Icon(
              LucideIcons.layoutDashboard,
              size: 80,
              color: tokens.accentPrimary,
            ),
            SizedBox(height: spacing.s6),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: theme.layout.margin),
              child: Text(
                l10n.homeWelcomeTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                ),
              ),
            ),
            SizedBox(height: spacing.s4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: theme.layout.margin),
              child: Text(
                l10n.homeWelcomeMessage,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ),
            SizedBox(height: spacing.s10),

            // --- 4-Column Grid Demo ---
            Padding(
              padding: EdgeInsets.symmetric(horizontal: theme.layout.margin),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l10n.homeGridSystemTitle,
                  style: theme.textTheme.titleSmall,
                ),
              ),
            ),
            SizedBox(height: spacing.s4),
            ResponsiveGrid(
              useSafeArea: false,
              children: List.generate(
                4,
                (index) => Container(
                  height: 80,
                  decoration: BoxDecoration(
                    color: tokens.accentPrimarySubtle,
                    borderRadius: BorderRadius.circular(spacing.radiusMd),
                    border: Border.all(color: tokens.accentPrimary),
                  ),
                  child: Center(child: Text('${index + 1}')),
                ),
              ),
            ),
            SizedBox(height: spacing.s6),
            ResponsiveGrid(
              useSafeArea: false,
              children: [
                GridSpan(
                  columnSpan: 2,
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      color: tokens.accentSecondarySubtle,
                      borderRadius: BorderRadius.circular(spacing.radiusMd),
                      border: Border.all(color: tokens.accentSecondary),
                    ),
                    child: Center(child: Text(l10n.homeGridSpanLabel)),
                  ),
                ),
                GridSpan(
                  columnSpan: 2,
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      color: tokens.accentTertiarySubtle,
                      borderRadius: BorderRadius.circular(spacing.radiusMd),
                      border: Border.all(color: tokens.accentTertiary),
                    ),
                    child: Center(child: Text(l10n.homeGridSpanLabel)),
                  ),
                ),
              ],
            ),

            if (showExplorer) ...[
              SizedBox(height: spacing.s10),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: theme.layout.margin),
                child: AppButton.primary(
                  onPressed: () =>
                      const ComponentExplorerRouteData().go(context),
                  child: Text(l10n.homeViewComponents),
                ),
              ),
            ],
            SizedBox(height: spacing.s12),
          ],
        ),
      ),
    );
  }
}
