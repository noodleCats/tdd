import 'package:password/password.dart';
import 'package:test/test.dart';

void main() {
  test("Password is invalid if it has less than 8 characters", () {
    final validator = PasswordValidator();

    final testPassword = "MlaC*1p";
    expect(validator.validatePassword(testPassword), false);
  });

  test(
    "Password is invalid if doesn't contain both uppercase and lowercase characters",
    () {
      final validator = PasswordValidator();

      final firstTestPassword = "my_*special*_lowercase_password_with_a_1";
      expect(validator.validatePassword(firstTestPassword), false);

      final secondTestPassword = "MY_*SPECIAL*_UPPERCASE_PASSWORD_WITH_A_1";
      expect(validator.validatePassword(secondTestPassword), false);
    },
  );

  test("Password is invalid if it doesn't contain any digits", () {
    final validator = PasswordValidator();

    final testPassword = "My_*special*_and_digitless_password";
    expect(validator.validatePassword(testPassword), false);
  });

  test("Password is invalid if it doesn't contain special characters", () {
    final validator = PasswordValidator();

    final testPassword = "MyDigi1fulButRegularPassword";
    expect(validator.validatePassword(testPassword), false);
  });

  test("Password is invalid if it contains spaces", () {
    final validator = PasswordValidator();

    final testPassword = "My spacious *special* digi1ful password";
    expect(validator.validatePassword(testPassword), false);
  });
}
