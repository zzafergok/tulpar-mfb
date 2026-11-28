import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'app_text_field.dart';
import 'app_text_field_number_formatters.dart';

/// Sayısal girişler için formatlayıcı ve klavye destekli alan bileşeni.
class AppNumberField extends StatelessWidget {
  AppNumberField({
    super.key,
    this.label = '',
    this.isRequired = false,
    this.helperText,
    this.controller,
    this.value,
    this.hintText = '0',
    this.textInputAction = TextInputAction.next,
    this.onChanged,
    this.onSubmitted,
    this.errorText,
    this.leading = const Icon(LucideIcons.hash, size: 18),
    this.trailing,
    this.height = 56,
    this.enableClearAction = false,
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
    this.prefixText,
    this.suffixText,
    this.maxLength,
    this.autofocus = false,
    bool allowDecimal = false,
    bool allowNegative = false,
    List<TextInputFormatter>? formatters,
  }) : keyboardType = TextInputType.numberWithOptions(
         decimal: allowDecimal,
         signed: allowNegative,
       ),
       inputFormatters = resolveNumberInputFormatters(
         allowDecimal: allowDecimal,
         allowNegative: allowNegative,
         customFormatters: formatters,
       );

  final String label;
  final bool isRequired;
  final String? helperText;
  final TextEditingController? controller;
  final String? value;
  final String hintText;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String? errorText;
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
  final String? prefixText;
  final String? suffixText;
  final int? maxLength;
  final bool autofocus;
  final TextInputType keyboardType;
  final List<TextInputFormatter> inputFormatters;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: label,
      isRequired: isRequired,
      helperText: helperText,
      controller: controller,
      value: value,
      hintText: hintText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      errorText: errorText,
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
      prefixText: prefixText,
      suffixText: suffixText,
      maxLength: maxLength,
      inputFormatters: inputFormatters,
      autocorrect: false,
      enableSuggestions: false,
      autofocus: autofocus,
    );
  }
}
