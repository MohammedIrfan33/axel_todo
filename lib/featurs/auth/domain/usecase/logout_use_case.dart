import 'package:dartz/dartz.dart';
import 'package:todo/core/error/failiures.dart' show Failure;
import 'package:todo/featurs/auth/domain/repositories/auth_repo.dart';

class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.logout();
  }
}