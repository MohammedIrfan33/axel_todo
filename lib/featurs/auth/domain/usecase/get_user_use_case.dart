import 'package:dartz/dartz.dart';
import 'package:todo/core/error/failiures.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repo.dart';

class GetUserUseCase {
  final AuthRepository repository;

  GetUserUseCase(this.repository);

  Future<Either<Failure, User>> call(String username) {
    return repository.getUser(username);
  }
}
