class PasswordValidator {
  Map<bool Function(String), String> get rules => {
    checkLength: "Password contains at least 8 characters",
    checkCase: "Password contains both uppercase and lowercase characters",
    checkDigits: "Password contains at least one digit",
    checkSpecials: "Password contains at least one special character",
    checkSpaces: "Password does not contain spaces",
  };

  bool checkLength(String password) {
    return password.length >= 8;
  }

  bool checkCase(String password) {
    return password != password.toUpperCase() &&
        password != password.toLowerCase();
  }

  bool checkDigits(String password) {
    const digits = {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9"};

    return digits.any((String digit) => password.contains(digit));
  }

  bool checkSpecials(String password) {
    const specials = <String>{
      "@",
      "#",
      "\$",
      "%",
      "&",
      "*",
      "!",
      "?",
      "+",
      "-",
      "=",
    };

    return specials.any((String special) => password.contains(special));
  }

  bool checkSpaces(String password) {
    return !password.contains(" ");
  }

  bool validatePassword(String password) {
    final checks = <bool Function(String)>{
      checkLength,
      checkCase,
      checkDigits,
      checkSpecials,
      checkSpaces,
    };

    return checks.every((check) => check(password));
  }
}
