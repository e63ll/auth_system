/// Immutable data model representing a registered student account.
class UserModel {
  final String id;
  final String fullName;
  final String academicId;
  final String email;

  /// Stored in plain text only because this is a simulated data layer.
  /// In production, passwords are hashed server-side and never stored locally.
  final String password;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.academicId,
    required this.email,
    required this.password,
  });

  /// Creates a copy with updated fields (used after a password reset).
  UserModel copyWith({String? password}) {
    return UserModel(
      id: id,
      fullName: fullName,
      academicId: academicId,
      email: email,
      password: password ?? this.password,
    );
  }

  @override
  String toString() =>
      'UserModel(id: $id, fullName: $fullName, academicId: $academicId, email: $email)';
}
