import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<List<dynamic>> getUsers() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
      headers: {"Accept": "application/json", "User-Agent": "Mozilla/5.0"},
    );
    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed: ${response.statusCode}');
    }
  }

static Future<Map<String, dynamic>> createPost({
  required String title,
  required String body,
}) async {
  final response = await http.post(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    headers: {
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "title": title,
      "body": body,
      "userId": 1,
    }),
  );

  if (response.statusCode == 201) {
    return jsonDecode(response.body);
  } else {
    throw Exception("Failed to create post");
  }
}
  static Future<Map<String, dynamic>> updateUser({
  required String name,
  required String email,
}) async {
  final response = await http.put(
    Uri.parse('https://jsonplaceholder.typicode.com/users/1'),
    headers: {
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "name": name,
      "email": email,
    }),
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception("Failed to update user");
  }
}

static Future<bool> deletePost(int id) async {
  final response = await http.delete(
    Uri.parse('https://jsonplaceholder.typicode.com/posts/$id'),
  );

  if (response.statusCode == 200) {
    return true;
  } else {
    throw Exception("Delete failed");
  }
}

static Future<List<dynamic>> getProducts() async {
  final response = await http.get(
    Uri.parse('https://fakestoreapi.com/products'),
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception("Failed");
  }
}
}