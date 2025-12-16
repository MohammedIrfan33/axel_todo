import 'package:sqflite/sqflite.dart';
import 'package:todo/core/local/local_storage_helper.dart';
import 'package:todo/featurs/home/data/model/todo_model.dart';

class TodoLocalDataSource {
  final DatabaseHelper dbHelper;

  TodoLocalDataSource(this.dbHelper);

  Future<void> cacheTodos(List<TodoModel> todos) async {
    final db = await dbHelper.database;
    for (var todo in todos) {
      await db.insert(
        'todos',
        todo.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  Future<List<TodoModel>> getCachedTodos() async {
    final db = await dbHelper.database;
    final maps = await db.query('todos');
    return maps.map((e) => TodoModel.fromMap(e)).toList();
  }



  Future<void> toggleFavorite(int id, bool isFav, String title) async {
  final db = await dbHelper.database;

  // Update todos table
  await db.update(
    'todos',
    {'isFavorite': isFav ? 1 : 0},
    where: 'id = ?',
    whereArgs: [id],
  );

  if (isFav) {
    // Add to favorites table
    await db.insert(
      'favorites',
      {'id': id, 'title': title},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  } else {
    // Remove from favorites table
    await db.delete(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}

Future<List<TodoModel>> getFavoriteTodos() async {
  final db = await dbHelper.database;
  final maps = await db.query('favorites');
  return maps
      .map((e) => TodoModel(id: e['id'] as int, title: e['title'] as String, completed: 0 == 0, isFavorite: true))
      .toList();
}


  



}
