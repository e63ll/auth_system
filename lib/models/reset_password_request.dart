/// Request DTO sent to [AuthRepository.resetPassword].
class ResetPasswordRequest {
  /// Academic ID or university email the OTP was sent to.
  final String identifier;

  /// The 6-digit verification code (OTP).
  final String otp;

  final String newPassword;

  const ResetPasswordRequest({
    required this.identifier,
    required this.otp,
    required this.newPassword,
  });
}
