import 'package:flutter/material.dart';

import '../../../core/models/growfolio_models.dart';
import '../../../core/theme/app_theme.dart';

class AnimatedProfileHeader extends StatelessWidget {
  final StudentProfile profile;
  final bool isCompact;
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenSettings;

  const AnimatedProfileHeader({
    super.key,
    required this.profile,
    required this.isCompact,
    required this.themeMode,
    required this.onToggleTheme,
    required this.onOpenSettings,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = themeMode == ThemeMode.dark;
    final topPad = MediaQuery.of(context).padding.top;
    final width = MediaQuery.of(context).size.width;
    const duration = Duration(milliseconds: 280);
    const curve = Curves.easeOutCubic;

    final avatarExpandedX = (width - 82) / 2;

    return SizedBox(
      height: topPad + 190,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Curved Blue Banner sliding upward smoothly when scrolled
          AnimatedPositioned(
            duration: duration,
            curve: curve,
            top: isCompact ? -84.0 : 0.0,
            left: 0,
            right: 0,
            height: topPad + 148,
            child: Container(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primaryDark, AppColors.primary],
                ),
              ),
            ),
          ),

          // Top Action Icons
          Positioned(
            top: topPad + 8,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AnimatedOpacity(
                  duration: duration,
                  opacity: isCompact ? 0 : 1,
                  child: IgnorePointer(
                    ignoring: isCompact,
                    child: _HeaderIconButton(
                      icon: isDark
                          ? Icons.wb_sunny_rounded
                          : Icons.nightlight_round,
                      iconColor: isDark ? AppColors.gold : Colors.white,
                      onTap: onToggleTheme,
                    ),
                  ),
                ),
                Row(
                  children: [
                    AnimatedOpacity(
                      duration: duration,
                      opacity: isCompact ? 1 : 0,
                      child: IgnorePointer(
                        ignoring: !isCompact,
                        child: _HeaderIconButton(
                          icon: isDark
                              ? Icons.wb_sunny_rounded
                              : Icons.nightlight_round,
                          iconColor: isDark ? AppColors.gold : Colors.white,
                          onTap: onToggleTheme,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _HeaderIconButton(
                      icon: Icons.settings_outlined,
                      iconColor: Colors.white,
                      onTap: onOpenSettings,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Name + Subtitle moving smoothly from Center to Left
          AnimatedPositioned(
            duration: duration,
            curve: curve,
            top: isCompact ? topPad + 12 : topPad + 36,
            left: isCompact ? 68 : 24,
            right: isCompact ? 104 : 24,
            child: Column(
              crossAxisAlignment: isCompact
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                Text(
                  profile.fullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: isCompact ? 17 : 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${profile.schoolName} · ${profile.grade}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: isCompact ? 11 : 12,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),

          // Avatar moving smoothly from Center to Left
          AnimatedPositioned(
            duration: duration,
            curve: curve,
            left: isCompact ? 18 : avatarExpandedX,
            top: isCompact ? topPad + 10 : topPad + 104,
            width: isCompact ? 42 : 82,
            height: isCompact ? 42 : 82,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark ? AppColors.darkBg : Colors.white,
                  width: isCompact ? 2 : 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.16),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.network(profile.avatarUrl, fit: BoxFit.cover),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _HeaderIconButton({
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.16),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18, color: iconColor),
      ),
    );
  }
}
