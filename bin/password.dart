import 'dart:io' as io;
import 'package:password/password.dart';

void main() {
  final validator = PasswordValidator();

  io.stdout.writeln("Please enter a password to check.");
  final userPassword = io.stdin.readLineSync()?.replaceAll("\n", "");

  if (userPassword == null) {
    io.stdout.writeln("No password entered. Exiting.");
    return;
  } else {
    final checks = validator.rules;
    checks.forEach(
      (checker, rule) =>
          io.stdout.writeln(checker(userPassword) ? "✓ $rule" : "✗ $rule"),
    );

    if (validator.validatePassword(userPassword) == false) {
      io.stdout.writeln("The password is invalid!");
    } else {
      io.stdout.writeln("All good!");
    }
  }
}
