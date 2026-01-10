import 'package:flutter/material.dart';

class UserMenu extends StatelessWidget {
  const UserMenu({
    super.key,
    required this.onViewProfile,
    required this.onViewBookings,
    required this.onOpenSettings,
    required this.onLogout,
  });

  final VoidCallback onViewProfile;
  final VoidCallback onViewBookings;
  final VoidCallback onOpenSettings;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1E1E1E),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[700],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Quick actions',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                _UserMenuTile(
                  icon: Icons.person_outline,
                  label: 'Profile',
                  onTap: onViewProfile,
                ),
                _UserMenuTile(
                  icon: Icons.directions_car_outlined,
                  label: 'My Bookings',
                  onTap: onViewBookings,
                ),
                _UserMenuTile(
                  icon: Icons.settings_outlined,
                  label: 'Settings',
                  onTap: onOpenSettings,
                ),
                const Divider(height: 32),
                _UserMenuTile(
                  icon: Icons.logout,
                  label: 'Logout',
                  onTap: onLogout,
                  iconColor: Colors.redAccent,
                  textColor: Colors.redAccent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UserMenuTile extends StatelessWidget {
  const _UserMenuTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
    this.textColor,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: iconColor ?? Colors.white),
      ),
      title: Text(
        label,
        style: TextStyle(
          color: textColor ?? Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      onTap: onTap,
    );
  }
}
