import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../../network/connectivity_status.dart';
import '../../theme/design_tokens.dart';

class AppOfflineBanner extends ConsumerWidget {
  const AppOfflineBanner({super.key, this.message, this.showIcon = true});

  final String? message;
  final bool showIcon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(networkConnectivityProvider);
    final isOffline = status.isOffline;
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context);

    return AnimatedCrossFade(
      firstChild: const SizedBox(width: double.infinity, height: 0),
      secondChild: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: spacing.s4,
          vertical: spacing.s2,
        ),
        color: tokens.semanticWarning.withValues(alpha: 0.92),
        child: SafeArea(
          bottom: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (showIcon) ...[
                const Icon(LucideIcons.wifiOff, size: 16, color: Colors.white),
                SizedBox(width: spacing.s2),
              ],
              Flexible(
                child: Text(
                  message ?? l10n?.offlineBannerMessage ?? 'Offline Mode',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      crossFadeState: isOffline
          ? CrossFadeState.showSecond
          : CrossFadeState.showFirst,
      duration: const Duration(milliseconds: 250),
    );
  }
}
