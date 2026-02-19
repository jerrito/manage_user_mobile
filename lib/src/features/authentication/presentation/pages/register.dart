import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/validation/validators.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/app_text_link.dart';
import '../../../../shared/widgets/auth_header.dart';
import '../../../../shared/widgets/password_strength_indicator.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _createAccount() {
    if (_formKey.currentState?.validate() ?? false) {
      // TODO: Integrate with auth bloc
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: 24.h,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const AuthHeader(
                        icon: Icons.lock,
                        title: 'Create Account',
                        subtitle:
                            'Sign up to get started with our secure platform.',
                      ),
                      SizedBox(height: 32.h),
                      AppTextField(
                        label: 'FULL NAME',
                        controller: _fullNameController,
                        placeholder: 'Enter your full name.',
                        validator: Validators.fullName,
                      ),
                      SizedBox(height: 20.h),
                      AppTextField(
                        label: 'EMAIL ADDRESS',
                        controller: _emailController,
                        placeholder: 'name@example.com',
                        keyboardType: TextInputType.emailAddress,
                        validator: Validators.email,
                      ),
                      SizedBox(height: 20.h),
                      AppTextField(
                        label: 'PASSWORD',
                        controller: _passwordController,
                        placeholder: 'Must be at least 8 characters.',
                        obscureText: _obscurePassword,
                        trailingIcon: _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        onTrailingIconTap: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                        validator: (v) => Validators.password(v),
                        onChanged: (_) => setState(() {}),
                      ),
                      SizedBox(height: 16.h),
                      PasswordStrengthIndicator(
                        password: _passwordController.text,
                      ),
                      SizedBox(height: 28.h),
                      AppButton(
                        label: 'Create Account',
                        onPressed: _createAccount,
                      ),
                      SizedBox(height: 24.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account? ',
                            style: TextStyle(
                              fontSize: 15.sp,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          AppTextLink(
                            label: 'Log In',
                            onTap: () {
                              Navigator.of(
                                context,
                              ).pushReplacementNamed('/login');
                            },
                          ),
                        ],
                      ),
                      SizedBox(height: 24.h),
                      Text(
                        'By signing up, you agree to our ',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppTheme.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 4.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
