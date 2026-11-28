import 'package:tulpar_mfb/core/forms/app_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('required returns an error for empty text', () {
    final validator = AppValidators.required('Required');

    expect(validator(''), 'Required');
    expect(validator('  '), 'Required');
    expect(validator('value'), isNull);
  });

  test('compose returns the first validation error', () {
    final validator = AppValidators.compose<String>([
      AppValidators.required('Required'),
      AppValidators.email('Invalid email'),
    ]);

    expect(validator(''), 'Required');
    expect(validator('not-email'), 'Invalid email');
    expect(validator('user@example.com'), isNull);
  });
}
