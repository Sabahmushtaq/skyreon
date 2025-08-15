import 'package:flutter/material.dart';
import 'package:skyreon/core/exceptions.dart';
import 'package:skyreon/data/models/user_model.dart';
import 'package:skyreon/repository/user_repository.dart';

class UserDetailsViewModel extends ChangeNotifier {
  final UserRepository _repo;

  UserDetailsViewModel(this._repo);

  AppUser? _user;
  AppUser? get user => _user;

  bool _loading = false;
  bool get loading => _loading;

  void initializeWithUser(AppUser user) {
    _user = user;
    notifyListeners();
  }

  void updateFullName(String newName) {
    if (_user != null) {
      _user = _user!.copyWith(fullName: newName);
      notifyListeners();
    }
  }

  void updateEmail(String newEmail) {
    if (_user != null) {
      _user = _user!.copyWith(email: newEmail);
      notifyListeners();
    }
  }

  void updatePhoneNumber(String newPhone) {
    if (_user != null) {
      _user = _user!.copyWith(phoneNumber: newPhone);
      notifyListeners();
    }
  }

  /// Saves user changes. Throws NetworkException on network error.
  Future<void> saveUserChanges() async {
    if (_user == null) return;

    _loading = true;
    notifyListeners();

    try {
      await _repo.updateUser(_user!);
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Deletes user. Throws NetworkException on network error.
  Future<void> deleteUser() async {
    if (_user == null || _user!.id.isEmpty) return;

    _loading = true;
    notifyListeners();

    try {
      await _repo.deleteUser(_user!.id);
      _user = null;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
