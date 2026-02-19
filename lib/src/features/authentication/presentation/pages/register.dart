import 'package:flutter/material.dart';

import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/validation/validators.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_bottom_nav.dart';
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
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const AuthHeader(
                        icon: Icons.lock,
                        title: 'Create Account',
                        subtitle: 'Sign up to get started with our secure platform.',
                      ),
                      const SizedBox(height: 32),
                      AppTextField(
                        label: 'FULL NAME',
                        controller: _fullNameController,
                        placeholder: 'Enter your full name.',
                        validator: Validators.fullName,
                      ),
                      const SizedBox(height: 20),
                      AppTextField(
                        label: 'EMAIL ADDRESS',
                        controller: _emailController,
                        placeholder: 'name@example.com',
                        keyboardType: TextInputType.emailAddress,
                        validator: Validators.email,
                      ),
                      const SizedBox(height: 20),
                      AppTextField(
                        label: 'PASSWORD',
                        controller: _passwordController,
                        placeholder: 'Must be at least 8 characters.',
                        obscureText: _obscurePassword,
                        trailingIcon: _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        onTrailingIconTap: () =>
                            setState(() => _obscurePassword = !_obscurePassword),
                        validator: (v) => Validators.password(v),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 16),
                      PasswordStrengthIndicator(password: _passwordController.text),
                      const SizedBox(height: 28),
                      AppButton(
                        label: 'Create Account',
                        onPressed: _createAccount,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account? ',
                            style: TextStyle(
                              fontSize: 15,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          AppTextLink(
                            label: 'Log In',
                            onTap: () {
                              Navigator.of(context).pushReplacementNamed('/login');
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'By signing up, you agree to our ',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppTextLink(
                            label: 'Terms of Service',
                            onTap: () {},
                          ),
                          Text(
                            ' and ',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                          AppTextLink(
                            label: 'Privacy Policy',
                            onTap: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            AppBottomNav(
              currentIndex: NavItem.register,
              onTap: (item) {
                switch (item) {
                  case NavItem.home:
                    Navigator.of(context).pushReplacementNamed('/login');
                    break;
                  case NavItem.register:
                    break;
                  case NavItem.settings:
                    Navigator.of(context).pushNamed('/edit-profile');
                    break;
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
