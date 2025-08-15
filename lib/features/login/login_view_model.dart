import 'package:flutter/material.dart';
import 'package:skyreon/core/exceptions.dart';
import 'package:skyreon/repository/auth_repository.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;

  LoginViewModel(this._authRepository);

  bool _loading = false;
  bool get loading => _loading;

  
  Future<void> login(String email, String password) async {
    _loading = true;
    notifyListeners();

    try {
      final user = await _authRepository.signIn(email, password);
      if (user == null) {
        throw NetworkException("Invalid email or password");
      }
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
