import 'package:flutter/material.dart';

import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/validation/validators.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/app_text_link.dart';
import '../../../../shared/widgets/auth_header.dart';
import '../../../../shared/widgets/secondary_button.dart';
import '../../../../shared/widgets/section_divider.dart';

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
      // TODO: Integrate with auth bloc
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                const AuthHeader(
                  icon: Icons.shield,
                  title: 'SecureVault',
                  subtitle: 'Safe & Secure Access',
                ),
                const SizedBox(height: 40),
                const Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Please enter your details to sign in',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppTheme.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                AppTextField(
                  label: 'EMAIL ADDRESS',
                  controller: _emailController,
                  placeholder: 'name@company.com',
                  leadingIcon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                ),
                const SizedBox(height: 20),
                AppTextField(
                  label: 'PASSWORD',
                  controller: _passwordController,
                  placeholder: '••••••••',
                  leadingIcon: Icons.lock_outline,
                  obscureText: _obscurePassword,
                  trailingIcon: _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  onTrailingIconTap: () => setState(() => _obscurePassword = !_obscurePassword),
                  validator: (v) => Validators.required(v, 'Password'),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: AppTextLink(label: 'Forgot Password?', onTap: () {}),
                ),
                const SizedBox(height: 24),
                AppButton(
                  label: 'Sign In',
                  icon: Icons.arrow_forward,
                  onPressed: _signIn,
                ),
                const SizedBox(height: 28),
                const SectionDivider(label: 'QUICK LOGIN'),
                const SizedBox(height: 20),
                SecondaryButton(
                  label: 'Biometric Sign In',
                  icon: Icons.fingerprint,
                  onPressed: () {},
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton(
                        label: 'Google',
                        icon: Icons.g_mobiledata,
                        onPressed: () {},
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SecondaryButton(
                        label: 'Apple',
                        icon: Icons.apple,
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don\'t have an account? ',
                      style: TextStyle(fontSize: 15, color: AppTheme.textSecondary),
                    ),
                    AppTextLink(label: 'Create Account', onTap: () {
                      Navigator.of(context).pushReplacementNamed('/register');
                    }),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
