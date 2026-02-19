import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/validation/validators.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/app_text_link.dart';
import '../../../../shared/widgets/auth_header.dart';
import '../../../../shared/widgets/section_divider.dart';
import '../bloc/authentication_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthenticationBloc>().add(SignInRequested(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: BlocListener<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {
          if (state is Authenticated) {
            Navigator.of(context).pushNamedAndRemoveUntil('/home', (r) => false);
          }
          if (state is AuthenticationError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
            child: Form(
              key: _formKey,
              child: BlocBuilder<AuthenticationBloc, AuthenticationState>(
                builder: (context, state) {
                  final isLoading = state is AuthenticationLoading;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 24.h),
                      const AuthHeader(
                        icon: Icons.person,
                        title: 'UMS',
                        subtitle: 'User Management System',
                      ),
                      SizedBox(height: 40.h),
                      Text(
                        'Welcome Back',
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textPrimary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Please enter your details to sign in',
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: AppTheme.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 32.h),
                      AppTextField(
                        label: 'EMAIL ADDRESS',
                        controller: _emailController,
                        placeholder: 'name@company.com',
                        leadingIcon: Icons.mail_outline,
                        keyboardType: TextInputType.emailAddress,
                        validator: Validators.email,
                        enabled: !isLoading,
                      ),
                      SizedBox(height: 20.h),
                      AppTextField(
                        label: 'PASSWORD',
                        controller: _passwordController,
                        placeholder: '••••••••',
                        leadingIcon: Icons.lock_outline,
                        obscureText: _obscurePassword,
                        trailingIcon: _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        onTrailingIconTap: () =>
                            setState(() => _obscurePassword = !_obscurePassword),
                        validator: (v) => Validators.required(v, 'Password'),
                        enabled: !isLoading,
                      ),
                      SizedBox(height: 24.h),
                      AppButton(
                        label: 'Sign In',
                        icon: Icons.arrow_forward,
                        isLoading: isLoading,
                        onPressed: _signIn,
                      ),
                      SizedBox(height: 28.h),
                      const SectionDivider(label: 'NEW HERE?'),
                      SizedBox(height: 28.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Don\'t have an account? ',
                            style: TextStyle(
                              fontSize: 15.sp,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          AppTextLink(
                            label: 'Create Account',
                            onTap: () {
                              Navigator.of(context)
                                  .pushReplacementNamed('/register');
                            },
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
