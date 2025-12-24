import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String? fullName;
  final String email;
  final String? photoUrl;
  final String createdAt;
  final String updatedAt;
  UserModel({
   required this.id,
    this.fullName = '',
    required this.email,
        this.photoUrl = '',
    required this.createdAt,
    required this.updatedAt,
  });
  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'photoUrl': photoUrl,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
  factory UserModel.fromFirestore(DocumentSnapshot snapshot) {
    final data = snapshot.data() as Map<String, dynamic>;
    return UserModel(
      id: snapshot.id,
      fullName: data['fullName'],
      email: data['email'],
      photoUrl: data['photoUrl'],
      createdAt: data['createdAt'],
      updatedAt: data['updatedAt'],
    );
  }
  UserModel copyWith({
    String? fullName,
    String? email,
    String? photoUrl,
    String? createdAt,
    String? updatedAt,
  }) {
    return UserModel(
      id: id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
  @override
  String toString() {
    return 'UserModel(id: $id, fullName: $fullName, email: $email, photoUrl: $photoUrl, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}
