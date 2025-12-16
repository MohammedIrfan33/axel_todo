import 'package:todo/featurs/home/domain/repositories/todo_repo.dart';

class ToggleFavoriteUseCase {
  final TodoRepository repository;

  ToggleFavoriteUseCase(this.repository);

  Future<void> call(int id, bool isFav, String title) {
    return repository.toggleFavorite(id, isFav, title);
  }
}
