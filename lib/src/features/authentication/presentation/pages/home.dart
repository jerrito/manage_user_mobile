import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/profile_avatar.dart';
import '../../domain/entities/user_entity.dart';
import '../bloc/authentication_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: BlocConsumer<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {
          if (state is Unauthenticated) {
            Navigator.of(context).pushNamedAndRemoveUntil('/login', (r) => false);
          }
          if (state is AuthenticationError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          if (state is AuthenticationLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          UserEntity? user;
          if (state is Authenticated) user = state.user;
          if (state is SignUpSuccess) user = state.user;
          if (state is ProfileUpdated) user = state.user;

          return SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
              child: Column(
                children: [
                  SizedBox(height: 40.h),
                  ProfileAvatar(
                    fallbackText: user?.userName ?? '?',
                    size: 100,
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    user?.userName ?? 'User',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    user?.email ?? '',
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  if (user?.phoneNumber != null) ...[
                    SizedBox(height: 4.h),
                    Text(
                      user!.phoneNumber!,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppTheme.textMuted,
                      ),
                    ),
                  ],
                  SizedBox(height: 32.h),
                  AppButton(
                    label: 'Edit Profile',
                    onPressed: () {
                      Navigator.of(context).pushNamed('/edit-profile');
                    },
                  ),
                  const Spacer(),
                  AppButton(
                    label: 'Logout',
                    backgroundColor: Colors.red,
                    isLoading: state is AuthenticationLoading,
                    onPressed: () {
                      context.read<AuthenticationBloc>().add(LogoutRequested());
                    },
                  ),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
