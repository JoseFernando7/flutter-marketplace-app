import 'package:mi_proyecto_1/user/domain/models/user_model.dart';
import 'package:mi_proyecto_1/user/domain/repositories/user_repository.dart';

class FindUserByName {
  final UserRepository userRepository;

  FindUserByName(this.userRepository);

  Future<User?> call(String name) async {
    return await userRepository.findUserByName(name);
  }
}
