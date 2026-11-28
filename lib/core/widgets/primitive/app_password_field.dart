import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'app_text_field.dart';

/// Şifre girişi ve göz ikonu ile gizle/göster desteği sunan alan bileşeni.
class AppPasswordField extends StatelessWidget {
  const AppPasswordField({
    super.key,
    this.label = '',
    this.isRequired = false,
    this.helperText,
    this.controller,
    this.value,
    this.hintText = '••••••••',
    this.textInputAction = TextInputAction.done,
    this.onChanged,
    this.onSubmitted,
    this.errorText,
    this.leading = const Icon(LucideIcons.lock, size: 18),
    this.trailing,
    this.height = 56,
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
  final TextInputAction textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String? errorText;
  final Widget? leading;
  final Widget? trailing;
  final double height;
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
      isPassword: true,
      obscureText: true,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: textInputAction,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      errorText: errorText,
      leading: leading,
      trailing: trailing,
      height: height,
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
      autofillHints: const [AutofillHints.password],
      autocorrect: false,
      enableSuggestions: false,
      autofocus: autofocus,
    );
  }
}
