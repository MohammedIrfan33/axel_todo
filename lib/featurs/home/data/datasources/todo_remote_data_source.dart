import 'package:todo/core/network/api_client.dart';
import 'package:todo/core/network/api_endpoints.dart';
import 'package:todo/featurs/home/data/model/todo_model.dart';

class TodoRemoteDataSource {
  final ApiClient apiClient;

  TodoRemoteDataSource(this.apiClient);

  Future<List<TodoModel>> fetchTodos(int page, int limit) async {

    final response = await apiClient.get(
      ApiEndpoints.fetchTodo,
     
    );

    

    return (response as List)
        .map((e) => TodoModel.fromJson(e))
        .toList();
  }
}
