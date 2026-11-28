import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../../../../core/auth/auth_providers.dart';
import '../../../../core/localization/locale_controller.dart';
import '../../../../core/localization/locale_selection_sheet.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../widgets/index.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final textTheme = theme.textTheme;
    final spacing = theme.spacing;
    final layout = theme.layout;
    final l10n = AppLocalizations.of(context)!;
    final authController = ref.watch(authControllerProvider);
    final activeAuthMethod = ref.watch(activeAuthMethodProvider);
    final currentLocale = ref.watch(localeControllerProvider);
    final currentLocaleOption = AppLocaleSupport.optionFor(currentLocale);
    final themeMode = ref.watch(themeModeControllerProvider);
    final isDarkTheme =
        themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            Theme.of(context).brightness == Brightness.dark);

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      body: Stack(
        children: [
          Positioned(
            bottom: -50,
            right: -100,
            child: LoginGlowBlur(
              color: colors.accentPrimary.withValues(alpha: 0.1),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(layout.margin),
              child: Stack(
                children: [
                  CustomScrollView(
                    physics: const BouncingScrollPhysics(),
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Column(
                          children: [
                            const Spacer(flex: 2),
                            LoginGlassLogo(spacing: spacing, colors: colors),
                            Gap(spacing.s8),
                            Text(
                              l10n.appTitle.toUpperCase(),
                              textAlign: TextAlign.center,
                              style: textTheme.displayLarge?.copyWith(
                                letterSpacing: 10,
                                fontWeight: FontWeight.w900,
                              ),
                            ).animate().fadeIn().slideY(begin: 0.2, end: 0),
                            Gap(spacing.s4),
                            Text(
                              l10n.authSubtitle,
                              textAlign: TextAlign.center,
                              style: textTheme.bodyLarge?.copyWith(
                                color: colors.textSecondary,
                                height: 1.5,
                                letterSpacing: 1,
                              ),
                            ).animate().fadeIn(delay: 200.ms),
                            const Spacer(flex: 3),
                            if (authController.hasError)
                              Padding(
                                padding: EdgeInsets.only(bottom: spacing.s4),
                                child: Text(
                                  authController.error.toString(),
                                  textAlign: TextAlign.center,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colors.semanticError,
                                  ),
                                ),
                              ).animate().shake(),
                            Column(
                                  children: [
                                    SocialSignInButton(
                                      isLoading:
                                          authController.isLoading &&
                                          activeAuthMethod == AuthMethod.apple,
                                      onPressed: () => ref
                                          .read(authControllerProvider.notifier)
                                          .signInWithApple(),
                                      label: l10n.authContinueWithApple,
                                      icon: LucideIcons.apple,
                                    ),
                                    Gap(spacing.s4),
                                    SocialSignInButton(
                                      isLoading:
                                          authController.isLoading &&
                                          activeAuthMethod == AuthMethod.google,
                                      onPressed: () => ref
                                          .read(authControllerProvider.notifier)
                                          .signInWithGoogle(),
                                      label: l10n.authContinueWithGoogle,
                                      icon: LucideIcons.logIn,
                                      isSecondary: true,
                                    ),
                                  ],
                                )
                                .animate()
                                .fadeIn(delay: 400.ms)
                                .slideY(begin: 0.1, end: 0),
                            Gap(spacing.s4),
                            Text(
                              l10n.authTermsNotice,
                              textAlign: TextAlign.center,
                              style: textTheme.labelSmall?.copyWith(
                                color: colors.textTertiary,
                                height: 1.4,
                              ),
                            ),
                            Gap(spacing.s10),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: LoginQuickPreferences(
                      colors: colors,
                      spacing: spacing,
                      textTheme: textTheme,
                      localeFlag: currentLocaleOption.flagEmoji,
                      localeCode: currentLocale.languageCode.toUpperCase(),
                      isDarkTheme: isDarkTheme,
                      onLocalePressed: () => showLocaleSelectionSheet(
                        context: context,
                        ref: ref,
                        currentLocale: currentLocale,
                      ),
                      onThemeChanged: (value) => ref
                          .read(themeModeControllerProvider.notifier)
                          .update(value ? ThemeMode.dark : ThemeMode.light),
                    ),
                  ).animate().fadeIn(delay: 150.ms).slideY(begin: -0.2, end: 0),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
