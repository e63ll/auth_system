import '../models/login_request.dart';
import '../models/register_request.dart';
import '../models/reset_password_request.dart';
import '../models/user_model.dart';

/// Domain exception carrying a user-friendly error message.
/// Thrown by repositories and caught by the controller.
class AuthException implements Exception {
  final String message;

  const AuthException(this.message);

  @override
  String toString() => message;
}

/// Contract (interface) for authentication data operations.
///
/// The controller depends only on this abstraction, so the data layer can
/// be swapped (in-memory → REST API → Firebase…) without touching the UI.
abstract class AuthRepository {
  /// Signs in with an academic ID or email + password.
  Future<UserModel> login(LoginRequest request);

  /// Creates a new student account.
  Future<UserModel> register(RegisterRequest request);

  /// Generates and delivers a 6-digit reset code for [identifier].
  Future<void> sendPasswordResetCode(String identifier);

  /// Resets the password after verifying the OTP.
  Future<void> resetPassword(ResetPasswordRequest request);
}
