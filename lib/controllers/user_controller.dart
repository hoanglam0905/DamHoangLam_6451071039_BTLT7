import '../data/models/user_model.dart';
import '../data/repository/user_repository.dart';

class UserController {
  final UserRepository _repo = UserRepository();

  Future<List<UserModel>> getUsers() {
    return _repo.fetchUsers();
  }
}
class PostController {
  final PostRepository _repo = PostRepository();

  Future<Map<String, dynamic>> createPost(String title, String body) {
    return _repo.createPost(title, body);
  }
}
class UserUpdateController {
  final UserRepositoryUpate _repo = UserRepositoryUpate();

  Future<Map<String, dynamic>> updateUser(String name, String email) {
    return _repo.updateUser(name, email);
  }

}

class TaskController {
  final TaskRepository _repo = TaskRepository();

  Future<bool> deleteTask(int id) {
    return _repo.deleteTask(id);
  }
}

class ProductController {
  final ProductRepository _repo = ProductRepository();

  Future<List<dynamic>> getProducts() {
    return _repo.fetchProducts();
  }
}