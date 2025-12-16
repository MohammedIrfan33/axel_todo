import 'package:dartz/dartz.dart';
import 'package:todo/core/error/failiures.dart';
import 'package:todo/featurs/auth/domain/entities/user_entity.dart';
import 'package:todo/featurs/auth/domain/repositories/auth_repo.dart';


class LoginUserUseCase {
  final AuthRepository repository;

  LoginUserUseCase(this.repository);

  Future<Either<Failure, User>> call(String username, String password) async {
    return await repository.loginUser(username, password);
  }
}
