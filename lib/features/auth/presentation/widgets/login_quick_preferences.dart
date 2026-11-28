import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../../../../core/theme/design_tokens.dart';

class LoginQuickPreferences extends StatelessWidget {
  const LoginQuickPreferences({
    required this.colors,
    required this.spacing,
    required this.textTheme,
    required this.localeFlag,
    required this.localeCode,
    required this.isDarkTheme,
    required this.onLocalePressed,
    required this.onThemeChanged,
    super.key,
  });

  final AppColors colors;
  final AppSpacingTheme spacing;
  final TextTheme textTheme;
  final String localeFlag;
  final String localeCode;
  final bool isDarkTheme;
  final VoidCallback onLocalePressed;
  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        LoginThemeToggle(value: isDarkTheme, onChanged: onThemeChanged),
        Gap(spacing.s4),
        LoginPillButton(
          onPressed: onLocalePressed,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(localeFlag, style: const TextStyle(fontSize: 16)),
              Gap(spacing.s1),
              Text(
                localeCode,
                style: textTheme.labelLarge?.copyWith(
                  color: colors.textPrimary,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Gap(spacing.s1),
              Icon(
                LucideIcons.chevronDown,
                color: colors.textSecondary,
                size: 18,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class LoginThemeToggle extends StatelessWidget {
  const LoginThemeToggle({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;
    final spacing = Theme.of(context).spacing;

    return Semantics(
      label: AppLocalizations.of(context)!.themeSectionTitle,
      button: true,
      toggled: value,
      onTap: () => onChanged(!value),
      child: GestureDetector(
        onTap: () => onChanged(!value),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(spacing.radiusFull),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: AnimatedContainer(
              duration: 220.ms,
              curve: Curves.easeOutCubic,
              width: 84,
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              decoration: BoxDecoration(
                color: colors.bgOverlay.withValues(alpha: 0.42),
                borderRadius: BorderRadius.circular(spacing.radiusFull),
                border: Border.all(
                  color: colors.borderDefault.withValues(alpha: 0.28),
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedAlign(
                    duration: 220.ms,
                    curve: Curves.easeOutCubic,
                    alignment: value
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.surfaceInverse,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Icon(
                          LucideIcons.sun,
                          size: 15,
                          color: value
                              ? colors.textSecondary.withValues(alpha: 0.8)
                              : colors.textInverse,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: Icon(
                          LucideIcons.moon,
                          size: 15,
                          color: value
                              ? colors.textInverse
                              : colors.textSecondary.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LoginPillButton extends StatelessWidget {
  const LoginPillButton({
    required this.onPressed,
    required this.child,
    super.key,
  });

  final VoidCallback onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;
    final spacing = Theme.of(context).spacing;

    return ClipRRect(
      borderRadius: BorderRadius.circular(spacing.radiusFull),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            child: Container(
              height: 40,
              padding: EdgeInsets.symmetric(
                horizontal: spacing.s4,
                vertical: spacing.s2,
              ),
              decoration: BoxDecoration(
                color: colors.bgOverlay.withValues(alpha: 0.42),
                borderRadius: BorderRadius.circular(spacing.radiusFull),
                border: Border.all(
                  color: colors.borderDefault.withValues(alpha: 0.28),
                ),
              ),
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );
  }
}
