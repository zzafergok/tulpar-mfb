import 'package:flutter/widgets.dart';

/// Form alanları için saf, test edilebilir ve birleştirilebilir doğrulama kuralları.
abstract final class FormValidators {
  /// Boş veya salt boşluk karakteri içeren girdileri geçersiz sayar.
  static FormFieldValidator<String> required([String? message]) {
    return (value) {
      if (value == null || value.trim().isEmpty) {
        return message ?? 'Bu alan zorunludur.';
      }
      return null;
    };
  }

  /// E-posta formatını RFC 5322 standartlarına uygun şekilde doğrular.
  static FormFieldValidator<String> email([String? message]) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9-]+(?:\.[a-zA-Z0-9-]+)+$',
    );

    return (value) {
      if (value == null || value.trim().isEmpty) {
        return null;
      }
      if (!emailRegex.hasMatch(value.trim())) {
        return message ?? 'Geçerli bir e-posta adresi giriniz.';
      }
      return null;
    };
  }

  /// Minimum karakter uzunluğunu kontrol eder.
  static FormFieldValidator<String> minLength(int min, [String? message]) {
    return (value) {
      if (value == null || value.isEmpty) return null;
      if (value.length < min) {
        return message ?? 'En az $min karakter olmalıdır.';
      }
      return null;
    };
  }

  /// Maksimum karakter uzunluğunu kontrol eder.
  static FormFieldValidator<String> maxLength(int max, [String? message]) {
    return (value) {
      if (value == null || value.isEmpty) return null;
      if (value.length > max) {
        return message ?? 'En fazla $max karakter olabilir.';
      }
      return null;
    };
  }

  /// Sayısal değer kontrolü yapar.
  static FormFieldValidator<String> number([String? message]) {
    return (value) {
      if (value == null || value.trim().isEmpty) return null;
      final parsed = num.tryParse(value.trim());
      if (parsed == null) {
        return message ?? 'Lütfen geçerli bir sayı giriniz.';
      }
      return null;
    };
  }

  /// Minimum sayısal değer kontrolü.
  static FormFieldValidator<String> min(num minVal, [String? message]) {
    return (value) {
      if (value == null || value.trim().isEmpty) return null;
      final parsed = num.tryParse(value.trim());
      if (parsed == null || parsed < minVal) {
        return message ?? 'Değer en az $minVal olmalıdır.';
      }
      return null;
    };
  }

  /// Maksimum sayısal değer kontrolü.
  static FormFieldValidator<String> max(num maxVal, [String? message]) {
    return (value) {
      if (value == null || value.trim().isEmpty) return null;
      final parsed = num.tryParse(value.trim());
      if (parsed == null || parsed > maxVal) {
        return message ?? 'Değer en fazla $maxVal olabilir.';
      }
      return null;
    };
  }

  /// Başka bir alanın değeriyle eşleşme kontrolü (örn. Şifre Tekrarı).
  static FormFieldValidator<String> match(
    String? Function() targetValueGetter, [
    String? message,
  ]) {
    return (value) {
      if (value == null || value.isEmpty) return null;
      if (value != targetValueGetter()) {
        return message ?? 'Değerler eşleşmiyor.';
      }
      return null;
    };
  }

  /// Düzenli ifade (RegExp) kuralı.
  static FormFieldValidator<String> pattern(
    Pattern pattern, [
    String? message,
  ]) {
    final regex = pattern is RegExp ? pattern : RegExp(pattern.toString());
    return (value) {
      if (value == null || value.isEmpty) return null;
      if (!regex.hasMatch(value)) {
        return message ?? 'Format geçerli değil.';
      }
      return null;
    };
  }

  /// Birden fazla doğrulayıcıyı sırayla çalıştırır; ilk hatayı döner.
  static FormFieldValidator<T> compose<T>(
    List<FormFieldValidator<T>> validators,
  ) {
    return (value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) {
          return error;
        }
      }
      return null;
    };
  }
}
