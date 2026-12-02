import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class ProfileStatsRow extends StatelessWidget {
  final int experiences;
  final int projects;
  final int skills;

  const ProfileStatsRow({
    super.key,
    required this.experiences,
    required this.projects,
    required this.skills,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          _StatCol(value: '$experiences', label: 'Experiences'),
          _StatCol(value: '$projects', label: 'Projects'),
          _StatCol(value: '$skills', label: 'Skills'),
        ],
      ),
    );
  }
}

class _StatCol extends StatelessWidget {
  final String value;
  final String label;

  const _StatCol({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : AppColors.primaryText,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              color: isDark ? AppColors.darkMuted : AppColors.lightMuted,
            ),
          ),
        ],
      ),
    );
  }
}
