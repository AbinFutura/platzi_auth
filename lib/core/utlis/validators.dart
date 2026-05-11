class Validators {
  static String? validateEmail(
    String? value,
  ) {
    if (value == null || value.isEmpty) {
      return 'Email required';
    }

    if (!value.contains('@')) {
      return 'Enter valid email';
    }

    return null;
  }

  static String? validatePassword(
    String? value,
  ) {
    if (value == null || value.isEmpty) {
      return 'Password required';
    }

    if (value.length < 6) {
      return 'Minimum 6 characters';
    }

    return null;
  }
}