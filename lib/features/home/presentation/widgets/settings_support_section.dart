import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../../../../core/app_state/app_startup_controller.dart';
import '../../../../core/auth/auth_providers.dart';
import '../../../../core/localization/locale_controller.dart';
import '../../../../core/providers/update_provider.dart';
import '../../../../core/services/local_app_reset_service.dart';
import '../../../../core/storage/notifications_preference_controller.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../../../../core/widgets/feedback/app_modal.dart';
import 'settings_list_widgets.dart';

class SettingsSupportSection extends ConsumerWidget {
  const SettingsSupportSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final l10n = AppLocalizations.of(context)!;
    final appVersionLabel = ref
        .watch(appVersionLabelProvider)
        .when(
          data: (value) => value,
          loading: () => null,
          error: (_, __) => null,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionHeader(title: l10n.settingsSupportSectionTitle),
        SettingsGroup(
          children: [
            SettingsRowItem(
              icon: LucideIcons.info,
              label: l10n.settingsAboutTitle,
              valueWidget: SettingsBadge(
                text: 'v${appVersionLabel ?? '...'}',
                isPrimary: true,
              ),
            ),
            SettingsRowItem(
              icon: LucideIcons.fileText,
              label: l10n.settingsTermsTitle,
              onTap: () {},
            ),
            SettingsRowItem(
              icon: LucideIcons.shieldCheck,
              label: l10n.settingsPrivacyPolicyTitle,
              onTap: () {},
            ),
            SettingsRowItem(
              icon: LucideIcons.logOut,
              label: l10n.authSignOut,
              labelColor: tokens.semanticError,
              showChevron: false,
              onTap: () => ref.read(authControllerProvider.notifier).signOut(),
            ),
            SettingsRowItem(
              icon: LucideIcons.userX,
              label: l10n.settingsDeleteAccountTitle,
              labelColor: tokens.semanticError,
              showChevron: false,
              onTap: () async {
                await AppModal.show<void>(
                  context,
                  icon: Icon(
                    LucideIcons.triangleAlert,
                    color: tokens.semanticError,
                    size: 32,
                  ),
                  title: l10n.settingsDeleteAccountConfirmTitle,
                  content: Text(l10n.settingsDeleteAccountConfirmMessage),
                  actions: [
                    AppModalAction(
                      label: l10n.settingsCancel,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                    AppModalAction(
                      label: l10n.settingsDeleteAccountConfirmAction,
                      isDestructive: true,
                      onTap: () async {
                        Navigator.of(context).pop();
                        await ref
                            .read(authControllerProvider.notifier)
                            .deleteAccount();
                      },
                    ),
                  ],
                );
              },
            ),
            SettingsRowItem(
              icon: LucideIcons.rotateCcw,
              label: l10n.settingsResetAppStateTitle,
              value: l10n.settingsClearPreferencesValue.toUpperCase(),
              labelColor: tokens.semanticWarning,
              valueColor: tokens.semanticWarning,
              showChevron: false,
              onTap: () async {
                await ref.read(localAppResetServiceProvider).resetToDefaults();
                ref
                  ..invalidate(themeModeControllerProvider)
                  ..invalidate(localeControllerProvider)
                  ..invalidate(notificationsPreferenceControllerProvider)
                  ..invalidate(onboardingCompletionControllerProvider);
              },
            ),
          ],
        ),
      ],
    );
  }
}
