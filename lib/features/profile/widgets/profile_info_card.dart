import 'package:flutter/material.dart';

import '../../../core/models/growfolio_models.dart';
import '../../../core/theme/app_theme.dart';

class ProfileInfoCard extends StatelessWidget {
  final StudentProfile profile;

  const ProfileInfoCard({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? AppColors.darkCard : AppColors.lightCard;
    final divider = isDark ? AppColors.darkDivider : AppColors.lightDivider;
    final textColor = isDark ? Colors.white : AppColors.primaryText;
    final muted = isDark ? AppColors.darkMuted : AppColors.lightMuted;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InfoBlock(
            title: 'About Me',
            content: profile.bio,
            textColor: textColor,
            mutedColor: muted,
          ),
          Divider(color: divider, height: 1),
          _InfoBlock(
            title: 'Interests',
            content: profile.interests.join('  ·  '),
            textColor: textColor,
            mutedColor: muted,
          ),
          Divider(color: divider, height: 1),
          _InfoBlock(
            title: 'Skills',
            content: profile.skills.join('  ·  '),
            textColor: textColor,
            mutedColor: muted,
          ),
          Divider(color: divider, height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Academic Info',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: muted,
                  ),
                ),
                const SizedBox(height: 10),
                _KeyValRow(
                  label: 'School',
                  value: profile.schoolName,
                  muted: muted,
                  text: textColor,
                ),
                const SizedBox(height: 8),
                _KeyValRow(
                  label: 'Education',
                  value: '${profile.educationLevel} · ${profile.grade}',
                  muted: muted,
                  text: textColor,
                ),
                const SizedBox(height: 8),
                _KeyValRow(
                  label: 'Email',
                  value: profile.email,
                  muted: muted,
                  text: textColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  final String title;
  final String content;
  final Color textColor;
  final Color mutedColor;

  const _InfoBlock({
    required this.title,
    required this.content,
    required this.textColor,
    required this.mutedColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: mutedColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            content,
            style: TextStyle(fontSize: 13.5, height: 1.5, color: textColor),
          ),
        ],
      ),
    );
  }
}

class _KeyValRow extends StatelessWidget {
  final String label;
  final String value;
  final Color muted;
  final Color text;

  const _KeyValRow({
    required this.label,
    required this.value,
    required this.muted,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 13, color: muted)),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: text,
            ),
          ),
        ),
      ],
    );
  }
}
