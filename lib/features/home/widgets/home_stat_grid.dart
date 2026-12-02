import 'package:flutter/material.dart';

import '../../../core/models/growfolio_models.dart';
import '../../../core/theme/app_theme.dart';

class HomeStatGrid extends StatelessWidget {
  final int experiencesCount;
  final int projectsCount;
  final int certsCount;
  final ValueChanged<ExperienceCategory?> onFilter;

  const HomeStatGrid({
    super.key,
    required this.experiencesCount,
    required this.projectsCount,
    required this.certsCount,
    required this.onFilter,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatTile(
            value: '$experiencesCount',
            label: 'Experiences',
            onTap: () => onFilter(ExperienceCategory.experience),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatTile(
            value: '$projectsCount',
            label: 'Projects',
            onTap: () => onFilter(ExperienceCategory.project),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatTile(
            value: '$certsCount',
            label: 'Certificates',
            onTap: () => onFilter(null),
          ),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final String value;
  final String label;
  final VoidCallback onTap;

  const _StatTile({
    required this.value,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : AppColors.primaryText,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: isDark ? AppColors.darkMuted : AppColors.lightMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
