import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:todo/core/network/api_endpoints.dart';

class ApiClient {
  final String baseUrl = ApiEndpoints.baseUrl;

  Future<dynamic> get(
  String path, {
  Map<String, dynamic>? queryParameters,
  Map<String, String>? headers,
}) async {

 
  final uri = Uri.parse('$baseUrl$path').replace(
    queryParameters: queryParameters,
  );


  final response = await http.get(
    uri,
    headers: headers,
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Server Error: ${response.statusCode}');
  }
}


  Future<Map<String, dynamic>> post(String path, {Map<String, dynamic>? body}) async {
    final response = await http.post(
      Uri.parse('$baseUrl$path'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Server Error: ${response.statusCode}');
    }
  }
}
