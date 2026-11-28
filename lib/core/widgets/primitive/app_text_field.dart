import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'app_text_field_state.dart';

export 'app_email_field.dart';
export 'app_number_field.dart';
export 'app_password_field.dart';
export 'app_search_field.dart';
export 'app_text_field_container.dart';
export 'app_text_field_decoration.dart';
export 'app_text_field_input.dart';
export 'app_text_field_state.dart';
export 'app_textarea_field.dart';

/// Form, arama, e-posta, sayı ve şifre girişlerini tek çatı altında toplar.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.label = '',
    this.isRequired = false,
    this.helperText,
    this.controller,
    this.value,
    this.hintText,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.errorText,
    this.leading,
    this.trailing,
    this.height = 56,
    this.isSearch = false,
    this.isPassword = false,
    this.enableClearAction = false,
    this.maxLines = 1,
    this.minLines = 1,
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
    this.inputFormatters,
    this.autofillHints,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.maxLength,
    this.prefixText,
    this.suffixText,
    this.autofocus = false,
  }) : assert(
         maxLines >= minLines,
         'AppTextField: maxLines ($maxLines) must be >= minLines ($minLines).',
       );

  /// Arama alanları için optimize edilmiş yapılandırıcı.
  const AppTextField.search({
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
    this.maxLines = 1,
    this.minLines = 1,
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
  }) : isSearch = true,
       isPassword = false,
       obscureText = false,
       keyboardType = TextInputType.text,
       textInputAction = TextInputAction.search,
       errorText = null,
       autofillHints = null,
       autocorrect = true,
       enableSuggestions = true,
       inputFormatters = null,
       maxLength = null,
       prefixText = null,
       suffixText = null,
       assert(
         maxLines >= minLines,
         'AppTextField: maxLines ($maxLines) must be >= minLines ($minLines).',
       );

  final String label;
  final bool isRequired;
  final String? helperText;
  final TextEditingController? controller;
  final String? value;
  final String? hintText;
  final String? errorText;
  final bool obscureText;
  final bool isSearch;
  final bool isPassword;
  final bool enableClearAction;
  final bool enabled;
  final bool readOnly;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? leading;
  final Widget? trailing;
  final double height;
  final int maxLines;
  final int minLines;
  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final TextAlign textAlign;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final bool autocorrect;
  final bool enableSuggestions;
  final int? maxLength;
  final String? prefixText;
  final String? suffixText;
  final bool autofocus;

  @override
  State<AppTextField> createState() => AppTextFieldState();
}
