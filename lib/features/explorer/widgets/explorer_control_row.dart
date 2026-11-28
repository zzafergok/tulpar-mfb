import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/index.dart';

/// Interactive bölümündeki kontrol satırlarını etiket + alan biçiminde çizer.
///
/// Switch, text field, radio group ve benzeri kontrollerin aynı hizalama ve
/// separator düzeniyle görünmesini sağlar.
class ExplorerControlRow extends StatelessWidget {
  const ExplorerControlRow({
    required this.label,
    required this.control,
    super.key,
    this.showDivider = true,
  });

  final String label;
  final Widget control;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Column(
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: spacing.s5),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ),
                SizedBox(width: spacing.s4),
                Flexible(child: control),
              ],
            ),
          ),
        ),
        if (showDivider) const AppDivider(),
      ],
    );
  }
}
