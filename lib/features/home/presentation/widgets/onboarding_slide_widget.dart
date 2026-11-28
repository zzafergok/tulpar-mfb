import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/design_tokens.dart';

typedef OnboardingSlideData = ({String title, String subtitle, IconData icon});

class OnboardingSlideCard extends StatelessWidget {
  const OnboardingSlideCard({required this.data, super.key});

  final OnboardingSlideData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final textTheme = theme.textTheme;
    final spacing = theme.spacing;
    final layout = theme.layout;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: layout.margin),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(spacing.radius2xl),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      color: colors.bgOverlay.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(spacing.radius2xl),
                      border: Border.all(
                        color: colors.borderDefault.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Center(
                      child:
                          Icon(data.icon, size: 72, color: colors.accentPrimary)
                              .animate(
                                onPlay: (controller) => controller.repeat(),
                              )
                              .shimmer(
                                duration: 2000.ms,
                                color: colors.accentPrimarySubtle,
                              ),
                    ),
                  ),
                ),
              ).animate().scale(delay: 200.ms).fadeIn(),
              Gap(spacing.s8),
              Text(
                data.title.toUpperCase(),
                textAlign: TextAlign.center,
                style: textTheme.headlineLarge?.copyWith(
                  letterSpacing: 2,
                  fontWeight: FontWeight.w900,
                ),
              ).animate().slideY(begin: 0.2, end: 0).fadeIn(),
              Gap(spacing.s4),
              Text(
                data.subtitle,
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge?.copyWith(
                  color: colors.textSecondary,
                  height: 1.6,
                ),
              ).animate().fadeIn(delay: 300.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class OnboardingPageIndicators extends StatelessWidget {
  const OnboardingPageIndicators({
    required this.length,
    required this.currentPage,
    super.key,
  });

  final int length;
  final int currentPage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Row(
      children: List.generate(
        length,
        (index) => AnimatedContainer(
          duration: 300.ms,
          margin: const EdgeInsets.only(right: 8),
          width: currentPage == index ? 32 : 12,
          height: 6,
          decoration: BoxDecoration(
            color: currentPage == index
                ? colors.accentPrimary
                : colors.borderDefault.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(spacing.radiusFull),
          ),
        ),
      ),
    );
  }
}

class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({
    required this.isLastPage,
    required this.onPressed,
    super.key,
  });

  final bool isLastPage;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;
    final spacing = Theme.of(context).spacing;

    return GestureDetector(
      onTap: onPressed,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(spacing.radius2xl),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              color: colors.textPrimary,
              borderRadius: BorderRadius.circular(spacing.radius2xl),
              boxShadow: [
                BoxShadow(
                  color: colors.accentPrimary.withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Center(
              child: Icon(
                isLastPage ? LucideIcons.check : LucideIcons.arrowRight,
                color: colors.bgPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class OnboardingGlowBlur extends StatelessWidget {
  const OnboardingGlowBlur({required this.color, super.key});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 450,
      height: 450,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
      ),
    );
  }
}
