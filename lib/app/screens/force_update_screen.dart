import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:gap/gap.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../../core/theme/design_tokens.dart';
import '../../core/widgets/index.dart';

class ForceUpdateScreen extends StatelessWidget {
  const ForceUpdateScreen({required this.storeUrl, super.key});

  final String storeUrl;

  Future<void> _launchStoreUrl() async {
    final uri = Uri.tryParse(storeUrl.trim());
    if (uri == null) return;

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final hasStoreUrl = storeUrl.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(spacing.s6),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      color: tokens.accentPrimary,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: tokens.accentPrimary.withValues(alpha: 0.25),
                          blurRadius: 32,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: const Icon(
                      LucideIcons.refreshCcw,
                      color: Colors.white,
                      size: 42,
                    ),
                  ),
                  const Gap(32),
                  Text(
                    l10n.updateRequiredTitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1,
                    ),
                  ),
                  const Gap(16),
                  Text(
                    l10n.updateRequiredMessage,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: tokens.textSecondary,
                      height: 1.6,
                    ),
                  ),
                  const Gap(36),
                  AppButton.primary(
                    isFullWidth: true,
                    onPressed: hasStoreUrl ? _launchStoreUrl : null,
                    child: Text(l10n.updateButton),
                  ),
                  const Gap(12),
                  Text(
                    hasStoreUrl
                        ? storeUrl
                        : 'Version configuration is missing a store URL.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: tokens.textTertiary,
                    ),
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
