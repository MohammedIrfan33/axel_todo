import 'package:dartz/dartz.dart';
import 'package:todo/core/error/failiures.dart';
import 'package:todo/featurs/home/domain/repositories/todo_repo.dart';
import '../entities/todo_entity.dart';

class SearchTodosUseCase {
  final TodoRepository repository;

  SearchTodosUseCase(this.repository);

  Future<Either<Failure, List<Todo>>> call(String query) {
    return repository.searchTodos(query);
  }
}
