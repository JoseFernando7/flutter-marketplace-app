import 'package:mi_proyecto_1/user/domain/models/user_model.dart';

abstract class UserRepository {
  Future<User?> findUserByName(String username);
}
