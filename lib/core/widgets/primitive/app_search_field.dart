import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'app_text_field.dart';

/// Arama alanları için optimize edilmiş alan bileşeni.
class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    this.label = '',
    this.isRequired = false,
    this.helperText,
    this.controller,
    this.value,
    this.hintText = 'Search...',
    this.onChanged,
    this.onSubmitted,
    this.leading = const Icon(LucideIcons.search, size: 18),
    this.trailing,
    this.height = 48,
    this.enableClearAction = true,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
    this.focusNode,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.textAlign = TextAlign.start,
    this.textStyle,
    this.hintStyle,
    this.autofocus = false,
  });

  final String label;
  final bool isRequired;
  final String? helperText;
  final TextEditingController? controller;
  final String? value;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? leading;
  final Widget? trailing;
  final double height;
  final bool enableClearAction;
  final bool enabled;
  final bool readOnly;
  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final TextAlign textAlign;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: label,
      isRequired: isRequired,
      helperText: helperText,
      controller: controller,
      value: value,
      hintText: hintText,
      isSearch: true,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.search,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      leading: leading,
      trailing: trailing,
      height: height,
      enableClearAction: enableClearAction,
      enabled: enabled,
      readOnly: readOnly,
      onTap: onTap,
      focusNode: focusNode,
      backgroundColor: backgroundColor,
      borderColor: borderColor,
      borderRadius: borderRadius,
      textAlign: textAlign,
      textStyle: textStyle,
      hintStyle: hintStyle,
      autofocus: autofocus,
    );
  }
}
