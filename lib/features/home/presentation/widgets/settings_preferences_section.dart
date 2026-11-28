import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../../../../core/localization/locale_controller.dart';
import '../../../../core/localization/locale_selection_sheet.dart';
import '../../../../core/storage/notifications_preference_controller.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../../../../core/widgets/compound/app_bottom_sheet.dart';
import '../../../../core/widgets/form/app_switch.dart';
import 'settings_list_widgets.dart';

String themeModeLabel(AppLocalizations l10n, ThemeMode mode) {
  return switch (mode) {
    ThemeMode.system => l10n.themeSystem,
    ThemeMode.light => l10n.themeLight,
    ThemeMode.dark => l10n.themeDark,
  };
}

Future<void> showThemeModeSelectionSheet({
  required BuildContext context,
  required WidgetRef ref,
  required ThemeMode currentMode,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final selected = await AppBottomSheet.show<ThemeMode>(
    context,
    title: l10n.settingsThemeVisionSectionTitle,
    options: [
      SelectionOption(
        label: l10n.themeLight,
        value: ThemeMode.light,
        icon: LucideIcons.sun,
      ),
      SelectionOption(
        label: l10n.themeDark,
        value: ThemeMode.dark,
        icon: LucideIcons.moon,
      ),
      SelectionOption(
        label: l10n.themeSystem,
        value: ThemeMode.system,
        icon: LucideIcons.settings2,
      ),
    ],
    currentSelection: currentMode,
  );
  if (selected != null) {
    await ref.read(themeModeControllerProvider.notifier).update(selected);
  }
}

class SettingsPreferencesSection extends ConsumerWidget {
  const SettingsPreferencesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currentThemeMode = ref.watch(themeModeControllerProvider);
    final currentLocale = ref.watch(localeControllerProvider);
    final notificationsEnabled = ref.watch(
      notificationsPreferenceControllerProvider,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionHeader(title: l10n.settingsPreferencesSectionTitle),
        SettingsGroup(
          children: [
            SettingsRowItem(
              icon: LucideIcons.moon,
              label: l10n.themeSectionTitle,
              valueWidget: SettingsBadge(
                text: themeModeLabel(l10n, currentThemeMode).toUpperCase(),
              ),
              onTap: () => showThemeModeSelectionSheet(
                context: context,
                ref: ref,
                currentMode: currentThemeMode,
              ),
            ),
            SettingsRowItem(
              icon: LucideIcons.bell,
              label: l10n.settingsNotificationsSectionTitle,
              valueWidget: AppSwitch(
                value: notificationsEnabled,
                onChanged: (value) {
                  ref
                      .read(notificationsPreferenceControllerProvider.notifier)
                      .update(value);
                },
              ),
              showChevron: false,
              onTap: () {
                ref
                    .read(notificationsPreferenceControllerProvider.notifier)
                    .toggle();
              },
            ),
            SettingsRowItem(
              icon: LucideIcons.languages,
              label: l10n.localeSectionTitle,
              value: AppLocaleSupport.optionFor(currentLocale).label(l10n),
              onTap: () => showLocaleSelectionSheet(
                context: context,
                ref: ref,
                currentLocale: currentLocale,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
