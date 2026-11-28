import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import 'app_bottom_sheet.dart';

class AppBottomSheetOption<T> extends StatelessWidget {
  const AppBottomSheetOption({
    required this.option,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final SelectionOption<T> option;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final borderRadius = BorderRadius.circular(spacing.radiusLg);
    final selectedLeadingBackground = colors.textOnAccent.withValues(
      alpha: theme.brightness == Brightness.dark ? 0.16 : 0.18,
    );

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 150),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeOut,
      transitionBuilder: (child, animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: Material(
        key: ValueKey<String>('${option.label}-$isSelected'),
        color: Colors.transparent,
        child: InkWell(
          borderRadius: borderRadius,
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            constraints: const BoxConstraints(minHeight: 52),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? colors.accentPrimary : Colors.transparent,
              borderRadius: borderRadius,
            ),
            child: Row(
              children: [
                if (option.icon != null) ...[
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? selectedLeadingBackground
                          : colors.surfaceRaised,
                      borderRadius: BorderRadius.circular(spacing.radiusMd),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      option.icon,
                      color: isSelected
                          ? colors.textOnAccent
                          : colors.textSecondary,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Text(
                    option.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isSelected
                          ? colors.textOnAccent
                          : colors.textPrimary,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ),
                ),
                SizedBox(
                  width: 16,
                  height: 16,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 120),
                    opacity: isSelected ? 1 : 0,
                    child: Icon(
                      Icons.check,
                      size: 16,
                      color: colors.textOnAccent,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
