import 'package:flutter/material.dart';

import '../../../../core/theme/design_tokens.dart';

class HomePlaceholderAvatar extends StatelessWidget {
  const HomePlaceholderAvatar({
    required this.label,
    super.key,
    this.size = 40,
    this.showOnlineIndicator = false,
  });

  final String label;
  final double size;
  final bool showOnlineIndicator;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final accent = _resolveAccent(tokens, label);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accent.withValues(alpha: 0.14),
            border: Border.all(color: tokens.borderStrong),
          ),
          alignment: Alignment.center,
          child: Text(
            _initials(label),
            style: theme.textTheme.labelMedium?.copyWith(
              color: accent,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        if (showOnlineIndicator)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: size * 0.24,
              height: size * 0.24,
              decoration: BoxDecoration(
                color: tokens.semanticSuccess,
                shape: BoxShape.circle,
                border: Border.all(color: tokens.bgPrimary, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}

Color _resolveAccent(AppColors tokens, String seed) {
  final palette = <Color>[
    tokens.accentPrimary,
    tokens.accentSecondary,
    tokens.accentTertiary,
    tokens.semanticInfo,
  ];

  return palette[seed.hashCode.abs() % palette.length];
}

String _initials(String label) {
  final parts = label
      .trim()
      .split(RegExp(r'\s+'))
      .where((part) => part.isNotEmpty)
      .toList(growable: false);

  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'
      .toUpperCase();
}
