import 'package:flutter/material.dart';

import '../../theme/app_spacing.dart';
import 'app_checkbox.dart';

/// Birden fazla checkbox seçeneğini ve toplu seçim davranışını yöneten gruptur.
///
/// Filtre ekranları, izin seçimleri ve çoklu tag tercihlerinde kullanılır.
/// İstenirse üstte tristate davranışlı "Tümünü Seç" kontrolü gösterebilir.
class AppCheckboxOption {
  const AppCheckboxOption({
    required this.label,
    required this.value,
    this.enabled = true,
  });

  final String label;
  final dynamic value;
  final bool enabled;
}

class AppCheckboxGroup extends StatelessWidget {
  const AppCheckboxGroup({
    required this.options,
    required this.selectedValues,
    required this.onChanged,
    super.key,
    this.showSelectAll = false,
    this.direction = Axis.vertical,
    this.spacing = AppSpacing.sm,
    this.selectAllLabel = 'Select All',
  });

  final List<AppCheckboxOption> options;
  final List<dynamic> selectedValues;
  final ValueChanged<List<dynamic>> onChanged;
  final bool showSelectAll;
  final Axis direction;
  final double spacing;
  final String selectAllLabel;

  bool get _allSelected =>
      options.isNotEmpty &&
      options.every((option) => selectedValues.contains(option.value));
  bool get _noneSelected =>
      options.every((option) => !selectedValues.contains(option.value));

  @override
  Widget build(BuildContext context) {
    final optionWidgets = options
        .map(
          (option) => AppCheckbox(
            value: selectedValues.contains(option.value),
            enabled: option.enabled,
            onChanged: (_) => _toggleValue(option.value),
            label: Text(option.label),
          ),
        )
        .toList(growable: false);

    final children = <Widget>[
      if (showSelectAll)
        AppCheckbox(
          tristate: true,
          value: _allSelected
              ? true
              : _noneSelected
              ? false
              : null,
          onChanged: (_) => _toggleAll(),
          label: Text(selectAllLabel),
        ),
      if (showSelectAll) SizedBox(height: spacing),
      ..._layoutChildren(optionWidgets),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }

  List<Widget> _layoutChildren(List<Widget> children) {
    if (direction == Axis.horizontal) {
      return [Wrap(spacing: spacing, runSpacing: spacing, children: children)];
    }

    return [
      for (var i = 0; i < children.length; i++) ...[
        children[i],
        if (i != children.length - 1) SizedBox(height: spacing),
      ],
    ];
  }

  void _toggleValue(dynamic value) {
    final next = List<dynamic>.from(selectedValues);
    if (next.contains(value)) {
      next.remove(value);
    } else {
      next.add(value);
    }
    onChanged(next);
  }

  void _toggleAll() {
    if (_allSelected) {
      onChanged(const []);
      return;
    }

    onChanged(options.map((option) => option.value).toList(growable: false));
  }
}
