import 'package:sqflite/sqflite.dart';
import 'package:todo/core/error/exceptions.dart';
import 'package:todo/core/local/local_storage_helper.dart';
import 'package:todo/featurs/auth/data/model/user_model.dart';

class AuthLocalDataSource {
  final DatabaseHelper databaseHelper;

  AuthLocalDataSource(this.databaseHelper);

  
  Future<void> registerUser(UserModel user) async {
    final db = await databaseHelper.database;

    try {
      await db.insert(
        'users',
        user.toMap(),
        conflictAlgorithm: ConflictAlgorithm.fail,
      );
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        throw CacheException('Username already taken');
      }
      throw CacheException('Failed to register user');
    }
  }

  
  Future<UserModel> loginUser(String username, String password) async {
    final db = await databaseHelper.database;

    final maps = await db.query(
      'users',
      where: 'username = ?',
      whereArgs: [username],
    );

    if (maps.isEmpty) {
      throw CacheException('User not found');
    }

    final user = UserModel.fromMap(maps.first);

    if (user.password != password) {
      throw CacheException('Incorrect password');
    }

    return user;
  }

  
  Future<UserModel?> getUser(String username) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      'users',
      where: 'username = ?',
      whereArgs: [username],
    );

    if (maps.isEmpty) return null;

    return UserModel.fromMap(maps.first);
  }

  Future<void> updateUser(UserModel user) async {
    final db = await databaseHelper.database;

    try {
      await db.update(
        'users',
        user.toMap(),
        where: 'username = ?',
        whereArgs: [user.username],
      );
    } catch (e) {
      throw CacheException('Failed to update user profile');
    }
  }

  
  double calculateProfileCompletion(UserModel user) {
    double total = 3; 
    double filled = 0;

    if (user.username.isNotEmpty) filled += 1;
    if (user.profileImagePath != null && user.profileImagePath!.isNotEmpty) filled += 1;
    if (user.dateOfBirth != null) filled += 1;

    return (filled / total) * 100;
  }

  Future<void> logout() async {
    final db = await databaseHelper.database;
    try {
     
      await db.delete('users');
      await db.delete('todos');
      await db.delete('favorites');
    } catch (e) {
      throw CacheException('Failed to logout and clear local data');
    }
  }
}
