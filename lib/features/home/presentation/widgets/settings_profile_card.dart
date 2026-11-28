import 'package:flutter/material.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../../../../core/auth/auth_user.dart';
import '../../../../core/theme/design_tokens.dart';
import 'home_placeholders.dart';

class SettingsProfileCard extends StatelessWidget {
  const SettingsProfileCard({required this.user, super.key});

  final AuthUser? user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final label = user?.displayLabel ?? l10n.homeRoleLabel;
    final subtitle = user?.email ?? user?.id ?? l10n.authGuestUser;

    return Container(
      padding: EdgeInsets.all(spacing.s5),
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        borderRadius: BorderRadius.circular(spacing.radius2xl),
        border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          HomePlaceholderAvatar(label: label, size: 64),
          SizedBox(width: spacing.s4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  subtitle,
                  style: theme.textTheme.numeric.copyWith(
                    color: tokens.textTertiary,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
