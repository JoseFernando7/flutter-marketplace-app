import 'package:flutter/material.dart';
import 'package:mi_proyecto_1/user/application/usecases/find_user_by_name.dart';
import 'package:mi_proyecto_1/user/domain/models/user_model.dart';

class UserUsernameProvider with ChangeNotifier {
  final FindUserByName findUserByName;

  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;

  UserUsernameProvider(this.findUserByName);

  Future<void> fetchUserByUsername(String username) async {
    _isLoading = true;
    notifyListeners();

    try {
      _user = await findUserByName(username);
    } catch (e) {
      _user = null; // Handle error appropriately
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
