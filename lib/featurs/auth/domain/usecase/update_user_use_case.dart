import 'package:dartz/dartz.dart';
import 'package:todo/core/error/failiures.dart';
import 'package:todo/featurs/auth/domain/entities/user_entity.dart';
import 'package:todo/featurs/auth/domain/repositories/auth_repo.dart';

class UpdateUserUseCase {
  final AuthRepository repository;

  UpdateUserUseCase(this.repository);

  Future<Either<Failure, void>> call(User user) async {
    return await repository.updateUser(user);
  }
}
