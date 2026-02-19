import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Reusable auth header with icon, title, and optional subtitle.
class AuthHeader extends StatelessWidget {
  const AuthHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.icon = Icons.shield,
    this.iconBackgroundColor,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final Color? iconBackgroundColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: iconBackgroundColor ?? AppTheme.primaryBlue,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, size: 36, color: AppTheme.white),
        ),
        const SizedBox(height: 20),
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
          textAlign: TextAlign.center,
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle!,
            style: const TextStyle(
              fontSize: 15,
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
