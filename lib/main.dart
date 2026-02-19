import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:user_management_system/src/service_locator.dart';

import 'src/features/authentication/presentation/pages/edit_profile.dart';
import 'src/features/authentication/presentation/pages/login.dart';
import 'src/features/authentication/presentation/pages/register.dart';
import 'src/shared/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  init();
  runApp(const UserManagementApp());
}

class UserManagementApp extends StatelessWidget {
  const UserManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'User Management System',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(context),
          initialRoute: '/login',
          routes: {
            '/login': (context) => const LoginPage(),
            '/register': (context) => const RegisterPage(),
            '/edit-profile': (context) => const EditProfilePage(),
          },
        );
      },
    );
  }
}
