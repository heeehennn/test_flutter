import 'package:flutter_test/flutter_test.dart';
import 'package:testflutter/utils/login_validator.dart';

void main() {
  group('LoginValidator', () {
    test('validateEmail returns null for valid email', () {
      expect(LoginValidator.validateEmail('test@mail.com'), null);
    });

    test('validateEmail returns error for empty email', () {
      expect(LoginValidator.validateEmail(''), 'Email tidak boleh kosong');
    });

    test('validateEmail returns error for invalid email', () {
      expect(LoginValidator.validateEmail('invalid-email'), 'Email tidak valid');
    });

    test('validatePassword returns null for valid password', () {
      expect(LoginValidator.validatePassword('123456'), null);
    });

    test('validatePassword returns error for empty password', () {
      expect(LoginValidator.validatePassword(''), 'Password tidak boleh kosong');
    });

    test('validatePassword returns error for short password', () {
      expect(LoginValidator.validatePassword('123'), 'Password minimal 6 karakter');
    });
  });
}
