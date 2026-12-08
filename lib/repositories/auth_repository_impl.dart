import 'dart:math';

import 'package:flutter/foundation.dart';

import '../models/login_request.dart';
import '../models/register_request.dart';
import '../models/reset_password_request.dart';
import '../models/user_model.dart';
import 'auth_repository.dart';

/// In-memory implementation of [AuthRepository] that simulates a remote API.
///
/// - Every operation waits [_networkDelay] to mimic network latency.
/// - Users are kept in a local list; reset codes in a map.
/// - The generated OTP is printed to the console so the demo flow can be
///   tested end-to-end (in production it would be sent via email/SMS).
class AuthRepositoryImpl implements AuthRepository {
  final List<UserModel> _users = [];
  final Map<String, String> _resetCodes = {};
  final Random _random = Random();

  static const Duration _networkDelay = Duration(milliseconds: 1200);

  Future<void> _simulateNetwork() => Future<void>.delayed(_networkDelay);

  UserModel? _findByIdentifier(String identifier) {
    for (final user in _users) {
      if (user.academicId == identifier || user.email == identifier) {
        return user;
      }
    }
    return null;
  }

  @override
  Future<UserModel> login(LoginRequest request) async {
    await _simulateNetwork();

    final user = _findByIdentifier(request.identifier);
    if (user == null) {
      throw const AuthException('No account found with this identifier.');
    }
    if (user.password != request.password) {
      throw const AuthException('Incorrect password. Please try again.');
    }
    return user;
  }

  @override
  Future<UserModel> register(RegisterRequest request) async {
    await _simulateNetwork();

    final alreadyExists = _findByIdentifier(request.email) != null ||
        _findByIdentifier(request.academicId) != null;
    if (alreadyExists) {
      throw const AuthException(
        'An account with this email or academic ID already exists.',
      );
    }

    final user = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fullName: request.fullName,
      academicId: request.academicId,
      email: request.email,
      password: request.password,
    );
    _users.add(user);
    return user;
  }

  @override
  Future<void> sendPasswordResetCode(String identifier) async {
    await _simulateNetwork();

    if (_findByIdentifier(identifier) == null) {
      throw const AuthException('No account found with this identifier.');
    }

    final code = (100000 + _random.nextInt(900000)).toString();
    _resetCodes[identifier] = code;

    // Demo only: in production the code is delivered via email/SMS.
    debugPrint('>>> [Demo] Password reset code for $identifier: $code');
  }

  @override
  Future<void> resetPassword(ResetPasswordRequest request) async {
    await _simulateNetwork();

    if (_resetCodes[request.identifier] != request.otp) {
      throw const AuthException('Invalid verification code.');
    }

    final index = _users.indexWhere(
      (u) => u.academicId == request.identifier || u.email == request.identifier,
    );
    if (index == -1) {
      throw const AuthException('Account not found.');
    }

    _users[index] = _users[index].copyWith(password: request.newPassword);
    _resetCodes.remove(request.identifier);
  }
}
