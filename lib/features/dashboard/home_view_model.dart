import 'package:flutter/material.dart';
import 'package:skyreon/core/exceptions.dart';
import 'package:skyreon/data/models/user_model.dart';
import 'package:skyreon/repository/user_repository.dart';


class UserViewModel with ChangeNotifier {
  final UserRepository _userRepository;
  UserViewModel(this._userRepository);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  /// Add new user
  Future<void> addUser(String name, String email, String phone) async {
    _isLoading = true;
    notifyListeners();

    try {
      final newUser = AppUser(
        id: '',
        fullName: name,
        email: email,
        phoneNumber: phone,
      );
      await _userRepository.addUser(newUser);
    } on NetworkException catch (e) {
      debugPrint("NetworkException adding user: ${e.message}");
      rethrow; // allow the screen to handle it
    } catch (e) {
      debugPrint("Unexpected error adding user: $e");
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Stream of current user's users
  Stream<List<AppUser>> get usersStream {
    try {
      return _userRepository.getCurrentUserStreamAsList();
    } on NetworkException catch (e) {
      return Stream.error(e);
    } catch (e) {
      return Stream.error(NetworkException("Failed to fetch users: ${e.toString()}"));
    }
  }
}
