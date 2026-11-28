import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../compound/app_bottom_sheet.dart';
import '../compound/app_list_tile.dart';
import '../primitive/app_text_field.dart';

/// Bottom sheet tabanlı tekli seçim alanını sunar.
///
/// Ayarlar, filtre panelleri ve form akışlarında native dropdown yerine
/// kullanılır. Aranabilir varyant ile uzun seçenek listelerini de destekler.
class AppSelectOption<T> {
  const AppSelectOption({
    required this.label,
    required this.value,
    this.leadingIcon,
  });

  final String label;
  final T value;
  final Widget? leadingIcon;
}

class AppSelect<T> extends StatelessWidget {
  const AppSelect({
    required this.options,
    required this.value,
    required this.onChanged,
    super.key,
    this.labelText,
    this.hintText,
    this.enabled = true,
    this.searchable = false,
    this.sheetTitle,
    this.searchHintText = 'Search...',
    this.emptyText = 'No matching options found.',
  });

  final List<AppSelectOption<T>> options;
  final T? value;
  final ValueChanged<T> onChanged;
  final String? labelText;
  final String? hintText;
  final bool enabled;
  final bool searchable;
  final String? sheetTitle;
  final String searchHintText;
  final String emptyText;

  AppSelectOption<T>? get _selectedOption {
    for (final option in options) {
      if (option.value == value) return option;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final selectedOption = _selectedOption;

    return AppTextField(
      label: labelText ?? '',
      value: selectedOption?.label ?? '',
      hintText: hintText,
      enabled: enabled,
      readOnly: true,
      onTap: enabled ? () => _openSheet(context) : null,
      trailing: const Icon(LucideIcons.chevronDown),
    );
  }

  Future<void> _openSheet(BuildContext context) async {
    final selected = await AppBottomSheet.showCustom<T>(
      context,
      title: sheetTitle ?? labelText ?? hintText ?? 'Select an Option',
      maxHeightFactor: 0.72,
      builder: (_) => _AppSelectSheet<T>(
        options: options,
        selectedValue: value,
        searchable: searchable,
        searchHintText: searchHintText,
        emptyText: emptyText,
      ),
    );

    if (selected != null) {
      onChanged(selected);
    }
  }
}

class _AppSelectSheet<T> extends StatefulWidget {
  const _AppSelectSheet({
    required this.options,
    required this.selectedValue,
    required this.searchable,
    required this.searchHintText,
    required this.emptyText,
  });

  final List<AppSelectOption<T>> options;
  final T? selectedValue;
  final bool searchable;
  final String searchHintText;
  final String emptyText;

  @override
  State<_AppSelectSheet<T>> createState() => _AppSelectSheetState<T>();
}

class _AppSelectSheetState<T> extends State<_AppSelectSheet<T>> {
  String _query = '';

  List<AppSelectOption<T>> get _filteredOptions {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return widget.options;

    return widget.options
        .where((option) => option.label.toLowerCase().contains(query))
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final options = _filteredOptions;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.searchable) ...[
          AppTextField.search(
            hintText: widget.searchHintText,
            onChanged: (value) => setState(() => _query = value),
          ),
          SizedBox(height: spacing.s4),
        ],
        if (options.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(vertical: spacing.s6),
            child: Text(
              widget.emptyText,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: options.length,
            separatorBuilder: (context, index) =>
                Divider(height: 1, color: colors.borderDefault),
            itemBuilder: (context, index) {
              final option = options[index];
              final isSelected = option.value == widget.selectedValue;

              return AppListTile(
                onTap: () => Navigator.of(context).pop(option.value),
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.s1,
                  vertical: spacing.s2,
                ),
                leading: option.leadingIcon,
                title: Text(option.label),
                trailing: isSelected
                    ? Icon(LucideIcons.check, color: colors.semanticSuccess)
                    : null,
              );
            },
          ),
      ],
    );
  }
}
