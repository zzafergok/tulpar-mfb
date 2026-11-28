import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// Ayarlar satırları ve hızlı tercih togglе'ları için kullanılan özel switch.
///
/// Bu bileşen özellikle bildirimler, gizlilik ve benzeri binary tercihlerin
/// yer aldığı settings ekranlarında kullanılır. Tek görsel varyant sunar;
/// açık/kapalı ve disabled durumlarını semantic token'lar üzerinden çizer.
class AppSwitch extends StatelessWidget {
  const AppSwitch({
    required this.value,
    required this.onChanged,
    super.key,
    this.enabled = true,
    this.activeColor,
    this.semanticsLabel,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final bool enabled;
  final Color? activeColor;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;
    final effectiveActiveColor = activeColor ?? colors.accentPrimary;
    final isEnabled = enabled;

    final trackColor = value ? effectiveActiveColor : colors.surfaceRaised;
    final trackBorderColor = value
        ? effectiveActiveColor.withValues(alpha: 0.22)
        : colors.borderStrong.withValues(alpha: 0.12);

    return Semantics(
      label: semanticsLabel,
      button: true,
      toggled: value,
      enabled: isEnabled,
      onTap: isEnabled ? () => onChanged(!value) : null,
      child: Opacity(
        opacity: isEnabled ? 1 : 0.45,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: isEnabled ? () => onChanged(!value) : null,
          child: SizedBox(
            width: 48,
            height: 48,
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                width: 46,
                height: 28,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: trackColor,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: trackBorderColor),
                ),
                child: AnimatedAlign(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  alignment: value
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: colors.textOnAccent,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: colors.shadow.withValues(alpha: 0.16),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
