import 'package:flutter/material.dart';

import 'controllers/auth_controller.dart';
import 'repositories/auth_repository_impl.dart';
import 'views/auth/login_page.dart';

/// Entry point — wires the layers together (composition root):
/// Repository → Controller → Views.
void main() {
  final authController = AuthController(AuthRepositoryImpl());
  runApp(AuthApp(controller: authController));
}

class AuthApp extends StatelessWidget {
  final AuthController controller;

  const AuthApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Auth System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: LoginPage(controller: controller),
    );
  }
}
