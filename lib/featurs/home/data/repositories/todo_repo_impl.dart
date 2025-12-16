import 'package:dartz/dartz.dart';
import 'package:todo/featurs/home/data/datasources/todo_local_data_source.dart';
import 'package:todo/featurs/home/domain/repositories/todo_repo.dart';
import '../../../../core/error/failiures.dart';
import '../../domain/entities/todo_entity.dart';
import '../datasources/todo_remote_data_source.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoRemoteDataSource remote;
  final TodoLocalDataSource local;

  TodoRepositoryImpl(this.remote, this.local);

  @override
  Future<Either<Failure, List<Todo>>> getTodos(int page) async {
    try {
      final todos = await remote.fetchTodos(page, 20);
      await local.cacheTodos(todos);
      return Right(todos);
    } catch (_) {
      final cached = await local.getCachedTodos();
      if (cached.isNotEmpty) {
        return Right(cached);
      }
      return Left(NetworkFailure('No internet & no cached data'));
    }
  }

  @override
  Future<Either<Failure, List<Todo>>> searchTodos(String query) async {
    final cached = await local.getCachedTodos();
    final filtered = cached
        .where((t) => t.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return Right(filtered);
  }

  @override
  Future<void> toggleFavorite(int id, bool isFav, String title) async {
    await local.toggleFavorite(id, isFav, title);
  }

  @override
  Future<Either<Failure, List<Todo>>> getFavoriteTodos() async {
    try {
      final favs = await local.getFavoriteTodos();
      return Right(favs);
    } catch (_) {
      return Left(ServerFailure('Failed to fetch favorites'));
    }
  }
}
