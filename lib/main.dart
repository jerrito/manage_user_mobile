import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'src/core/security/app_security.dart';
import 'src/features/authentication/presentation/bloc/authentication_bloc.dart';
import 'src/features/authentication/presentation/pages/edit_profile.dart';
import 'src/features/authentication/presentation/pages/home.dart';
import 'src/features/authentication/presentation/pages/login.dart';
import 'src/features/authentication/presentation/pages/register.dart';
import 'src/service_locator.dart';
import 'src/shared/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  init();

  await AppSecurity.instance.initialize();

  runApp(const UserManagementApp());
}

class UserManagementApp extends StatelessWidget {
  const UserManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthenticationBloc>(),
      child: ScreenUtilInit(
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
              '/home': (context) => const HomePage(),
              '/edit-profile': (context) => const EditProfilePage(),
            },
          );
        },
      ),
    );
  }
}
