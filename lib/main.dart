import 'package:flutter/material.dart';
import 'package:mi_proyecto_1/login_page.dart';
import 'package:mi_proyecto_1/product_page.dart';
import 'package:mi_proyecto_1/profile_page.dart';

void main(List<String> args) {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/products': (context) => const ProductPage(),
        '/profile': (BuildContext context) => const ProfilePage(),
      },
    );
  }
}
