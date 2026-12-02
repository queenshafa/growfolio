import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class ProfileSettingsCard extends StatelessWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onEditProfile;
  final VoidCallback onOpenSettings;
  final VoidCallback onLogout;

  const ProfileSettingsCard({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
    required this.onEditProfile,
    required this.onOpenSettings,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = themeMode == ThemeMode.dark;
    final cardBg = isDark ? AppColors.darkCard : AppColors.lightCard;
    final textColor = isDark ? Colors.white : AppColors.primaryText;

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          _MenuRow(
            icon: Icons.edit_outlined,
            iconBg: isDark ? const Color(0xFF1D2D42) : const Color(0xFFE3F0FC),
            iconColor: isDark ? AppColors.primary : AppColors.primaryDark,
            label: 'Edit Profile',
            textColor: textColor,
            onTap: onEditProfile,
          ),
          _MenuRow(
            icon: isDark ? Icons.nightlight_round : Icons.wb_sunny_rounded,
            iconBg: isDark ? const Color(0xFF173229) : const Color(0xFFE5F6EE),
            iconColor: AppColors.success,
            label: isDark ? 'Dark Mode' : 'Light Mode',
            textColor: textColor,
            trailing: Switch(
              value: isDark,
              activeThumbColor: Colors.white,
              activeTrackColor: AppColors.primary,
              onChanged: (_) => onToggleTheme(),
            ),
            onTap: onToggleTheme,
          ),
          _MenuRow(
            icon: Icons.settings_outlined,
            iconBg: isDark ? const Color(0xFF362B16) : const Color(0xFFFFF3DB),
            iconColor: const Color(0xFFD98200),
            label: 'Account Settings',
            textColor: textColor,
            onTap: onOpenSettings,
          ),
          _MenuRow(
            icon: Icons.logout_rounded,
            iconBg: isDark ? const Color(0xFF3A1B20) : const Color(0xFFFDE8EA),
            iconColor: AppColors.danger,
            label: 'Logout',
            textColor: AppColors.danger,
            onTap: onLogout,
          ),
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final Color textColor;
  final Widget? trailing;
  final VoidCallback onTap;

  const _MenuRow({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.textColor,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, size: 18, color: iconColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
            ),
            trailing ??
                Icon(
                  Icons.chevron_right_rounded,
                  color: textColor.withValues(alpha: 0.45),
                ),
          ],
        ),
      ),
    );
  }
}
