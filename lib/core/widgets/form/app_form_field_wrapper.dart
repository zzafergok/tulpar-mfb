import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Tüm form elemanları için standartlaştırılmış etiket, zorunluluk işareti,
/// açıklama ve hata mesajı sarmalayıcısı.
class AppFormFieldWrapper extends StatelessWidget {
  const AppFormFieldWrapper({
    required this.child,
    super.key,
    this.label = '',
    this.isRequired = false,
    this.helperText,
    this.errorText,
  });

  final Widget child;
  final String label;
  final bool isRequired;
  final String? helperText;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label.isNotEmpty) ...[
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (isRequired)
                Text(
                  ' *',
                  style: TextStyle(
                    color: colors.semanticError,
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
          SizedBox(height: spacing.s2),
        ],
        child,
        if (errorText != null && errorText!.isNotEmpty) ...[
          SizedBox(height: spacing.s1),
          Text(
            errorText!,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.semanticError,
              fontWeight: FontWeight.w500,
            ),
          ),
        ] else if (helperText != null && helperText!.isNotEmpty) ...[
          SizedBox(height: spacing.s1),
          Text(
            helperText!,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.textTertiary,
            ),
          ),
        ],
      ],
    );
  }
}
