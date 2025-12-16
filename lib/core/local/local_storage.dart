

import 'package:todo/core/local/local_storage_helper.dart';

class LocalStorage {
  final DatabaseHelper dbHelper;
  LocalStorage(this.dbHelper);

  Future<void> saveToken(String token) async {
    // Example: save token in a table
  }

  Future<String?> getToken() async {
    // Example: retrieve token
    return null;
  }
}
