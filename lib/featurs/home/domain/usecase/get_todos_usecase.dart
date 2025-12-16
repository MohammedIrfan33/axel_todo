import 'package:dartz/dartz.dart';
import 'package:todo/core/error/failiures.dart';
import 'package:todo/featurs/home/domain/repositories/todo_repo.dart';
import '../entities/todo_entity.dart';

class GetTodosUseCase {
  final TodoRepository repository;

  GetTodosUseCase(this.repository);

  Future<Either<Failure, List<Todo>>> call(int page) {
    return repository.getTodos(page);
  }
}
