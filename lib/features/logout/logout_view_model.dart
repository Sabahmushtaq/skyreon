import 'package:flutter/material.dart';
import 'package:skyreon/core/exceptions.dart';
import 'package:skyreon/repository/auth_repository.dart';

class LogoutViewModel with ChangeNotifier {
  final AuthRepository _authRepository;
  bool loading = false;

  LogoutViewModel(this._authRepository);

  /// Logs out the user. Throws NetworkException or generic Exception on failure
  Future<void> logout() async {
    loading = true;
    notifyListeners();

    try {
      await _authRepository.signOut();
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
