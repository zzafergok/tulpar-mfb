import 'package:flutter/material.dart';
import '../../theme/design_tokens.dart';

enum AppMetaPillTone { info, warning, accent }

/// A small, themed pill component for displaying metadata like dates,
/// priorities, or labels.
///
/// Built as a reusable core component for compact contextual metadata.
class AppMetaPill extends StatelessWidget {
  const AppMetaPill({
    required this.icon,
    required this.label,
    super.key,
    this.tone = AppMetaPillTone.info,
  });

  final IconData icon;
  final String label;
  final AppMetaPillTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;

    final colorSet = switch (tone) {
      AppMetaPillTone.info => (
        icon: tokens.semanticInfo,
        bg: tokens.selectionChipUnselectedBackground,
      ),
      AppMetaPillTone.warning => (
        icon: tokens.semanticWarning,
        bg: tokens.selectionChipUnselectedBackground,
      ),
      AppMetaPillTone.accent => (
        icon: tokens.accentPrimaryDim,
        bg: tokens.selectionChipUnselectedBackground,
      ),
    };

    return Container(
      height: 32,
      padding: EdgeInsets.symmetric(horizontal: theme.spacing.s3),
      decoration: BoxDecoration(
        color: colorSet.bg,
        borderRadius: BorderRadius.circular(theme.spacing.radiusFull),
        border: Border.all(color: tokens.borderDefault),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colorSet.icon),
          SizedBox(width: theme.spacing.s1 + 2),
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: tokens.selectionChipUnselectedText,
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
