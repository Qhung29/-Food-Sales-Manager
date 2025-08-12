import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:manager_food/model/UserModel.dart';


class UserService {
  final _ref = FirebaseFirestore.instance.collection('users');

  Future<UserModel?> fetchUser(String uid) async {
    final doc = await _ref.doc(uid).get();
    if (!doc.exists) return null;
    return UserModel.fromJson(doc.data()!);
  }

  Future<void> createUser(User user) async {
    await _ref.doc(user.uid).set({
      'uid': user.uid,
      'email': user.email,
      'name': user.displayName,
      'isAdmin': false, // Default role
    });
  }

  Future<void> updateUserRole(String uid, bool isAdmin) async {
    await _ref.doc(uid).update({'isAdmin': isAdmin});
  }
}
