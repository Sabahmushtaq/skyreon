import 'package:skyreon/core/exceptions.dart';
import 'package:skyreon/data/data_sources/user_data_source.dart';
import '../data/models/user_model.dart';

class UserRepository {
  final UserService _userService;

  UserRepository(this._userService);

  /// Add new user
  Future<void> addUser(AppUser user) async {
    try {
      await _userService.addUser(user);
    } on NetworkException catch (e) {
      throw e; // propagate NetworkException
    } catch (e) {
      throw NetworkException("Failed to add user: ${e.toString()}");
    }
  }

  /// Get current user list as stream
  Stream<List<AppUser>> getCurrentUserStreamAsList() {
    try {
      return _userService.getCurrentUserStreamAsList();
    } on NetworkException catch (e) {
      // Streams can't throw directly, so we wrap it in a Stream.error
      return Stream.error(e);
    } catch (e) {
      return Stream.error(NetworkException("Failed to fetch users: ${e.toString()}"));
    }
  }

  /// Update user
  Future<void> updateUser(AppUser user) async {
    try {
      await _userService.updateUser(user);
    } on NetworkException catch (e) {
      throw e;
    } catch (e) {
      throw NetworkException("Failed to update user: ${e.toString()}");
    }
  }

  /// Delete user
  Future<void> deleteUser(String userId) async {
    try {
      await _userService.deleteUser(userId);
    } on NetworkException catch (e) {
      throw e;
    } catch (e) {
      throw NetworkException("Failed to delete user: ${e.toString()}");
    }
  }
}
