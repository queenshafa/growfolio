import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:growfolio/providers/growfolio_providers.dart';

import '../../core/models/growfolio_models.dart';
import '../../core/theme/app_theme.dart';

class ExperienceFormScreen extends ConsumerStatefulWidget {
  final ExperienceCategory initialCategory;

  const ExperienceFormScreen({super.key, required this.initialCategory});

  @override
  ConsumerState<ExperienceFormScreen> createState() =>
      _ExperienceFormScreenState();
}

class _ExperienceFormScreenState extends ConsumerState<ExperienceFormScreen> {
  late ExperienceCategory _category;
  final _titleCtrl = TextEditingController();
  final _orgCtrl = TextEditingController();
  final _roleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _techCtrl = TextEditingController();
  final _resultCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _category = widget.initialCategory;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _orgCtrl.dispose();
    _roleCtrl.dispose();
    _descCtrl.dispose();
    _techCtrl.dispose();
    _resultCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_titleCtrl.text.trim().isEmpty) return;

    final isProject = _category == ExperienceCategory.project;
    final item = ExperienceItem(
      id: 'item-${DateTime.now().millisecondsSinceEpoch}',
      title: _titleCtrl.text.trim(),
      category: _category,
      subType: isProject ? 'Mobile / Web App' : 'Competition & Activity',
      organization: _orgCtrl.text.trim().isEmpty
          ? 'Personal'
          : _orgCtrl.text.trim(),
      role: _roleCtrl.text.trim().isEmpty
          ? 'Contributor'
          : _roleCtrl.text.trim(),
      startDate: '2026-11',
      endDate: 'Present',
      description: _descCtrl.text.trim(),
      results: isProject ? '' : _resultCtrl.text.trim(),
      techStack: isProject
          ? _techCtrl.text
                .split(',')
                .map((e) => e.trim())
                .where((e) => e.isNotEmpty)
                .toList()
          : const [],
    );

    ref.read(growfolioProvider.notifier).addExperience(item);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isProject = _category == ExperienceCategory.project;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fieldBg = isDark ? AppColors.darkCard : AppColors.lightCard;

    return Scaffold(
      appBar: AppBar(
        title: Text(isProject ? 'New Project' : 'New Experience'),
        actions: [TextButton(onPressed: _submit, child: const Text('Save'))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SegmentedButton<ExperienceCategory>(
            segments: const [
              ButtonSegment(
                value: ExperienceCategory.experience,
                label: Text('Experience Form'),
              ),
              ButtonSegment(
                value: ExperienceCategory.project,
                label: Text('Project Form'),
              ),
            ],
            selected: {_category},
            onSelectionChanged: (v) => setState(() => _category = v.first),
          ),
          const SizedBox(height: 18),
          _Field(
            controller: _titleCtrl,
            label: isProject ? 'Project Name' : 'Experience Title',
            bg: fieldBg,
          ),
          _Field(
            controller: _orgCtrl,
            label: isProject
                ? 'Project Context / Client'
                : 'Organization / Event',
            bg: fieldBg,
          ),
          _Field(
            controller: _roleCtrl,
            label: isProject ? 'Your Role in Project' : 'Position / Role',
            bg: fieldBg,
          ),
          _Field(
            controller: _descCtrl,
            label: isProject
                ? 'Project Summary & Goal'
                : 'Activity Description',
            maxLines: 3,
            bg: fieldBg,
          ),
          if (isProject)
            _Field(
              controller: _techCtrl,
              label: 'Tech Stack (comma separated, e.g. Flutter, Riverpod)',
              bg: fieldBg,
            )
          else
            _Field(
              controller: _resultCtrl,
              label: 'Results & Recognition',
              bg: fieldBg,
            ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _submit,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              minimumSize: const Size.fromHeight(48),
              shape: const StadiumBorder(),
            ),
            child: Text(isProject ? 'Save Project' : 'Save Experience'),
          ),
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final Color bg;
  final int maxLines;

  const _Field({
    required this.controller,
    required this.label,
    required this.bg,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: bg,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
