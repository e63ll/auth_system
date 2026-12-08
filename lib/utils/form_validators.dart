/// Pure, stateless form validation functions.
///
/// Each function returns an error message string, or `null` when the value
/// is valid — exactly what `TextFormField.validator` expects.
class FormValidators {
  FormValidators._(); // Prevent instantiation (static-only utility).

  static final RegExp _emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.]+$');
  static final RegExp _digitsRegex = RegExp(r'^\d+$');
  static final RegExp _uppercaseRegex = RegExp(r'[A-Z]');
  static final RegExp _digitRegex = RegExp(r'\d');

  /// Login / forgot-password identifier: academic ID or email (≥ 5 chars).
  static String? validateIdentifier(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'This field is required.';
    if (v.length < 5) return 'Must be at least 5 characters.';
    return null;
  }

  /// Login password (≥ 6 characters).
  static String? validateLoginPassword(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password is required.';
    if (v.length < 6) return 'Password must be at least 6 characters.';
    return null;
  }

  /// Full name (≥ 3 characters).
  static String? validateFullName(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Full name is required.';
    if (v.length < 3) return 'Name must be at least 3 characters.';
    return null;
  }

  /// Academic ID: digits only, 9–10 digits.
  static String? validateAcademicId(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Academic ID is required.';
    if (!_digitsRegex.hasMatch(v)) return 'Academic ID must contain digits only.';
    if (v.length < 9 || v.length > 10) return 'Academic ID must be 9-10 digits.';
    return null;
  }

  /// University email: standard email regex.
  static String? validateEmail(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email is required.';
    if (!_emailRegex.hasMatch(v)) return 'Please enter a valid email address.';
    return null;
  }

  /// Strong password policy: ≥ 8 chars + 1 uppercase letter + 1 digit.
  static String? validateStrongPassword(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password is required.';
    if (v.length < 8) return 'Password must be at least 8 characters.';
    if (!_uppercaseRegex.hasMatch(v)) {
      return 'Password must contain at least one uppercase letter.';
    }
    if (!_digitRegex.hasMatch(v)) {
      return 'Password must contain at least one number.';
    }
    return null;
  }

  /// Confirm password: must match [password] exactly (100%).
  static String? validateConfirmPassword(String? value, String password) {
    final v = value ?? '';
    if (v.isEmpty) return 'Please confirm your password.';
    if (v != password) return 'Passwords do not match.';
    return null;
  }

  /// OTP: exactly 6 digits.
  static String? validateOtp(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Verification code is required.';
    if (!_digitsRegex.hasMatch(v) || v.length != 6) {
      return 'Code must be exactly 6 digits.';
    }
    return null;
  }

  /// Terms checkbox: must be checked before submitting.
  static String? validateTerms(bool? value) {
    if (value != true) return 'You must accept the academic terms.';
    return null;
  }
}
