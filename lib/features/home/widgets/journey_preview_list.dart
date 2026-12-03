import 'package:flutter/material.dart';

import '../../../core/models/growfolio_models.dart';
import '../../../core/theme/app_theme.dart';
import '../../form/widgets/smart_cover_image.dart';

class JourneyPreviewList extends StatelessWidget {
  final List<ExperienceItem> items;
  final ExperienceCategory? selectedFilter;
  final ValueChanged<ExperienceCategory?> onSelectFilter;

  const JourneyPreviewList({
    super.key,
    required this.items,
    required this.selectedFilter,
    required this.onSelectFilter,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? Colors.white : AppColors.primaryText;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'My Journey',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: titleColor,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _CategoryChip(
              label: 'All',
              selected: selectedFilter == null,
              onTap: () => onSelectFilter(null),
            ),
            const SizedBox(width: 8),
            _CategoryChip(
              label: 'Experience',
              selected: selectedFilter == ExperienceCategory.experience,
              onTap: () => onSelectFilter(ExperienceCategory.experience),
            ),
            const SizedBox(width: 8),
            _CategoryChip(
              label: 'Project',
              selected: selectedFilter == ExperienceCategory.project,
              onTap: () => onSelectFilter(ExperienceCategory.project),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...items.map(
          (item) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.lightCard,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: titleColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${item.category.label} · ${item.role}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark
                              ? AppColors.darkMuted
                              : AppColors.lightMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                if (item.coverImageUrl != null) ...[
                  const SizedBox(width: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SmartCoverImage(
                      imageUrl: item.coverImageUrl!,
                      width: 68,
                      height: 52,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: selected
          ? AppColors.primary
          : (isDark ? AppColors.darkCard : const Color(0xFFF5F7FA)),
      borderRadius: BorderRadius.circular(99),
      child: InkWell(
        onTap: onTap,
        hoverColor: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(99),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: selected
                  ? Colors.white
                  : (isDark ? const Color(0xFF9AA8BC) : AppColors.lightMuted),
            ),
          ),
        ),
      ),
    );
  }
}
