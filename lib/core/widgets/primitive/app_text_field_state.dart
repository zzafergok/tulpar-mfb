import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import 'app_text_field.dart';
import 'app_text_field_trailing.dart';

/// AppTextField için durum ve focus yönetimini sağlayan State sınıfı.
class AppTextFieldState extends State<AppTextField> {
  late final TextEditingController _fallbackController;
  late final FocusNode _focusNode;
  bool _isFocused = false;
  late bool _obscured;

  TextEditingController get controller =>
      widget.controller ?? _fallbackController;

  @override
  void initState() {
    super.initState();
    assert(
      widget.controller == null || widget.value == null,
      'AppTextField: provide either controller or value, not both.',
    );

    _obscured = widget.obscureText;
    _fallbackController = TextEditingController(text: widget.value ?? '');
    _focusNode = widget.focusNode ?? FocusNode()
      ..addListener(_handleFocusChange);
    if (widget.focusNode != null) {
      widget.focusNode!.addListener(_handleFocusChange);
    }
  }

  @override
  void didUpdateWidget(covariant AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      final newValue = widget.value ?? '';
      if (newValue != controller.text) {
        controller.value = TextEditingValue(
          text: newValue,
          selection: TextSelection.collapsed(offset: newValue.length),
        );
      }
    }
  }

  void _handleFocusChange() {
    if (!mounted) return;
    setState(() => _isFocused = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _fallbackController.dispose();
    _focusNode.removeListener(_handleFocusChange);
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    final effectiveTrailing = resolveEffectiveTrailing(
      customTrailing: widget.trailing,
      isPassword: widget.isPassword,
      isObscured: _obscured,
      onTogglePassword: () => setState(() => _obscured = !_obscured),
      enableClearAction: widget.enableClearAction,
      controller: controller,
      colors: colors,
      spacing: spacing,
      onClear: () {
        controller.clear();
        widget.onChanged?.call('');
        if (mounted) setState(() {});
      },
    );

    return AppTextFieldContainer(
      label: widget.label,
      isRequired: widget.isRequired,
      helperText: widget.helperText,
      colors: colors,
      spacing: spacing,
      enabled: widget.enabled,
      isSearch: widget.isSearch,
      isFocused: _isFocused,
      errorText: widget.errorText,
      borderRadius: widget.borderRadius ?? spacing.radiusLg,
      height: widget.height,
      maxLines: widget.maxLines,
      leading: widget.leading,
      trailing: effectiveTrailing,
      backgroundColor: widget.backgroundColor,
      borderColor: widget.borderColor,
      child: AppTextFieldInput(
        controller: controller,
        focusNode: _focusNode,
        obscureText: _obscured,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        enabled: widget.enabled,
        readOnly: widget.readOnly,
        onTap: widget.onTap,
        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
        textAlign: widget.textAlign,
        maxLines: widget.maxLines,
        minLines: widget.minLines,
        textStyle: widget.textStyle,
        hintStyle: widget.hintStyle,
        hintText: widget.hintText,
        colors: colors,
        inputFormatters: widget.inputFormatters,
        autofillHints: widget.autofillHints,
        autocorrect: widget.autocorrect,
        enableSuggestions: widget.enableSuggestions,
        maxLength: widget.maxLength,
        prefixText: widget.prefixText,
        suffixText: widget.suffixText,
        autofocus: widget.autofocus,
      ),
    );
  }
}
