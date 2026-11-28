import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../../../../core/app_state/app_startup_controller.dart';
import '../../../../core/theme/design_tokens.dart';
import '../widgets/onboarding_slide_widget.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final textTheme = theme.textTheme;
    final spacing = theme.spacing;
    final layout = theme.layout;
    final l10n = AppLocalizations.of(context)!;

    final onboardingData = <OnboardingSlideData>[
      (
        title: l10n.onboardingSlideOneTitle,
        subtitle: l10n.onboardingSlideOneDescription,
        icon: LucideIcons.layers,
      ),
      (
        title: l10n.onboardingSlideTwoTitle,
        subtitle: l10n.onboardingSlideTwoDescription,
        icon: LucideIcons.sparkles,
      ),
      (
        title: l10n.onboardingSlideThreeTitle,
        subtitle: l10n.onboardingSlideThreeDescription,
        icon: LucideIcons.shieldCheck,
      ),
    ];

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      body: Stack(
        children: [
          Positioned(
            top: -100,
            left: -100,
            child: OnboardingGlowBlur(
              color: colors.accentPrimary.withValues(alpha: 0.15),
            ),
          ),
          Positioned(
            bottom: -100,
            right: -100,
            child: OnboardingGlowBlur(
              color: colors.accentPrimarySubtle.withValues(alpha: 0.2),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: layout.margin,
                    vertical: spacing.s2,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.appTitle.toUpperCase(),
                        style: textTheme.labelLarge?.copyWith(
                          color: colors.textTertiary,
                          letterSpacing: 2,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextButton(
                        onPressed: _complete,
                        child: Text(
                          l10n.onboardingSkip,
                          style: textTheme.labelLarge?.copyWith(
                            color: colors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() => _currentPage = index);
                    },
                    itemCount: onboardingData.length,
                    itemBuilder: (context, index) {
                      return OnboardingSlideCard(data: onboardingData[index]);
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(layout.margin),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OnboardingPageIndicators(
                        length: onboardingData.length,
                        currentPage: _currentPage,
                      ),
                      OnboardingNextButton(
                        isLastPage: _currentPage == onboardingData.length - 1,
                        onPressed: () {
                          if (_currentPage == onboardingData.length - 1) {
                            _complete();
                          } else {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeOutCubic,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _complete() async {
    await ref.read(onboardingCompletionControllerProvider.notifier).complete();
  }
}
