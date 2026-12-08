import 'package:flutter/foundation.dart';

import '../models/login_request.dart';
import '../models/register_request.dart';
import '../models/reset_password_request.dart';
import '../models/user_model.dart';
import '../repositories/auth_repository.dart';

/// Controller (ViewModel) of the MVC layer.
///
/// Holds the authentication state (loading flag, error message, signed-in
/// user) and exposes it to the views through [ChangeNotifier], keeping the
/// UI completely free of data-access logic.
class AuthController extends ChangeNotifier {
  final AuthRepository _repository;

  AuthController(this._repository);

  bool _isLoading = false;
  String? _errorMessage;
  UserModel? _currentUser;

  /// Whether an async operation is in progress (drives loading indicators).
  bool get isLoading => _isLoading;

  /// Last user-facing error message, if any.
  String? get errorMessage => _errorMessage;

  /// The currently signed-in user, if any.
  UserModel? get currentUser => _currentUser;

  /// True when a user is signed in.
  bool get isAuthenticated => _currentUser != null;

  /// Attempts to sign in. Returns true on success.
  Future<bool> login(LoginRequest request) async {
    _setLoading(true);
    try {
      _currentUser = await _repository.login(request);
      _errorMessage = null;
      return true;
    } on AuthException catch (e) {
      _errorMessage = e.message;
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Creates a new student account. Returns true on success.
  Future<bool> register(RegisterRequest request) async {
    _setLoading(true);
    try {
      await _repository.register(request);
      _errorMessage = null;
      return true;
    } on AuthException catch (e) {
      _errorMessage = e.message;
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Requests a password-reset OTP for [identifier]. Returns true on success.
  Future<bool> sendPasswordResetCode(String identifier) async {
    _setLoading(true);
    try {
      await _repository.sendPasswordResetCode(identifier);
      _errorMessage = null;
      return true;
    } on AuthException catch (e) {
      _errorMessage = e.message;
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Resets the password using a valid OTP. Returns true on success.
  Future<bool> resetPassword(ResetPasswordRequest request) async {
    _setLoading(true);
    try {
      await _repository.resetPassword(request);
      _errorMessage = null;
      return true;
    } on AuthException catch (e) {
      _errorMessage = e.message;
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Signs the current user out and clears state.
  void logout() {
    _currentUser = null;
    _errorMessage = null;
    notifyListeners();
  }

  /// Clears the last error message (e.g. when the user edits a form).
  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      notifyListeners();
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
