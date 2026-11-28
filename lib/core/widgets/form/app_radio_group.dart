import 'package:flutter/material.dart';

import '../../theme/app_spacing.dart';
import 'app_radio.dart';

/// Birden fazla radio seçeneğini tek seçim mantığıyla yöneten grup bileşenidir.
///
/// Filtreleme, ayar tercihleri ve onboarding seçeneklerinde kullanılır.
/// Yatay kullanımda `Wrap` ile taşmayı güvenli biçimde yönetir.
class AppRadioOption {
  const AppRadioOption({
    required this.label,
    required this.value,
    this.enabled = true,
  });

  final String label;
  final dynamic value;
  final bool enabled;
}

class AppRadioGroup extends StatelessWidget {
  const AppRadioGroup({
    required this.options,
    required this.groupValue,
    required this.onChanged,
    super.key,
    this.direction = Axis.vertical,
    this.spacing = AppSpacing.sm,
  });

  final List<AppRadioOption> options;
  final dynamic groupValue;
  final ValueChanged<dynamic> onChanged;
  final Axis direction;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final children = options
        .map(
          (option) => AppRadio(
            selected: option.value == groupValue,
            enabled: option.enabled,
            onTap: () => onChanged(option.value),
            label: Text(option.label),
          ),
        )
        .toList(growable: false);

    if (direction == Axis.horizontal) {
      return Wrap(spacing: spacing, runSpacing: spacing, children: children);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          children[i],
          if (i != children.length - 1) SizedBox(height: spacing),
        ],
      ],
    );
  }
}
