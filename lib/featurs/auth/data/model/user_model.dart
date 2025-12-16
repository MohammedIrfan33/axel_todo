
import 'package:todo/featurs/auth/domain/entities/user_entity.dart';

class UserModel extends User {
  UserModel({
    required super.username,
    required super.fullName,
    required super.password,
    super.profileImagePath,
    required super.dateOfBirth,
  });

  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'fullName': fullName,
      'password': password,
      'profileImagePath': profileImagePath,
      'dateOfBirth': dateOfBirth.toIso8601String(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      username: map['username'],
      fullName: map['fullName'],
      password: map['password'],
      profileImagePath: map['profileImagePath'],
      dateOfBirth: DateTime.parse(map['dateOfBirth']),
    );
  }
}
