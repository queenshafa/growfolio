import 'package:flutter/material.dart';

import '../../../core/models/growfolio_models.dart';
import '../../../core/theme/app_theme.dart';

class HomeTopBar extends StatelessWidget {
  final StudentProfile profile;
  final ThemeMode themeMode;
  final VoidCallback onTapProfile;
  final VoidCallback onToggleTheme;

  const HomeTopBar({
    super.key,
    required this.profile,
    required this.themeMode,
    required this.onTapProfile,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = themeMode == ThemeMode.dark;
    final firstName = profile.fullName.split(' ').first;
    final iconBg = isDark ? AppColors.darkCard : AppColors.lightCard;
    final textColor = isDark ? Colors.white : AppColors.primaryText;

    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: onTapProfile,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(profile.avatarUrl),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    'Howdy, $firstName!',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        IconButton(
          onPressed: onToggleTheme,
          style: IconButton.styleFrom(backgroundColor: iconBg),
          icon: Icon(
            isDark ? Icons.wb_sunny_rounded : Icons.nightlight_round,
            size: 18,
            color: isDark ? AppColors.gold : textColor,
          ),
        ),
      ],
    );
  }
}
