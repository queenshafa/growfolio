import 'package:flutter/material.dart';

import '../../../core/models/growfolio_models.dart';
import '../../../core/theme/app_theme.dart';

class EditEntrySheet extends StatefulWidget {
  final ExperienceItem item;
  final ValueChanged<ExperienceItem> onSave;

  const EditEntrySheet({super.key, required this.item, required this.onSave});

  @override
  State<EditEntrySheet> createState() => _EditEntrySheetState();
}

class _EditEntrySheetState extends State<EditEntrySheet> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _roleCtrl;
  late final TextEditingController _orgCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _resultCtrl;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.item.title);
    _roleCtrl = TextEditingController(text: widget.item.role);
    _orgCtrl = TextEditingController(text: widget.item.organization);
    _descCtrl = TextEditingController(text: widget.item.description);
    _resultCtrl = TextEditingController(text: widget.item.results);
  }

  @override
  void dispose() {
    for (final c in [_titleCtrl, _roleCtrl, _orgCtrl, _descCtrl, _resultCtrl]) {
      c.dispose();
    }
    super.dispose();
  }

  void _handleSave() {
    if (_titleCtrl.text.trim().isEmpty) return;
    final updated = ExperienceItem(
      id: widget.item.id,
      title: _titleCtrl.text.trim(),
      category: widget.item.category,
      subType: widget.item.subType,
      organization: _orgCtrl.text.trim(),
      role: _roleCtrl.text.trim(),
      startDate: widget.item.startDate,
      endDate: widget.item.endDate,
      description: _descCtrl.text.trim(),
      contribution: widget.item.contribution,
      results: _resultCtrl.text.trim(),
      skills: widget.item.skills,
      techStack: widget.item.techStack,
      lessonsLearned: widget.item.lessonsLearned,
      coverImageUrl: widget.item.coverImageUrl,
      attachmentCount: widget.item.attachmentCount,
    );
    widget.onSave(updated);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : AppColors.primaryText;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Edit Entry Details',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, color: textColor),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _field('Title', _titleCtrl, isDark, textColor),
            _field('Role / Position', _roleCtrl, isDark, textColor),
            _field('Organization / Context', _orgCtrl, isDark, textColor),
            _field('Description', _descCtrl, isDark, textColor, maxLines: 3),
            _field(
              'Outcome / Results',
              _resultCtrl,
              isDark,
              textColor,
              maxLines: 2,
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _handleSave,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Save Changes',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController ctrl,
    bool isDark,
    Color textColor, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: ctrl,
            maxLines: maxLines,
            style: TextStyle(fontSize: 13.5, color: textColor),
            decoration: InputDecoration(
              filled: true,
              fillColor: isDark
                  ? AppColors.darkCardAlt
                  : const Color(0xFFF8FAFC),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 11,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
