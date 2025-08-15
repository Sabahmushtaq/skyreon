// services/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:skyreon/core/exceptions.dart';
import 'package:skyreon/data/data_sources/auth_data_source.dart';


class AuthRepository {
  final AuthService _authService;

  AuthRepository(this._authService);

  /// Sign up a new user
  Future<User?> signUp(String email, String password) async {
    try {
      return await _authService.signUpWithEmail(email, password);
    } on NetworkException catch (e) {
      rethrow; // propagate NetworkException
    }
  }

  /// Sign in an existing user
  Future<User?> signIn(String email, String password) async {
    try {
      return await _authService.signInWithEmail(email, password);
    } on NetworkException catch (e) {
      rethrow ;
    }
  }

  /// Create and log in
  Future<User?> createAndLogin(String email, String password) async {
    try {
      return await _authService.createAndLogin(email, password);
    } on NetworkException catch (e) {
      rethrow ;
    }
  }

  /// Logout
  Future<void> signOut() async {
    try {
      await _authService.signOut();
    } on NetworkException catch (e) {
      rethrow ;
    }
  }
}
