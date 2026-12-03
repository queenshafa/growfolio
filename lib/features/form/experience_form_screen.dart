import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:growfolio/providers/growfolio_providers.dart';

import '../../core/models/growfolio_models.dart';
import '../../core/storage/experience_storage.dart';
import '../../core/theme/app_theme.dart';
import 'models/form_constants.dart';
import 'services/form_media_picker.dart';
import 'steps/form_step_one.dart';
import 'steps/form_step_three.dart';
import 'steps/form_step_two.dart';
import 'widgets/experience_form_widgets.dart';

class ExperienceFormScreen extends ConsumerStatefulWidget {
  final ExperienceCategory initialCategory;

  const ExperienceFormScreen({super.key, required this.initialCategory});

  @override
  ConsumerState<ExperienceFormScreen> createState() =>
      _ExperienceFormScreenState();
}

class _ExperienceFormScreenState extends ConsumerState<ExperienceFormScreen> {
  static const Color _accentBlue = Color(0xFF7FA6CE);
  static const Color _saveGreen = Color(0xFF2E9E6B);

  final _mediaPicker = FormMediaPicker();
  ExperienceCategory _category = ExperienceCategory.project;
  int _currentStep = 0;
  bool _isSaving = false;

  final _titleCtrl = TextEditingController();
  String _selectedSubType = FormConstants.projectTypes.first;
  final _orgCtrl = TextEditingController();
  DateTime _startDate = DateTime(2026, 10);
  DateTime _endDate = DateTime(2026, 11);
  bool _isOngoing = false;

  final _roleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _contributionCtrl = TextEditingController();
  final _resultCtrl = TextEditingController();
  final _techInputCtrl = TextEditingController();
  final List<String> _techStack = [];

  String _selectedPlatform = 'GitHub';
  final _linkLabelCtrl = TextEditingController();
  final _linkUrlCtrl = TextEditingController();
  final List<FormLinkEntry> _links = [];
  final _skillInputCtrl = TextEditingController();
  final List<String> _skills = [];
  final _lessonsCtrl = TextEditingController();

  PickedAttachment? _coverAttachment;
  PickedAttachment? _docAttachment;
  PickedAttachment? _certAttachment;

  @override
  void initState() {
    super.initState();
    _category = widget.initialCategory;
    _resetDefaults(_category);
  }

  void _resetDefaults(ExperienceCategory cat) {
    final isProject = cat == ExperienceCategory.project;
    _selectedSubType = isProject
        ? FormConstants.projectTypes.first
        : FormConstants.activityFocusOptions.first;
    _orgCtrl.text = isProject ? 'Personal Project' : '';
  }

  @override
  void dispose() {
    for (final c in [
      _titleCtrl,
      _orgCtrl,
      _roleCtrl,
      _descCtrl,
      _contributionCtrl,
      _resultCtrl,
      _techInputCtrl,
      _linkLabelCtrl,
      _linkUrlCtrl,
      _skillInputCtrl,
      _lessonsCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate(bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _startDate : _endDate,
      firstDate: DateTime(2018),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => isStart ? _startDate = picked : _endDate = picked);
    }
  }

  void _addTag(List<String> list, TextEditingController ctrl, String raw) {
    final clean = raw.trim();
    if (clean.isNotEmpty &&
        !list.any((e) => e.toLowerCase() == clean.toLowerCase())) {
      setState(() => list.add(clean));
    }
    ctrl.clear();
  }

  Future<void> _submit() async {
    if (_isSaving) return;
    FocusManager.instance.primaryFocus?.unfocus();
    final isProject = _category == ExperienceCategory.project;

    if (_titleCtrl.text.trim().isEmpty) {
      setState(() => _currentStep = 0);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isProject
                ? 'Please enter Project Name first.'
                : 'Please enter Experience Title first.',
          ),
        ),
      );
      return;
    }

    final totalAttachments =
        _links.length +
        (_coverAttachment != null ? 1 + _coverAttachment!.extraCount : 0) +
        (_docAttachment != null ? 1 : 0) +
        (_certAttachment != null ? 1 : 0);

    final coverUrl =
        _coverAttachment?.path ??
        ((_certAttachment?.isImage ?? false) ? _certAttachment?.path : null);

    final item = ExperienceItem(
      id: 'item-${DateTime.now().millisecondsSinceEpoch}',
      title: _titleCtrl.text.trim(),
      category: _category,
      subType: _selectedSubType,
      organization: _orgCtrl.text.trim().isEmpty
          ? (isProject ? 'Personal Project' : 'Independent')
          : _orgCtrl.text.trim(),
      role: _roleCtrl.text.trim().isEmpty
          ? 'Contributor'
          : _roleCtrl.text.trim(),
      startDate: FormConstants.formatStorageDate(_startDate),
      endDate: _isOngoing
          ? 'Present'
          : FormConstants.formatStorageDate(_endDate),
      description: _descCtrl.text.trim(),
      contribution: _contributionCtrl.text.trim(),
      results: _resultCtrl.text.trim(),
      skills: List<String>.from(_skills),
      techStack: isProject ? List<String>.from(_techStack) : const [],
      lessonsLearned: _lessonsCtrl.text.trim(),
      coverImageUrl: coverUrl,
      attachmentCount: totalAttachments,
    );

    final notifier = ref.read(growfolioProvider.notifier);
    setState(() => _isSaving = true);
    try {
      await notifier.addExperience(item);
      if (!mounted) return;
      Navigator.of(context).pop();
    } on ExperienceStorageException catch (error) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isProject = _category == ExperienceCategory.project;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surfaceBg = isDark ? AppColors.darkCard : Colors.white;
    final bodyBg = isDark ? const Color(0xFF0F172A) : const Color(0xFFF4F6F9);
    final subtleBg = isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC);
    final borderColor = isDark ? Colors.white12 : const Color(0xFFE2E8F0);
    final textPrimary = isDark ? Colors.white : const Color(0xFF1E293B);

    final steps = isProject
        ? const ['1. Project', '2. Build & Stack', '3. Media & Links']
        : const ['1. Activity', '2. Role & Impact', '3. Cover & Growth'];

    return Scaffold(
      backgroundColor: bodyBg,
      appBar: AppBar(
        backgroundColor: surfaceBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          isProject ? 'New Project' : 'New Experience',
          style: TextStyle(
            color: textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: FilledButton(
                onPressed: _isSaving ? null : _submit,
                style: FilledButton.styleFrom(
                  backgroundColor: _accentBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  minimumSize: const Size(0, 36),
                  shape: const StadiumBorder(),
                ),
                child: _isSaving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Save',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
            decoration: BoxDecoration(
              color: surfaceBg,
              border: Border(bottom: BorderSide(color: borderColor)),
            ),
            child: Column(
              children: [
                FormCategoryToggle(
                  selected: _category,
                  accentColor: _accentBlue,
                  isDark: isDark,
                  onChanged: (val) {
                    if (val == _category) return;
                    setState(() {
                      _category = val;
                      _currentStep = 0;
                      _resetDefaults(val);
                    });
                  },
                ),
                const SizedBox(height: 12),
                FormStepBar(
                  steps: steps,
                  currentIndex: _currentStep,
                  isDark: isDark,
                  onStepTapped: (i) => setState(() => _currentStep = i),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
              child: _currentStep == 0
                  ? FormStepOne(
                      isProject: isProject,
                      titleCtrl: _titleCtrl,
                      selectedSubType: _selectedSubType,
                      onSubTypeChanged: (v) =>
                          setState(() => _selectedSubType = v),
                      orgCtrl: _orgCtrl,
                      startDate: _startDate,
                      endDate: _endDate,
                      isOngoing: _isOngoing,
                      onOngoingChanged: (v) => setState(() => _isOngoing = v),
                      onPickStart: () => _pickDate(true),
                      onPickEnd: () => _pickDate(false),
                      accentColor: _accentBlue,
                      fieldBg: surfaceBg,
                      borderColor: borderColor,
                      textPrimary: textPrimary,
                    )
                  : _currentStep == 1
                  ? FormStepTwo(
                      isProject: isProject,
                      roleCtrl: _roleCtrl,
                      descCtrl: _descCtrl,
                      contributionCtrl: _contributionCtrl,
                      resultCtrl: _resultCtrl,
                      techInputCtrl: _techInputCtrl,
                      techStack: _techStack,
                      onAddTech: (v) => _addTag(_techStack, _techInputCtrl, v),
                      onRemoveTech: (t) => setState(() => _techStack.remove(t)),
                      accentColor: _accentBlue,
                      fieldBg: surfaceBg,
                      borderColor: borderColor,
                      textPrimary: textPrimary,
                    )
                  : FormStepThree(
                      isProject: isProject,
                      selectedPlatform: _selectedPlatform,
                      onPlatformChanged: (v) =>
                          setState(() => _selectedPlatform = v),
                      linkLabelCtrl: _linkLabelCtrl,
                      linkUrlCtrl: _linkUrlCtrl,
                      links: _links,
                      onAddLink: () {
                        if (_linkUrlCtrl.text.trim().isEmpty) return;
                        setState(() {
                          _links.add(
                            FormLinkEntry(
                              platform: _selectedPlatform,
                              label: _linkLabelCtrl.text.trim(),
                              url: _linkUrlCtrl.text.trim(),
                            ),
                          );
                          _linkLabelCtrl.clear();
                          _linkUrlCtrl.clear();
                        });
                      },
                      onRemoveLink: (i) => setState(() => _links.removeAt(i)),
                      coverAttachment: _coverAttachment,
                      docAttachment: _docAttachment,
                      certAttachment: _certAttachment,
                      onPickCover: () async {
                        final res = await _mediaPicker.pickCoverFromGallery(
                          allowMultiple: isProject,
                        );
                        if (res != null) {
                          setState(() => _coverAttachment = res);
                        }
                      },
                      onClearCover: () =>
                          setState(() => _coverAttachment = null),
                      onPickDoc: () async {
                        final res = await _mediaPicker.pickDocumentFromFiles(
                          isCertificate: false,
                        );
                        if (res != null) {
                          setState(() => _docAttachment = res);
                        }
                      },
                      onClearDoc: () => setState(() => _docAttachment = null),
                      onPickCert: () async {
                        final res = await _mediaPicker.pickCertificate(
                          context,
                          _accentBlue,
                        );
                        if (res != null) {
                          setState(() => _certAttachment = res);
                        }
                      },
                      onClearCert: () => setState(() => _certAttachment = null),
                      skillInputCtrl: _skillInputCtrl,
                      skills: _skills,
                      onAddSkill: (v) => _addTag(_skills, _skillInputCtrl, v),
                      onRemoveSkill: (t) => setState(() => _skills.remove(t)),
                      lessonsCtrl: _lessonsCtrl,
                      accentColor: _accentBlue,
                      saveGreen: _saveGreen,
                      fieldBg: surfaceBg,
                      subtleInputBg: subtleBg,
                      borderColor: borderColor,
                      textPrimary: textPrimary,
                    ),
            ),
          ),
          _buildBottomBar(isProject, surfaceBg, borderColor, textPrimary),
        ],
      ),
    );
  }

  Widget _buildBottomBar(
    bool isProject,
    Color surfaceBg,
    Color borderColor,
    Color textPrimary,
  ) {
    final nextText = _currentStep == 0
        ? (isProject ? 'Next: Build & Stack' : 'Next: Role & Impact')
        : _currentStep == 1
        ? (isProject ? 'Next: Media & Links' : 'Next: Cover & Growth')
        : (isProject ? 'Save Project' : 'Save Experience');

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      decoration: BoxDecoration(
        color: surfaceBg,
        border: Border(top: BorderSide(color: borderColor)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                foregroundColor: textPrimary,
                side: BorderSide(color: borderColor),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                shape: const StadiumBorder(),
              ),
              child: const Text(
                'Cancel',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: _isSaving
                    ? null
                    : () => _currentStep < 2
                          ? setState(() => _currentStep++)
                          : _submit(),
                icon: _isSaving
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : _currentStep == 2
                    ? const Icon(Icons.check_rounded, size: 18)
                    : const SizedBox.shrink(),
                label: Text(
                  _isSaving ? 'Saving...' : nextText,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: _currentStep == 2 ? _saveGreen : _accentBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: const StadiumBorder(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
