import '../data/models/user_model.dart';
import '../data/repository/user_repository.dart';

class UserController {
  final UserRepository _repo = UserRepository();

  Future<List<UserModel>> getUsers() {
    return _repo.fetchUsers();
  }
}