import 'package:flutter/material.dart';

import '../../../core/models/growfolio_models.dart';
import '../../../core/theme/app_theme.dart';

class BuilderEntryTile extends StatelessWidget {
  final ExperienceItem item;
  final bool isSelected;
  final VoidCallback onToggle;
  final VoidCallback onEdit;

  const BuilderEntryTile({
    super.key,
    required this.item,
    required this.isSelected,
    required this.onToggle,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : AppColors.primaryText;
    final mutedColor = isDark ? AppColors.darkMuted : AppColors.lightMuted;

    return InkWell(
      onTap: onToggle,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : (isDark ? Colors.white12 : const Color(0xFFE2E8F0)),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: isSelected ? AppColors.primary : mutedColor,
              size: 22,
            ),
            const SizedBox(width: 12),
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
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${item.role} · ${item.organization}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: mutedColor),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${item.startDate} – ${item.endDate} · ${item.category.label}',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.primary.withOpacity(0.9),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onEdit,
              tooltip: 'Edit Entry',
              style: IconButton.styleFrom(
                backgroundColor: isDark
                    ? AppColors.darkCardAlt
                    : AppColors.lightSoftBlue,
              ),
              icon: Icon(
                Icons.edit_outlined,
                size: 17,
                color: isDark ? AppColors.primary : AppColors.primaryDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
