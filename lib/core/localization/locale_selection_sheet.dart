import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../theme/design_tokens.dart';
import '../widgets/index.dart';
import 'locale_controller.dart';

Future<void> showLocaleSelectionSheet({
  required BuildContext context,
  required WidgetRef ref,
  required Locale currentLocale,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final selected = await AppBottomSheet.showCustom<Locale>(
    context,
    title: l10n.localeSectionTitle,
    maxHeightFactor: 0.56,
    builder: (_) =>
        _LocaleSelectionList(currentLocale: currentLocale, l10n: l10n),
  );

  if (selected != null) {
    await ref.read(localeControllerProvider.notifier).update(selected);
  }
}

class _LocaleSelectionList extends StatelessWidget {
  const _LocaleSelectionList({required this.currentLocale, required this.l10n});

  final Locale currentLocale;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (
          var index = 0;
          index < AppLocaleSupport.supportedOptions.length;
          index++
        ) ...[
          _LocaleSelectionTile(
            option: AppLocaleSupport.supportedOptions[index],
            label: AppLocaleSupport.supportedOptions[index].label(l10n),
            isSelected:
                AppLocaleSupport.supportedOptions[index].locale.languageCode ==
                currentLocale.languageCode,
            onTap: () => Navigator.of(
              context,
            ).pop(AppLocaleSupport.supportedOptions[index].locale),
          ),
          if (index != AppLocaleSupport.supportedOptions.length - 1)
            const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _LocaleSelectionTile extends StatelessWidget {
  const _LocaleSelectionTile({
    required this.option,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final AppLocaleOption option;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(spacing.radiusLg),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: EdgeInsets.symmetric(
            horizontal: spacing.s3,
            vertical: spacing.s3,
          ),
          decoration: BoxDecoration(
            color: isSelected ? tokens.accentPrimary : Colors.transparent,
            borderRadius: BorderRadius.circular(spacing.radiusLg),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isSelected
                      ? tokens.textOnAccent.withValues(
                          alpha: theme.brightness == Brightness.dark
                              ? 0.16
                              : 0.18,
                        )
                      : tokens.surfaceRaised,
                  borderRadius: BorderRadius.circular(spacing.radiusMd),
                ),
                alignment: Alignment.center,
                child: Text(
                  option.flagEmoji,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: isSelected
                        ? tokens.textOnAccent
                        : tokens.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              AnimatedOpacity(
                duration: const Duration(milliseconds: 120),
                opacity: isSelected ? 1 : 0,
                child: Icon(
                  LucideIcons.check,
                  color: tokens.textOnAccent,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
