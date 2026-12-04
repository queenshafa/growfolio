import 'package:flutter/material.dart';

import '../../../core/models/growfolio_models.dart';

class PdfDocumentSheet extends StatelessWidget {
  final StudentProfile profile;
  final PortfolioConfig portfolio;
  final List<ExperienceItem> selectedItems;

  const PdfDocumentSheet({
    super.key,
    required this.profile,
    required this.portfolio,
    required this.selectedItems,
  });

  static const Color _ink = Color(0xFF1E293B);
  static const Color _muted = Color(0xFF64748B);
  static const Color _accent = Color(0xFF5B85B5);

  @override
  Widget build(BuildContext context) {
    final allSkills = <String>{
      ...profile.skills,
      for (final item in selectedItems) ...item.skills,
      for (final item in selectedItems) ...item.techStack,
    }.toList();

    final projects = selectedItems
        .where(
          (e) =>
              e.category == ExperienceCategory.project || e.results.isNotEmpty,
        )
        .toList();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            profile.fullName,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: _ink,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            portfolio.headline,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: _accent,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${profile.schoolName} · ${profile.grade} · ${profile.email}',
            style: const TextStyle(fontSize: 10.5, color: _muted),
          ),
          const SizedBox(height: 8),
          Text(
            profile.bio,
            style: const TextStyle(fontSize: 11, height: 1.4, color: _ink),
          ),
          const Divider(height: 24, color: Color(0xFFE2E8F0)),

          // Skills
          _sectionTitle('SKILLS'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: allSkills
                .map(
                  (s) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      s,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: _ink,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 18),

          // Selected Experiences
          _sectionTitle('SELECTED EXPERIENCES'),
          const SizedBox(height: 8),
          ...selectedItems.map((item) => _experienceBlock(item)),

          if (projects.isNotEmpty) ...[
            const SizedBox(height: 8),
            _sectionTitle('PROJECTS & ACHIEVEMENTS'),
            const SizedBox(height: 8),
            ...projects.map((p) => _projectBlock(p)),
          ],

          const SizedBox(height: 10),
          _sectionTitle('EDUCATION'),
          const SizedBox(height: 6),
          Text(
            profile.schoolName,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: _ink,
            ),
          ),
          Text(
            '${profile.educationLevel} · ${profile.grade}',
            style: const TextStyle(fontSize: 10.5, color: _muted),
          ),

          const Divider(height: 24, color: Color(0xFFE2E8F0)),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Prepared with Growfolio',
                style: TextStyle(fontSize: 9.5, color: _muted),
              ),
              Text(
                'A4 Portfolio Preview',
                style: TextStyle(fontSize: 9.5, color: _muted),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.1,
        color: _accent,
      ),
    );
  }

  Widget _experienceBlock(ExperienceItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: _ink,
                  ),
                ),
              ),
              Text(
                '${item.startDate} - ${item.endDate}',
                style: const TextStyle(fontSize: 10, color: _muted),
              ),
            ],
          ),
          Text(
            '${item.role} · ${item.organization} · ${item.subType}',
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
              color: _muted,
            ),
          ),
          if (item.description.isNotEmpty) ...[
            const SizedBox(height: 3),
            Text(
              item.description,
              style: const TextStyle(fontSize: 10.5, height: 1.35, color: _ink),
            ),
          ],
          if (item.results.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              'Outcome: ${item.results}',
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: _ink,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _projectBlock(ExperienceItem item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: _ink,
            ),
          ),
          if (item.results.isNotEmpty || item.description.isNotEmpty)
            Text(
              item.results.isNotEmpty ? item.results : item.description,
              style: const TextStyle(fontSize: 10.5, color: _muted),
            ),
        ],
      ),
    );
  }
}
