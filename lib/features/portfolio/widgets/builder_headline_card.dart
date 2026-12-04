import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class BuilderHeadlineCard extends StatelessWidget {
  final TextEditingController headlineCtrl;
  final int selectedCount;
  final int totalCount;

  const BuilderHeadlineCard({
    super.key,
    required this.headlineCtrl,
    required this.selectedCount,
    required this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : AppColors.primaryText;
    final mutedColor = isDark ? AppColors.darkMuted : AppColors.lightMuted;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Portfolio Headline',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: textColor,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkCardAlt
                      : AppColors.lightSoftBlue,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  '$selectedCount / $totalCount Selected',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Displayed right below your name on the PDF cover header.',
            style: TextStyle(fontSize: 12, color: mutedColor),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: headlineCtrl,
            style: TextStyle(fontSize: 13.5, color: textColor),
            decoration: InputDecoration(
              hintText: 'e.g., Aspiring Frontend Developer & UI Designer',
              hintStyle: TextStyle(fontSize: 13, color: mutedColor),
              filled: true,
              fillColor: isDark
                  ? AppColors.darkCardAlt
                  : const Color(0xFFF8FAFC),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
