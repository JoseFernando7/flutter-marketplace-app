import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mi_proyecto_1/user/domain/models/user_model.dart';

class AuthService {
  final String baseUrl = 'http://localhost:3000/users';

  Future<User?> login(String username) async {
    final response = await http.get(Uri.parse('$baseUrl/name/$username'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return User.fromJson(data);
    } else if (response.statusCode == 404) {
      throw Exception('User not found');
    } else {
      throw Exception('Failed to load user data: ${response.statusCode}');
    }
  }
}
