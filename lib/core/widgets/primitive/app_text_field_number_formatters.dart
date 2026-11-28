import 'package:flutter/services.dart';

List<TextInputFormatter> resolveNumberInputFormatters({
  required bool allowDecimal,
  required bool allowNegative,
  List<TextInputFormatter>? customFormatters,
}) {
  if (customFormatters != null) return customFormatters;

  if (!allowDecimal && !allowNegative) {
    return [FilteringTextInputFormatter.digitsOnly];
  }

  final pattern = allowNegative && allowDecimal
      ? r'^-?[0-9]*\.?[0-9]*'
      : allowDecimal
      ? r'^[0-9]*\.?[0-9]*'
      : '^-?[0-9]*';

  return [FilteringTextInputFormatter.allow(RegExp(pattern))];
}
