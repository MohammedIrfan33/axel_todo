import 'package:dartz/dartz.dart';
import '../../../../core/error/failiures.dart';
import '../entities/todo_entity.dart';

abstract class TodoRepository {
  Future<Either<Failure, List<Todo>>> getTodos(int page);
  Future<Either<Failure, List<Todo>>> searchTodos(String query);
  Future<void> toggleFavorite(int id, bool isFav, String title);
  Future<Either<Failure, List<Todo>>> getFavoriteTodos();
}
