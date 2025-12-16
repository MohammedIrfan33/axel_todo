import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/todo_bloc.dart';
import '../bloc/todo_event.dart';
import '../bloc/todo_state.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();

    // Fetch initial To-Dos
    context.read<TodoBloc>().add(FetchTodosEvent());

    // Lazy loading on scroll
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100) {
        context.read<TodoBloc>().add(FetchTodosEvent());
      }
    });

    // Search with debounce
    _searchController.addListener(() {
      if (_debounce?.isActive ?? false) _debounce!.cancel();
      _debounce = Timer(const Duration(milliseconds: 500), () {
        final query = _searchController.text.trim();
        context.read<TodoBloc>().add(SearchTodosEvent(query));
      });
    });
  }

  Future<void> _onRefresh() async {
    context.read<TodoBloc>().add(FetchTodosEvent(refresh: true));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('To-Do List')),
      body: Column(
        children: [
          // Search Field
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search To-Dos...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // To-Do List
          Expanded(
            child: BlocBuilder<TodoBloc, TodoState>(
              builder: (context, state) {
                if (state is TodoLoading && state.props.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is TodoFailure) {
                  return Center(child: Text(state.message));
                }

                if (state is TodoEmpty) {
                  return const Center(child: Text('No To-Do items found'));
                }

                final todos = state is TodoLoaded ? state.todos : [];

                return RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: ListView.separated(
                    controller: _scrollController,
                    itemCount: todos.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final todo = todos[index];

                      return ListTile(
                        leading: Checkbox(
                          value: todo.completed,
                          onChanged: (_) {},
                        ),
                        title: Text(todo.title),
                        trailing: IconButton(
                          icon: Icon(
                            todo.isFavorite
                                ? Icons.star
                                : Icons.star_border,
                            color: todo.isFavorite
                                ? Colors.amber
                                : Colors.grey,
                          ),
                          onPressed: () {
                            // Optimistic UI update
                            setState(() {
                              todos[index].isFavorite = !todo.isFavorite;
                            });

                            // Notify Bloc to persist favorite
                            context.read<TodoBloc>().add(
                                  ToggleFavoriteEvent(
                                    todo.id,
                                  ),
                                );
                          },
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
