import '../models/user_model.dart';
import '../services/user_api_service.dart';

class UserRepository {
  Future<List<UserModel>> fetchUsers() async {
    final data = await ApiService.getUsers();
    return data.map((e) => UserModel.fromJson(e)).toList();
  }
}
class PostRepository {
  Future<Map<String, dynamic>> createPost(String title, String body) {
    return ApiService.createPost(title: title, body: body);
  }
}

class UserRepositoryUpate {
  Future<Map<String, dynamic>> updateUser(String name, String email) {
    return ApiService.updateUser(name: name, email: email);
  }
}

class TaskRepository {
  Future<bool> deleteTask(int id) {
    return ApiService.deletePost(id);
  }
}

class ProductRepository {
  Future<List<dynamic>> fetchProducts() {
    return ApiService.getProducts();
  }
}