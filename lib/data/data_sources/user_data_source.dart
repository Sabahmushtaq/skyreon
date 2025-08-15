import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:skyreon/core/exceptions.dart';
import 'package:skyreon/data/models/user_model.dart';
import 'dart:io';

class UserService {
  final _firestore = FirebaseFirestore.instance;
  final String collectionName = "users";

  /// Add new user document
  Future<void> addUser(AppUser user) async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) throw NetworkException("User not logged in");

      final docRef = _firestore.collection(collectionName).doc();

      await docRef.set({
        'id': docRef.id,
        'fullName': user.fullName,
        'email': user.email,
        'phoneNumber': user.phoneNumber,
        'createdDate': FieldValue.serverTimestamp(),
        'createdBy': currentUser.uid,
      });
    } on FirebaseException catch (e) {
      throw NetworkException("Failed to add user: ${e.message}");
    } on SocketException {
      throw NetworkException("No internet connection. Please try again.");
    } catch (e) {
      throw NetworkException("Unexpected error: ${e.toString()}");
    }
  }

  
Stream<List<AppUser>> getCurrentUserStreamAsList() {
  try {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return const Stream.empty();

    return _firestore
        .collection(collectionName)
        .where('createdBy', isEqualTo: currentUser.uid)
        .snapshots()
        .map((snapshot) {
       
          final users = snapshot.docs
              .map((doc) => AppUser.fromMap(doc.data(), doc.id))//mapping
              .toList();

        
        users.sort((a, b) => (b.createdDate ?? DateTime(1970))//sorting
    .compareTo(a.createdDate ?? DateTime(1970)));


          return users;
        });
  } on FirebaseException catch (e) {
    throw NetworkException("Failed to fetch users: ${e.message}");
  } on SocketException {
    throw NetworkException("No internet connection. Please try again.");
  } catch (e) {
    throw NetworkException("Unexpected error: ${e.toString()}");
  }
}


  /// Update user document
  Future<void> updateUser(AppUser user) async {
    try {
      if (user.id.isEmpty) throw NetworkException("User ID is required to update user");

      final docRef = _firestore.collection(collectionName).doc(user.id);

      await docRef.update({
        'fullName': user.fullName,
        'email': user.email,
        'phoneNumber': user.phoneNumber,
      });
    } on FirebaseException catch (e) {
      throw NetworkException("Failed to update user: ${e.message}");
    } on SocketException {
      throw NetworkException("No internet connection. Please try again.");
    } catch (e) {
      throw NetworkException("Unexpected error: ${e.toString()}");
    }
  }

  /// Delete user document
  Future<void> deleteUser(String userId) async {
    try {
      if (userId.isEmpty) throw NetworkException("User ID is required to delete user");

      final docRef = _firestore.collection(collectionName).doc(userId);
      await docRef.delete();
    } on FirebaseException catch (e) {
      throw NetworkException("Failed to delete user: ${e.message}");
    } on SocketException {
      throw NetworkException("No internet connection. Please try again.");
    } catch (e) {
      throw NetworkException("Unexpected error: ${e.toString()}");
    }
  }
}
