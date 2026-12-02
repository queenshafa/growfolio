import 'package:flutter/material.dart';

import '../../../core/models/growfolio_models.dart';
import '../../../core/theme/app_theme.dart';

class AddChooserSheet extends StatelessWidget {
  final ValueChanged<ExperienceCategory> onSelect;

  const AddChooserSheet({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pillBg = isDark ? AppColors.darkCard : Colors.white;
    final textColor = isDark ? Colors.white : AppColors.primaryText;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 34),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: _ChooserButton(
                  icon: Icons.emoji_events_outlined,
                  iconColor: const Color(0xFFD98200),
                  label: 'Experience',
                  bg: pillBg,
                  textColor: textColor,
                  onTap: () => onSelect(ExperienceCategory.experience),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ChooserButton(
                  icon: Icons.layers_outlined,
                  iconColor: AppColors.primaryDark,
                  label: 'Project',
                  bg: pillBg,
                  textColor: textColor,
                  onTap: () => onSelect(ExperienceCategory.project),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: pillBg, shape: BoxShape.circle),
              child: Icon(Icons.close_rounded, color: textColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChooserButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final Color bg;
  final Color textColor;
  final VoidCallback onTap;

  const _ChooserButton({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.bg,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: iconColor),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(fontWeight: FontWeight.w600, color: textColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
