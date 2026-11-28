import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/widgets/form/form_validators.dart';

void main() {
  group('FormValidators', () {
    test('required validator works correctly', () {
      final validator = FormValidators.required('Zorunlu alan');
      expect(validator(null), 'Zorunlu alan');
      expect(validator(''), 'Zorunlu alan');
      expect(validator('   '), 'Zorunlu alan');
      expect(validator('merhaba'), isNull);
    });

    test('email validator works correctly', () {
      final validator = FormValidators.email('Geçersiz email');
      expect(validator(null), isNull);
      expect(validator(''), isNull);
      expect(validator('gecersiz'), 'Geçersiz email');
      expect(validator('test@'), 'Geçersiz email');
      expect(validator('test@domain'), 'Geçersiz email');
      expect(validator('test@domain.com'), isNull);
      expect(validator('zafer.gok@company.co.uk'), isNull);
    });

    test('minLength and maxLength validators work correctly', () {
      final minVal = FormValidators.minLength(5, 'Min 5');
      expect(minVal('1234'), 'Min 5');
      expect(minVal('12345'), isNull);
      expect(minVal('123456'), isNull);

      final maxVal = FormValidators.maxLength(5, 'Max 5');
      expect(maxVal('12345'), isNull);
      expect(maxVal('123456'), 'Max 5');
    });

    test('number, min, max validators work correctly', () {
      final numVal = FormValidators.number('Sayi olmali');
      expect(numVal('abc'), 'Sayi olmali');
      expect(numVal('123'), isNull);
      expect(numVal('12.5'), isNull);

      final minVal = FormValidators.min(10, 'En az 10');
      expect(minVal('9'), 'En az 10');
      expect(minVal('10'), isNull);
      expect(minVal('15'), isNull);

      final maxVal = FormValidators.max(50, 'En fazla 50');
      expect(maxVal('51'), 'En fazla 50');
      expect(maxVal('50'), isNull);
      expect(maxVal('20'), isNull);
    });

    test('match validator works correctly', () {
      const pass = 'gizli123';
      final matchVal = FormValidators.match(() => pass, 'Eslesmedi');

      expect(matchVal('yanlis'), 'Eslesmedi');
      expect(matchVal('gizli123'), isNull);
    });

    test('compose validator combines rules in sequence', () {
      final composed = FormValidators.compose([
        FormValidators.required('Zorunlu'),
        FormValidators.email('Email hatali'),
      ]);

      expect(composed(''), 'Zorunlu');
      expect(composed('yanlis-mail'), 'Email hatali');
      expect(composed('dogru@mail.com'), isNull);
    });
  });
}
