import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Circular profile image with edit button overlay.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    this.imageUrl,
    this.fallbackText,
    this.onEditTap,
    this.size = 100,
  });

  final String? imageUrl;
  final String? fallbackText;
  final VoidCallback? onEditTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size + 32,
      height: size + 32,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircleAvatar(
            radius: size / 2,
            backgroundColor: AppTheme.inputBackground,
            backgroundImage: imageUrl != null && imageUrl!.isNotEmpty
                ? NetworkImage(imageUrl!)
                : null,
            child: imageUrl == null || imageUrl!.isEmpty
                ? Text(
                    (fallbackText ?? '?').substring(0, 1).toUpperCase(),
                    style: TextStyle(
                      fontSize: size / 2,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textSecondary,
                    ),
                  )
                : null,
          ),
          if (onEditTap != null)
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: onEditTap,
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0E7FF),
                    shape: BoxShape.circle,
                    border: Border.all(color: AppTheme.white, width: 2),
                  ),
                  child: const Icon(Icons.edit, size: 18, color: AppTheme.primaryBlue),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
