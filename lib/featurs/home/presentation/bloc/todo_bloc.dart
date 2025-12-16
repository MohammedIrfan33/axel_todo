import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/featurs/home/domain/usecase/get_todos_usecase.dart';
import 'package:todo/featurs/home/domain/usecase/search_todos_usecase.dart';
import 'package:todo/featurs/home/domain/usecase/toggle_favorite_usecase.dart';

import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final GetTodosUseCase getTodosUseCase;
  final SearchTodosUseCase searchTodosUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;
 

  int page = 1;
  bool isFetching = false;
  List todos = [];

  TodoBloc({
    required this.getTodosUseCase,
    required this.searchTodosUseCase,
    required this.toggleFavoriteUseCase,
  }) : super(TodoInitial()) {
    on<FetchTodosEvent>(_onFetch);
    on<SearchTodosEvent>(_onSearch);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
  }

  Future<void> _onFetch(FetchTodosEvent event, Emitter<TodoState> emit) async {
    if (isFetching) return;

    isFetching = true;
    if (event.refresh) {
      page = 1;
      todos.clear();
      emit(TodoLoading());
    }

    final result = await getTodosUseCase(page);
    result.fold(
      (failure) => emit(TodoFailure(failure.message)),
      (fetchedTodos) {
        if (fetchedTodos.isEmpty && page == 1) {
          emit(TodoEmpty());
        } else {
          todos.addAll(fetchedTodos);
          emit(TodoLoaded(List.from(todos)));
          page++;
        }
      },
    );

    isFetching = false;
  }

  Future<void> _onSearch(SearchTodosEvent event, Emitter<TodoState> emit) async {
    emit(TodoLoading());
    final result = await searchTodosUseCase(event.query);
    result.fold(
      (failure) => emit(TodoFailure(failure.message)),
      (searchResult) {
        emit(TodoLoaded(searchResult));
      },
    );
  }

  Future<void> _onToggleFavorite(ToggleFavoriteEvent event, Emitter<TodoState> emit) async {
    final todoIndex = todos.indexWhere((t) => t.id == event.todoId);
    if (todoIndex != -1) {
      final todo = todos[todoIndex];
      await toggleFavoriteUseCase(todo.id, !todo.isFavorite, todo.title);
      todos[todoIndex].isFavorite = !todo.isFavorite;
      emit(TodoLoaded(List.from(todos)));
    }
  }

 
}
