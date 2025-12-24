import 'package:het_app/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserModelRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  Future<void> createUser(UserModel user) async {
    await _firestore.collection('users').doc(user.id).set(user.toFirestore());
  }
  Future<UserModel> getUser(String id) async {
    final snapshot = await _firestore.collection('users').doc(id).get();
    return UserModel.fromFirestore(snapshot);
  }
  Future<void> updateUser(UserModel user) async {
    await _firestore.collection('users').doc(user.id).update(user.toFirestore());
  }
  Future<void> deleteUser(String id) async {
    await _firestore.collection('users').doc(id).delete();
  }
}