import 'package:firebase_auth/firebase_auth.dart';
import 'dart:io';

import 'package:skyreon/core/exceptions.dart';

/// Custom Exception


class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  /// Sign up with email
  Future<User?> signUpWithEmail(String email, String password) async {
    try {
      UserCredential result = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } on FirebaseAuthException catch (e) {
      throw NetworkException(_handleFirebaseAuthError(e));
    } on SocketException {
      throw NetworkException("No internet connection. Please try again.");
    } catch (e) {
      throw NetworkException("Sign-up failed: ${e.toString()}");
    }
  }

  /// Login existing user
  Future<User?> signInWithEmail(String email, String password) async {
    try {
      
      UserCredential result = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } on FirebaseAuthException catch (e) {
      throw NetworkException(_handleFirebaseAuthError(e));
    } on SocketException {
      throw NetworkException("No internet connection. Please try again.");
    } catch (e) {
      throw NetworkException("Login failed: ${e.toString()}");
    }
  }

  /// Create user first, then log them in
  Future<User?> createAndLogin(String email, String password) async {
    try {
      await signUpWithEmail(email, password);
      return await signInWithEmail(email, password);
    } catch (e) {
      if (e is NetworkException) throw e;
      throw NetworkException("Create and login failed: ${e.toString()}");
    }
  }

  /// Logout
  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e) {
      throw NetworkException("Sign-out failed: ${e.toString()}");
    }
  }

  /// Map FirebaseAuthException to user-friendly messages
  String _handleFirebaseAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return "The email address is badly formatted.";
      case 'user-disabled':
        return "This user account has been disabled.";
      case 'user-not-found':
        return "No user found with this email.";
      case 'wrong-password':
        return "Incorrect password. Please try again.";
      case 'email-already-in-use':
        return "The email is already in use by another account.";
      case 'operation-not-allowed':
        return "Email/password accounts are not enabled.";
      case 'weak-password':
        return "The password is too weak.";
      case 'network-request-failed':
        return "No internet connection. Please try again.";
      default:
        return e.message ?? "An unknown error occurred. Please try again.";
    }
  }
}
