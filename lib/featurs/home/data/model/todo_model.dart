
import 'package:todo/featurs/home/domain/entities/todo_entity.dart';

class TodoModel extends Todo {
  TodoModel({
    required super.id,
    required super.title,
    required super.completed,
    super.isFavorite,
  });

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'],
      title: json['title'],
      completed: json['completed'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'completed': completed ? 1 : 0,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'],
      title: map['title'],
      completed: map['completed'] == 1,
      isFavorite: map['isFavorite'] == 1,
    );
  }
}
