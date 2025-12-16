import 'package:equatable/equatable.dart';

abstract class TodoEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchTodosEvent extends TodoEvent {
  final bool refresh;
  FetchTodosEvent({this.refresh = false});

  @override
  List<Object?> get props => [refresh];
}

class SearchTodosEvent extends TodoEvent {
  final String query;
  SearchTodosEvent(this.query);

  @override
  List<Object?> get props => [query];
}

class ToggleFavoriteEvent extends TodoEvent {
  final int todoId;
  ToggleFavoriteEvent(this.todoId);

  @override
  List<Object?> get props => [todoId];
}
