import 'package:flutter_test/flutter_test.dart';

import 'package:auth_system/utils/form_validators.dart';

void main() {
  group('FormValidators', () {
    test('validateAcademicId accepts 9-10 digits only', () {
      expect(FormValidators.validateAcademicId('123456789'), isNull);
      expect(FormValidators.validateAcademicId('1234567890'), isNull);
      expect(FormValidators.validateAcademicId('12345'), isNotNull);
      expect(FormValidators.validateAcademicId('12345678a'), isNotNull);
    });

    test('validateStrongPassword enforces the security policy', () {
      expect(FormValidators.validateStrongPassword('Abcdefg1'), isNull);
      expect(FormValidators.validateStrongPassword('abcdefg1'), isNotNull); // no uppercase
      expect(FormValidators.validateStrongPassword('Abcdefgh'), isNotNull); // no digit
      expect(FormValidators.validateStrongPassword('Abc1'), isNotNull); // too short
    });

    test('validateOtp requires exactly 6 digits', () {
      expect(FormValidators.validateOtp('123456'), isNull);
      expect(FormValidators.validateOtp('12345'), isNotNull);
      expect(FormValidators.validateOtp('12a456'), isNotNull);
    });

    test('validateEmail accepts standard emails', () {
      expect(FormValidators.validateEmail('student@university.edu'), isNull);
      expect(FormValidators.validateEmail('not-an-email'), isNotNull);
    });

    test('validateConfirmPassword must match exactly', () {
      expect(FormValidators.validateConfirmPassword('Secret1', 'Secret1'), isNull);
      expect(FormValidators.validateConfirmPassword('Secret2', 'Secret1'), isNotNull);
    });

    test('validateTerms requires acceptance', () {
      expect(FormValidators.validateTerms(true), isNull);
      expect(FormValidators.validateTerms(false), isNotNull);
    });
  });
}
