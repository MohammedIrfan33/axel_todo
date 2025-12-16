class Todo {
  final int id;
  final String title;
  final bool completed;
   bool isFavorite;

  Todo({
    required this.id,
    required this.title,
    required this.completed,
    this.isFavorite = false,
  });
}
