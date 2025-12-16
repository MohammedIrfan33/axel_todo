import 'package:dartz/dartz.dart';
import 'package:todo/core/error/failiures.dart';
import 'package:todo/featurs/auth/domain/entities/user_entity.dart';




abstract class AuthRepository {
 
  Future<Either<Failure, void>> registerUser(User user);
  Future<Either<Failure, User>> loginUser(String username, String password);
  Future<Either<Failure, void>> updateUser(User user);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, User>> getUser(String username);
}

