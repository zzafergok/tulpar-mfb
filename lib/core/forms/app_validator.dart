typedef AppValidator<T> = String? Function(T? value);

abstract final class AppValidators {
  static AppValidator<String> required(String message) {
    return (value) {
      if (value == null || value.trim().isEmpty) return message;
      return null;
    };
  }

  static AppValidator<String> email(String message) {
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return (value) {
      if (value == null || value.trim().isEmpty) return null;
      if (!regex.hasMatch(value.trim())) return message;
      return null;
    };
  }

  static AppValidator<String> minLength(int length, String message) {
    return (value) {
      if (value == null || value.length >= length) return null;
      return message;
    };
  }

  static AppValidator<T> compose<T>(List<AppValidator<T>> validators) {
    return (value) {
      for (final validator in validators) {
        final error = validator(value);
        if (error != null) return error;
      }
      return null;
    };
  }
}
