import 'package:flutter/material.dart';

import '../../services/bottom_sheet_service.dart';
import '../../theme/app_spacing.dart';
import 'app_bottom_sheet_option.dart';
import 'app_bottom_sheet_shell.dart';

export 'app_bottom_sheet_option.dart';
export 'app_bottom_sheet_shell.dart';
export 'app_modal_sheet.dart';

/// Seçilebilir liste satırlarında kullanılacak ortak option modelidir.
class SelectionOption<T> {
  const SelectionOption({required this.label, required this.value, this.icon});

  final String label;
  final T value;
  final IconData? icon;
}

/// Overlay tabanlı bottom sheet davranışını tek noktada sunar.
///
/// Ayar seçimleri, filtre panelleri ve modallar bu bileşen üzerinden açılır.
/// Navigasyon çubuğunu da scrim içinde bırakacak şekilde tasarlanmıştır.
class AppBottomSheet<T> extends StatelessWidget {
  const AppBottomSheet({
    required this.title,
    required this.options,
    required this.currentSelection,
    required this.onSelected,
    super.key,
  });

  final String title;
  final List<SelectionOption<T>> options;
  final T currentSelection;
  final ValueChanged<T> onSelected;

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required List<SelectionOption<T>> options,
    required T currentSelection,
  }) {
    return _showRoute<T>(
      context,
      title: title,
      options: options,
      currentSelection: currentSelection,
    );
  }

  static Future<T?> showCustom<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    bool useRootNavigator = false,
    Color? barrierTint,
    bool showHeader = true,
    String? title,
    TextStyle? titleStyle,
    EdgeInsetsGeometry? contentPadding,
    double maxHeightFactor = 0.6,
    double initialHeightFraction = 0,
    bool expandWhenKeyboardShown = false,
  }) {
    final theme = Theme.of(context);
    return BottomSheetService.instance.show<T>(
      context: context,
      initialHeightFraction: initialHeightFraction,
      maxHeightFraction: maxHeightFactor,
      expandWhenKeyboardShown: expandWhenKeyboardShown,
      builder: (routeContext) {
        return Theme(
          data: theme,
          child: AppBottomSheetShell(
            title: title,
            titleStyle: titleStyle,
            showHeader: showHeader,
            contentPadding: contentPadding,
            maxHeightFactor: maxHeightFactor,
            expandWhenKeyboardShown: expandWhenKeyboardShown,
            child: builder(routeContext),
          ),
        );
      },
    );
  }

  static Future<T?> _showRoute<T>(
    BuildContext context, {
    required String title,
    required List<SelectionOption<T>> options,
    required T currentSelection,
  }) {
    return showCustom<T>(
      context,
      title: title,
      builder: (sheetContext) {
        return AppBottomSheet<T>(
          title: title,
          options: options,
          currentSelection: currentSelection,
          onSelected: (value) => Navigator.of(sheetContext).pop(value),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 0; index < options.length; index++) ...[
          AppBottomSheetOption<T>(
            option: options[index],
            isSelected: options[index].value == currentSelection,
            onTap: () => onSelected(options[index].value),
          ),
          if (index != options.length - 1) SizedBox(height: spacing.s3),
        ],
      ],
    );
  }
}
