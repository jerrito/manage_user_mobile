import 'package:flutter/material.dart';

import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/validation/validators.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/profile_avatar.dart';
import '../../../../shared/widgets/settings_list_tile.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController(text: 'Jane Cooper');
  final _emailController = TextEditingController(
    text: 'jane.cooper@example.com',
  );
  final _phoneController = TextEditingController(text: '+1 (555) 000-1234');
  final _bioController = TextEditingController(
    text:
        'Product Designer based in Brooklyn. I love creating clean interfaces and complex systems.',
  );
  bool _twoFactorEnabled = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    if (_formKey.currentState?.validate() ?? false) {
      // TODO: Integrate with profile bloc
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () => Navigator.of(context).pop(),
        ),
        leadingWidth: 48,
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _saveChanges,
            child: const Text(
              'Done',
              style: TextStyle(
                color: AppTheme.primaryBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 16),
                ProfileAvatar(
                  fallbackText: 'Jane Cooper',
                  onEditTap: () {
                    // TODO: Pick image
                  },
                ),
                const SizedBox(height: 12),
                const Text(
                  'Jane Cooper',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'jane.cooper@example.com',
                  style: TextStyle(fontSize: 15, color: AppTheme.textSecondary),
                ),
                const SizedBox(height: 28),
                AppTextField(
                  label: 'FULL NAME',
                  controller: _fullNameController,
                  validator: Validators.fullName,
                ),
                const SizedBox(height: 20),
                AppTextField(
                  label: 'EMAIL ADDRESS',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                ),
                const SizedBox(height: 20),
                AppTextField(
                  label: 'PHONE NUMBER',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  validator: Validators.phone,
                ),
                const SizedBox(height: 20),
                AppTextField(
                  label: 'BIO',
                  controller: _bioController,
                  placeholder: 'Tell us about yourself',
                  maxLines: 4,
                  validator: (v) => Validators.bio(v),
                ),
                const SizedBox(height: 28),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'SECURITY',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SettingsListTile(
                  icon: Icons.lock_outline,
                  title: 'Change Password',
                  onTap: () {},
                ),
                SettingsListTile(
                  icon: Icons.shield_outlined,
                  title: 'Two-Factor Auth',
                  trailing: Switch(
                    value: _twoFactorEnabled,
                    onChanged: (v) => setState(() => _twoFactorEnabled = v),
                    activeTrackColor: AppTheme.primaryBlue,
                  ),
                  onTap: () =>
                      setState(() => _twoFactorEnabled = !_twoFactorEnabled),
                ),
                const SizedBox(height: 32),
                AppButton(label: 'Save Changes', onPressed: _saveChanges),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
