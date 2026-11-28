import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../../../../core/app_state/app_startup_controller.dart';
import '../../../../core/theme/design_tokens.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() {
    _timer = Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        ref.read(appStartupControllerProvider.notifier).completeInitialCheck();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: colors.bgPrimary,
      body: Stack(
        children: [
          Positioned(
            top: -100,
            right: -100,
            child: _GlowOrbit(
              color: colors.accentPrimary.withValues(alpha: 0.15),
            ),
          ),
          Positioned(
            bottom: -50,
            left: -50,
            child: _GlowOrbit(
              color: colors.accentSecondary.withValues(alpha: 0.1),
            ),
          ),
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  colors.bgPrimary.withValues(alpha: 0.8),
                  colors.bgSecondary.withValues(alpha: 0.9),
                ],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                      borderRadius: BorderRadius.circular(spacing.radius2xl),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: colors.bgOverlay.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(
                              spacing.radius2xl,
                            ),
                            border: Border.all(
                              color: colors.borderDefault.withValues(
                                alpha: 0.3,
                              ),
                              width: 1.5,
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              LucideIcons.layers,
                              size: 52,
                              color: colors.accentPrimary,
                            ),
                          ),
                        ),
                      ),
                    )
                    .animate()
                    .scale(
                      begin: const Offset(0.9, 0.9),
                      end: const Offset(1, 1),
                      duration: 800.ms,
                      curve: Curves.easeOutBack,
                    )
                    .fadeIn(duration: 600.ms),
                Gap(spacing.s8),
                SizedBox(
                  width: double.infinity,
                  child:
                      Text(
                            l10n.appTitle.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: theme.textTheme.displayLarge?.copyWith(
                              letterSpacing: 8,
                              fontWeight: FontWeight.w900,
                            ),
                          )
                          .animate()
                          .fadeIn(delay: 400.ms, duration: 600.ms)
                          .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),
                ),
                Gap(spacing.s3),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    'Precision in every pixel.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colors.textSecondary,
                      letterSpacing: 2,
                    ),
                  ),
                ).animate().fadeIn(delay: 800.ms, duration: 600.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowOrbit extends StatelessWidget {
  const _GlowOrbit({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 400,
      height: 400,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
      ),
    );
  }
}
