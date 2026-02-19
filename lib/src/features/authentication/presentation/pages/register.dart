import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/validation/validators.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/app_text_link.dart';
import '../../../../shared/widgets/auth_header.dart';
import '../../../../shared/widgets/password_strength_indicator.dart';
import '../bloc/authentication_bloc.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _userNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _userNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneNumberController.dispose();
    super.dispose();
  }

  void _createAccount() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthenticationBloc>().add(
        SignUpRequested(
          userName: _userNameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
          phoneNumber: _phoneNumberController.text.trim().isNotEmpty
              ? _phoneNumberController.text.trim()
              : null,
          fullName: _fullNameController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: BlocListener<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {
          if (state is SignUpSuccess) {
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil('/login', (r) => false);
          }
          if (state is AuthenticationError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: SafeArea(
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
                    child: BlocBuilder<AuthenticationBloc, AuthenticationState>(
                      builder: (context, state) {
                        final isLoading = state is AuthenticationLoading;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const AuthHeader(
                              icon: Icons.person,
                              title: 'Create Account',
                              subtitle: 'Sign up to get started with UMS.',
                            ),
                            SizedBox(height: 20.h),
                            AppTextField(
                              label: 'FULL NAME',
                              controller: _fullNameController,
                              placeholder: 'Enter your full name.',
                              validator: Validators.fullName,
                              enabled: !isLoading,
                            ),
                            SizedBox(height: 20.h),
                            AppTextField(
                              label: 'USER NAME',
                              controller: _userNameController,
                              placeholder: 'Enter your full name.',
                              validator: Validators.fullName,
                              enabled: !isLoading,
                            ),
                            SizedBox(height: 20.h),
                            SizedBox(height: 32.h),
                            AppTextField(
                              label: 'EMAIL ADDRESS',
                              controller: _emailController,
                              placeholder: 'name@example.com',
                              keyboardType: TextInputType.emailAddress,
                              validator: Validators.email,
                              enabled: !isLoading,
                            ),
                            SizedBox(height: 20.h),
                            AppTextField(
                              label: 'PASSWORD',
                              controller: _passwordController,
                              placeholder: 'Must be at least 6 characters.',
                              obscureText: _obscurePassword,
                              trailingIcon: _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              onTrailingIconTap: () => setState(
                                () => _obscurePassword = !_obscurePassword,
                              ),
                              validator: (v) => Validators.password(v),
                              onChanged: (_) => setState(() {}),
                              enabled: !isLoading,
                            ),
                            SizedBox(height: 16.h),
                            AppTextField(
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              keyboardType: TextInputType.phone,
                              label: 'Phone Number',
                              controller: _phoneNumberController,
                              placeholder: 'Enter your phone number.',
                              validator: Validators.phone,
                              enabled: !isLoading,
                            ),
                            SizedBox(height: 16.h),
                            PasswordStrengthIndicator(
                              password: _passwordController.text,
                            ),
                            SizedBox(height: 28.h),
                            AppButton(
                              label: 'Create Account',
                              isLoading: isLoading,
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
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
