import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Tekil checkbox atomunu stateless ve tekrar kullanılabilir biçimde sunar.
///
/// Filtre panelleri, görev seçimleri ve çoklu tercih formlarında kullanılır.
/// Tristate desteği ile kısmi seçili durumları da gösterebilir.
class AppCheckbox extends StatelessWidget {
  const AppCheckbox({
    required this.value,
    required this.onChanged,
    required this.label,
    super.key,
    this.tristate = false,
    this.enabled = true,
  });

  final bool? value;
  final ValueChanged<bool?> onChanged;
  final Widget label;
  final bool tristate;
  final bool enabled;

  bool get _isChecked => value ?? false;
  bool get _isIndeterminate => tristate && value == null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: InkWell(
        onTap: enabled ? _handleTap : null,
        borderRadius: BorderRadius.circular(spacing.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                curve: Curves.easeOut,
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: (_isChecked || _isIndeterminate)
                      ? colors.accentPrimary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                    color: (_isChecked || _isIndeterminate)
                        ? colors.accentPrimary
                        : colors.borderStrong,
                  ),
                ),
                child: Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 150),
                    child: _isChecked
                        ? Icon(
                            LucideIcons.check,
                            key: const ValueKey('checked'),
                            size: 12,
                            color: colors.textOnAccent,
                          )
                        : _isIndeterminate
                        ? Icon(
                            LucideIcons.minus,
                            key: const ValueKey('indeterminate'),
                            size: 12,
                            color: colors.textOnAccent,
                          )
                        : const SizedBox.shrink(key: ValueKey('empty')),
                  ),
                ),
              ),
              SizedBox(width: spacing.s3),
              Flexible(
                child: DefaultTextStyle.merge(
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                  child: label,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleTap() {
    if (tristate) {
      if (value == false) {
        onChanged(true);
        return;
      }
      if (value ?? false) {
        onChanged(null);
        return;
      }
      onChanged(false);
      return;
    }

    onChanged(!(value ?? false));
  }
}
