import 'package:dartz/dartz.dart';
import 'package:todo/core/error/exceptions.dart';
import 'package:todo/core/error/failiures.dart';
import 'package:todo/featurs/auth/data/datasources/auth_local_data_source.dart';
import 'package:todo/featurs/auth/data/model/user_model.dart';
import 'package:todo/featurs/auth/domain/entities/user_entity.dart';
import 'package:todo/featurs/auth/domain/repositories/auth_repo.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, void>> registerUser(User user) async {
    try {
      final userModel = UserModel(
        username: user.username,
        fullName: user.fullName,
        password: user.password,
        profileImagePath: user.profileImagePath,
        dateOfBirth: user.dateOfBirth,
      );

      await localDataSource.registerUser(userModel);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (_) {
      return Left(CacheFailure('Registration failed. Please try again'));
    }
  }

  @override
  Future<Either<Failure, User>> loginUser(
    String username,
    String password,
  ) async {
    try {
      final user = await localDataSource.loginUser(username, password);
      return Right(user);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (_) {
      return Left(CacheFailure('Login failed. Please try again'));
    }
  }

  @override
  Future<Either<Failure, void>> updateUser(User user) async {
    try {
      final userModel = UserModel(
        username: user.username,
        fullName: user.fullName,
        password: user.password,
        profileImagePath: user.profileImagePath,
        dateOfBirth: user.dateOfBirth,
      );

      await localDataSource.updateUser(userModel);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (_) {
      return Left(CacheFailure('Update failed. Please try again'));
    }
  }


   @override
  Future<Either<Failure, User>> getUser(String username) async {
    try {
      final user = await localDataSource.getUser(username);
      if (user == null) {
        return Left(CacheFailure('User not found'));
      }
      return Right(user);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (_) {
      return Left(CacheFailure('Failed to fetch user'));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await localDataSource.logout();
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (_) {
      return Left(CacheFailure('Logout failed. Please try again'));
    }
  }
}
