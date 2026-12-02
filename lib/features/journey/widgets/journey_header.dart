import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class JourneyHeader extends StatelessWidget {
  final String title;
  final bool showBack;
  final ThemeMode themeMode;
  final bool searchOpen;
  final VoidCallback onBack;
  final VoidCallback onToggleTheme;
  final VoidCallback onToggleSearch;
  final ValueChanged<String> onQueryChanged;

  const JourneyHeader({
    super.key,
    required this.title,
    required this.showBack,
    required this.themeMode,
    required this.searchOpen,
    required this.onBack,
    required this.onToggleTheme,
    required this.onToggleSearch,
    required this.onQueryChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = themeMode == ThemeMode.dark;
    final btnBg = isDark ? AppColors.darkCard : AppColors.lightCard;
    final textColor = isDark ? Colors.white : AppColors.primaryText;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Column(
        children: [
          Row(
            children: [
              if (showBack) ...[
                IconButton(
                  onPressed: onBack,
                  style: IconButton.styleFrom(backgroundColor: btnBg),
                  icon: Icon(
                    Icons.arrow_back_rounded,
                    size: 18,
                    color: textColor,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
              ),
              IconButton(
                onPressed: onToggleTheme,
                style: IconButton.styleFrom(backgroundColor: btnBg),
                icon: Icon(
                  isDark ? Icons.wb_sunny_rounded : Icons.nightlight_round,
                  size: 18,
                  color: isDark ? AppColors.gold : textColor,
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                onPressed: onToggleSearch,
                style: IconButton.styleFrom(backgroundColor: btnBg),
                icon: Icon(Icons.search_rounded, size: 18, color: textColor),
              ),
            ],
          ),
          if (searchOpen) ...[
            const SizedBox(height: 10),
            TextField(
              onChanged: onQueryChanged,
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: const Icon(Icons.search_rounded, size: 18),
                filled: true,
                fillColor: btnBg,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
