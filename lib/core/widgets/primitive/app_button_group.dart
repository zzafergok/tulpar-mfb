import 'package:flutter/material.dart';

import '../../theme/app_spacing.dart';
import 'app_button_group_item.dart';
import 'app_button_group_item_widget.dart';
import 'app_joined_button_group.dart';

export 'app_button_group_item.dart';
export 'app_button_group_item_widget.dart';
export 'app_joined_button_group.dart';

/// Tek seçim, çoklu seçim, yapışık veya ayrık düzen gibi tüm kombinasyonları
/// destekleyen evrensel buton grubu widget'ıdır.
///
/// Segmented control, toggle button group ve chip-style seçim yüzeylerini
/// tek bir API altında toplar. State içeride tutulmaz; seçim tamamen dışarıdan
/// kontrollü biçimde yönetilir.
enum AppButtonGroupSelectionMode { single, multiple }

enum AppButtonGroupLayout { joined, separated }

/// Bir elemana dokunulduğunda yeni seçim setini hesaplar.
///
/// Render mantığından bağımsız tutulur ki widget testine ihtiyaç duymadan
/// doğrudan birim testi yazılabilsin.
Set<T> computeAppButtonGroupSelection<T>({
  required Set<T> selectedValues,
  required T tappedValue,
  required AppButtonGroupSelectionMode selectionMode,
}) {
  if (selectionMode == AppButtonGroupSelectionMode.single) {
    if (selectedValues.contains(tappedValue)) {
      return selectedValues;
    }
    return {tappedValue};
  }

  final newSelection = Set<T>.from(selectedValues);
  if (newSelection.contains(tappedValue)) {
    newSelection.remove(tappedValue);
  } else {
    newSelection.add(tappedValue);
  }
  return newSelection;
}

class AppButtonGroup<T> extends StatelessWidget {
  const AppButtonGroup({
    required this.items,
    required this.selectedValues,
    required this.onSelectionChanged,
    super.key,
    this.selectionMode = AppButtonGroupSelectionMode.single,
    this.layout = AppButtonGroupLayout.joined,
    this.enabled = true,
    this.height,
    this.borderRadius,
  }) : assert(items.length >= 2, 'AppButtonGroup requires at least 2 items.');

  final List<AppButtonGroupItem<T>> items;
  final Set<T> selectedValues;
  final ValueChanged<Set<T>> onSelectionChanged;
  final AppButtonGroupSelectionMode selectionMode;
  final AppButtonGroupLayout layout;
  final bool enabled;
  final double? height;
  final double? borderRadius;

  Set<T> _computeNewSelection(T tappedValue) {
    return computeAppButtonGroupSelection<T>(
      selectedValues: selectedValues,
      tappedValue: tappedValue,
      selectionMode: selectionMode,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.spacing;
    final resolvedRadius =
        borderRadius ??
        (layout == AppButtonGroupLayout.joined ? 10.0 : spacing.radiusFull);
    final resolvedHeight =
        height ?? (layout == AppButtonGroupLayout.joined ? 40.0 : 34.0);

    if (layout == AppButtonGroupLayout.joined) {
      return AppJoinedButtonGroup<T>(
        items: items,
        selectedValues: selectedValues,
        enabled: enabled,
        height: resolvedHeight,
        radius: resolvedRadius,
        onItemTap: (value) => onSelectionChanged(_computeNewSelection(value)),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final item in items)
          ButtonGroupItemWidget<T>(
            item: item,
            isSelected: selectedValues.contains(item.value),
            groupEnabled: enabled,
            layout: layout,
            height: resolvedHeight,
            borderRadius: resolvedRadius,
            onTap: () => onSelectionChanged(_computeNewSelection(item.value)),
          ),
      ],
    );
  }
}
