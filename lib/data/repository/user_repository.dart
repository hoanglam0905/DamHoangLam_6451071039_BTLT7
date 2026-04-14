import '../models/user_model.dart';
import '../services/user_api_service.dart';

class UserRepository {
  Future<List<UserModel>> fetchUsers() async {
    final data = await ApiService.getUsers();
    return data.map((e) => UserModel.fromJson(e)).toList();
  }
}