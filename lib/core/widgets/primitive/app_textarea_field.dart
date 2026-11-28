import 'package:flutter/material.dart';

import 'app_text_field.dart';

/// Çok satırlı metin ve açıklama alanları için textarea bileşeni.
class AppTextareaField extends StatelessWidget {
  const AppTextareaField({
    super.key,
    this.label = '',
    this.isRequired = false,
    this.helperText,
    this.controller,
    this.value,
    this.hintText,
    this.onChanged,
    this.onSubmitted,
    this.errorText,
    this.leading,
    this.trailing,
    this.maxLines = 5,
    this.minLines = 3,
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
    this.maxLength,
    this.autofocus = false,
  }) : assert(
         maxLines >= minLines,
         'AppTextareaField: maxLines ($maxLines) must be >= minLines ($minLines).',
       );

  final String label;
  final bool isRequired;
  final String? helperText;
  final TextEditingController? controller;
  final String? value;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String? errorText;
  final Widget? leading;
  final Widget? trailing;
  final int maxLines;
  final int minLines;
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
  final int? maxLength;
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
      keyboardType: TextInputType.multiline,
      textInputAction: TextInputAction.newline,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      errorText: errorText,
      leading: leading,
      trailing: trailing,
      height: 0,
      maxLines: maxLines,
      minLines: minLines,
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
      maxLength: maxLength,
      autofocus: autofocus,
    );
  }
}
