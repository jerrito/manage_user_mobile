import 'package:flutter/material.dart';

import 'src/features/authentication/presentation/pages/edit_profile.dart';
import 'src/features/authentication/presentation/pages/login.dart';
import 'src/features/authentication/presentation/pages/register.dart';
import 'src/shared/theme/app_theme.dart';

void main() {
  runApp(const UserManagementApp());
}

class UserManagementApp extends StatelessWidget {
  const UserManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User Management System',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/edit-profile': (context) => const EditProfilePage(),
      },
    );
  }
}
