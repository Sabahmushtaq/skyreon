import 'package:flutter/material.dart';
import 'package:skyreon/core/exceptions.dart';
import 'package:skyreon/repository/auth_repository.dart';

class SignUpViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;
  bool loading = false;

  SignUpViewModel(this._authRepository);

  /// Signs up a user. Throws NetworkException or generic Exception on failure
  Future<void> signup(String name, String email, String password) async {
    loading = true;
    notifyListeners();

    try {
      final user = await _authRepository.signUp(email, password);
      if (user == null) {
        throw NetworkException("Sign-up failed: Invalid data");
      }
      // Optional: save 'name' to Firestore here if needed
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
