import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Filtre ve etiket seçimlerini ortak görsel dil ile sunar.
///
/// Explore, list filter ve tag benzeri yüzeylerde kullanılması
/// hedeflenir. Seçili ve seçili olmayan durumlar animasyonlu biçimde değişir.
class AppChip extends StatelessWidget {
  const AppChip({
    required this.label,
    super.key,
    this.isSelected = false,
    this.onTap,
    this.leading,
  });

  final String label;
  final bool isSelected;
  final VoidCallback? onTap;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Semantics(
      button: true,
      selected: isSelected,
      enabled: onTap != null,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: EdgeInsets.symmetric(
            horizontal: spacing.s4,
            vertical: spacing.s2,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? colors.selectionChipSelectedBackground
                : colors.selectionChipUnselectedBackground,
            borderRadius: BorderRadius.circular(spacing.radiusFull),
            border: Border.all(
              color: isSelected
                  ? colors.selectionChipSelectedBorder
                  : colors.selectionChipUnselectedBorder,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leading != null) ...[
                IconTheme(
                  data: IconThemeData(
                    color: isSelected
                        ? colors.selectionChipSelectedText
                        : colors.selectionChipUnselectedText,
                    size: 16,
                  ),
                  child: leading!,
                ),
                SizedBox(width: spacing.s2),
              ],
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: isSelected
                          ? colors.selectionChipSelectedText
                          : colors.selectionChipUnselectedText,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
