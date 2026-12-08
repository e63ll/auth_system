/// Request DTO sent to [AuthRepository.login].
class LoginRequest {
  /// Academic ID or university email.
  final String identifier;

  final String password;

  /// Whether the user checked "Remember me".
  final bool rememberMe;

  const LoginRequest({
    required this.identifier,
    required this.password,
    this.rememberMe = false,
  });
}
