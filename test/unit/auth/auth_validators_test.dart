import 'package:flutter_test/flutter_test.dart';
import 'package:yuyay/features/auth/domain/auth_validators.dart';

void main() {
  test('valida el formato del correo', () {
    expect(validateEmail('demo@example.com'), isNull);
    expect(validateEmail('demo@'), isNotNull);
    expect(validateEmail(''), isNotNull);
  });

  test('exige 8 o más caracteres en la contraseña', () {
    expect(validatePassword('1234567'), isNotNull);
    expect(validatePassword('12345678'), isNull);
  });
}
