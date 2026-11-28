import 'package:flutter/foundation.dart';

/// Bir formun anlık değerlerini, hata durumlarını ve işlem durumunu temsil eder.
@immutable
class AppFormState {
  const AppFormState({
    this.values = const <String, dynamic>{},
    this.errors = const <String, String?>{},
    this.touched = const <String>{},
    this.isSubmitting = false,
  });

  final Map<String, dynamic> values;
  final Map<String, String?> errors;
  final Set<String> touched;
  final bool isSubmitting;

  /// Formda herhangi bir hata bulunmuyorsa true döner.
  bool get isValid => errors.values.every((e) => e == null || e.isEmpty);

  /// Belirtilen alanın anlık değerini döner.
  T? getValue<T>(String fieldKey) {
    final val = values[fieldKey];
    if (val is T) return val;
    return null;
  }

  /// Belirtilen alanın hata mesajını döner.
  String? getError(String fieldKey) => errors[fieldKey];

  /// Alanın kullanıcı tarafından değiştirilip değiştirilmediğini belirtir.
  bool isTouched(String fieldKey) => touched.contains(fieldKey);

  AppFormState copyWith({
    Map<String, dynamic>? values,
    Map<String, String?>? errors,
    Set<String>? touched,
    bool? isSubmitting,
  }) {
    return AppFormState(
      values: values ?? this.values,
      errors: errors ?? this.errors,
      touched: touched ?? this.touched,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

/// Form alanlarını reaktif olarak yöneten, canlı validasyon ve submit döngüsü
/// sunan controller sınıfı.
class AppFormController extends ValueNotifier<AppFormState> {
  AppFormController({
    Map<String, dynamic> initialValues = const {},
    Map<String, String? Function(dynamic value)> validators = const {},
  }) : _validators = Map.of(validators),
       super(AppFormState(values: Map.of(initialValues)));

  final Map<String, String? Function(dynamic value)> _validators;

  /// Bir alan için doğrulama kuralı ekler veya günceller.
  void registerValidator(
    String fieldKey,
    String? Function(dynamic value) validator,
  ) {
    _validators[fieldKey] = validator;
  }

  /// Bir alanın değerini günceller ve opsiyonel olarak doğrular.
  void setValue(String fieldKey, dynamic fieldValue, {bool validate = true}) {
    final nextValues = Map<String, dynamic>.from(value.values)
      ..[fieldKey] = fieldValue;
    final nextTouched = Set<String>.from(value.touched)..add(fieldKey);

    final nextErrors = Map<String, String?>.from(value.errors);
    if (validate && _validators.containsKey(fieldKey)) {
      final error = _validators[fieldKey]!(fieldValue);
      nextErrors[fieldKey] = error;
    }

    value = value.copyWith(
      values: nextValues,
      touched: nextTouched,
      errors: nextErrors,
    );
  }

  /// Belirtilen alanı doğrular.
  bool validateField(String fieldKey) {
    if (!_validators.containsKey(fieldKey)) return true;
    final error = _validators[fieldKey]!(value.values[fieldKey]);
    final nextErrors = Map<String, String?>.from(value.errors)
      ..[fieldKey] = error;
    final nextTouched = Set<String>.from(value.touched)..add(fieldKey);

    value = value.copyWith(errors: nextErrors, touched: nextTouched);
    return error == null;
  }

  /// Formdaki tüm alanları doğrular.
  bool validateAll() {
    final nextErrors = <String, String?>{};
    final nextTouched = Set<String>.from(value.touched);

    for (final entry in _validators.entries) {
      final error = entry.value(value.values[entry.key]);
      nextErrors[entry.key] = error;
      nextTouched.add(entry.key);
    }

    value = value.copyWith(errors: nextErrors, touched: nextTouched);
    return value.isValid;
  }

  /// Formu sıfırlar.
  void reset([Map<String, dynamic>? initialValues]) {
    value = AppFormState(
      values: initialValues != null ? Map.of(initialValues) : const {},
    );
  }

  /// Form geçerliyse gönderim işlemini yürütür.
  Future<bool> submit(
    Future<void> Function(Map<String, dynamic> values) onValidSubmit,
  ) async {
    final isValid = validateAll();
    if (!isValid) return false;

    value = value.copyWith(isSubmitting: true);
    try {
      await onValidSubmit(value.values);
      return true;
    } finally {
      value = value.copyWith(isSubmitting: false);
    }
  }
}
