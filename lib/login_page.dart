import 'package:flutter/material.dart';
import 'package:mi_proyecto_1/user/application/providers/user_username_provider.dart';

import 'package:mi_proyecto_1/user_service.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final AuthService _authService = AuthService();

  bool _isLoading = false;

  void handleLogin() async {
    setState(() {
      _isLoading = true;
    });

    final user = await _authService.login(_usernameController.text.trim());

    setState(() {
      _isLoading = false;
    });

    if (user != null) {
      Provider.of<UserUsernameProvider>(
        context,
        listen: false,
      ).setUsername(user.name);

      Navigator.pushReplacementNamed(context, '/products');
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid username')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Log in',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: handleLogin,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Log in'),
                    ),

              //if (_errorMessage != null) ...[
              //  const SizedBox(height: 10),
              //
              //  Text(
              //    _errorMessage!,
              //    style: const TextStyle(color: Colors.red, fontSize: 16),
              //  ),
              //],
            ],
          ),
        ),
      ),
    );
  }
}
