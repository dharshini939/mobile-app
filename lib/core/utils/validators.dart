/// Form validation helpers for Weavora user registration and inputs.
abstract final class AppValidators {
  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );
  static final RegExp _nameRegex = RegExp(r"^[A-Za-z][A-Za-z\s'.-]{1,}$");

  static String? validateFullName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Full name is required';
    }
    if (trimmed.length < 2) {
      return 'Enter at least 2 characters';
    }
    if (!_nameRegex.hasMatch(trimmed)) {
      return 'Use letters and spaces only';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Email address is required';
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'[\s\-()+]'), '');
    if (digits.isEmpty) {
      return 'Phone number is required';
    }
    if (!RegExp(r'^\d{10,13}$').hasMatch(digits)) {
      return 'Enter a valid 10 to 13 digit phone number';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    final password = value ?? '';
    if (password.isEmpty) {
      return 'Password is required';
    }
    if (password.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Include at least 1 uppercase letter';
    }
    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return 'Include at least 1 lowercase letter';
    }
    if (!RegExp(r'\d').hasMatch(password)) {
      return 'Include at least 1 number';
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if ((value ?? '').isEmpty) {
      return 'Please confirm your password';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }

  /// Returns a 0..4 password strength score for UI feedback.
  static int passwordStrengthScore(String password) {
    var score = 0;
    if (password.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(password)) score++;
    if (RegExp(r'[a-z]').hasMatch(password)) score++;
    if (RegExp(r'\d').hasMatch(password)) score++;
    return score;
  }
}
