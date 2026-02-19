import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum NavItem { home, register, settings }

/// Bottom navigation bar for auth/settings flow.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final NavItem currentIndex;
  final ValueChanged<NavItem> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(top: BorderSide(color: AppTheme.borderColor)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_outlined,
                label: 'HOME',
                isSelected: currentIndex == NavItem.home,
                onTap: () => onTap(NavItem.home),
              ),
              _NavItem(
                icon: Icons.person_add_outlined,
                label: 'REGISTER',
                isSelected: currentIndex == NavItem.register,
                onTap: () => onTap(NavItem.register),
              ),
              _NavItem(
                icon: Icons.settings_outlined,
                label: 'SETTINGS',
                isSelected: currentIndex == NavItem.settings,
                onTap: () => onTap(NavItem.settings),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppTheme.primaryBlue : AppTheme.textMuted;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 26, color: color),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
