import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';

class AppTextFieldInput extends StatelessWidget {
  const AppTextFieldInput({
    required this.controller,
    required this.focusNode,
    required this.obscureText,
    required this.keyboardType,
    required this.textInputAction,
    required this.enabled,
    required this.readOnly,
    required this.onTap,
    required this.onChanged,
    required this.onSubmitted,
    required this.textAlign,
    required this.maxLines,
    required this.minLines,
    required this.textStyle,
    required this.hintStyle,
    required this.hintText,
    required this.colors,
    this.inputFormatters,
    this.autofillHints,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.maxLength,
    this.prefixText,
    this.suffixText,
    this.autofocus = false,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool enabled;
  final bool readOnly;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextAlign textAlign;
  final int maxLines;
  final int minLines;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final String? hintText;
  final AppColors colors;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final bool autocorrect;
  final bool enableSuggestions;
  final int? maxLength;
  final String? prefixText;
  final String? suffixText;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextField(
      controller: controller,
      focusNode: focusNode,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      enabled: enabled,
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      textAlign: textAlign,
      maxLines: maxLines,
      minLines: minLines,
      inputFormatters: inputFormatters,
      autofillHints: autofillHints,
      autocorrect: autocorrect,
      enableSuggestions: enableSuggestions,
      maxLength: maxLength,
      autofocus: autofocus,
      style: (textStyle ?? theme.textTheme.bodyMedium)?.copyWith(
        color: enabled ? colors.textPrimary : colors.textTertiary,
      ),
      cursorColor: colors.accentPrimary,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: (hintStyle ?? textStyle ?? theme.textTheme.bodyMedium)
            ?.copyWith(color: colors.textSecondary.withValues(alpha: 0.82)),
        filled: false,
        fillColor: Colors.transparent,
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        isDense: true,
        counterText: '',
        prefixText: prefixText,
        prefixStyle: (textStyle ?? theme.textTheme.bodyMedium)?.copyWith(
          color: colors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
        suffixText: suffixText,
        suffixStyle: (textStyle ?? theme.textTheme.bodyMedium)?.copyWith(
          color: colors.textSecondary,
        ),
        contentPadding: EdgeInsets.symmetric(vertical: maxLines > 1 ? 14 : 16),
      ),
    );
  }
}
