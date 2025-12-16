class Validators {
  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) return 'Username required';
    if (value.length < 3) return 'Minimum 3 characters';
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password required';
    if (value.length < 6) return 'Minimum 6 characters';
    return null;
  }
}
