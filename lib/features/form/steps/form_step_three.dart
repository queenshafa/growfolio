import 'package:flutter/material.dart';

import '../models/form_constants.dart';
import '../widgets/experience_form_widgets.dart';

class FormStepThree extends StatelessWidget {
  final bool isProject;
  final String selectedPlatform;
  final ValueChanged<String> onPlatformChanged;
  final TextEditingController linkLabelCtrl;
  final TextEditingController linkUrlCtrl;
  final List<FormLinkEntry> links;
  final VoidCallback onAddLink;
  final ValueChanged<int> onRemoveLink;
  final PickedAttachment? coverAttachment;
  final PickedAttachment? docAttachment;
  final PickedAttachment? certAttachment;
  final VoidCallback onPickCover;
  final VoidCallback onClearCover;
  final VoidCallback onPickDoc;
  final VoidCallback onClearDoc;
  final VoidCallback onPickCert;
  final VoidCallback onClearCert;
  final TextEditingController skillInputCtrl;
  final List<String> skills;
  final ValueChanged<String> onAddSkill;
  final ValueChanged<String> onRemoveSkill;
  final TextEditingController lessonsCtrl;
  final Color accentColor;
  final Color saveGreen;
  final Color fieldBg;
  final Color subtleInputBg;
  final Color borderColor;
  final Color textPrimary;

  const FormStepThree({
    super.key,
    required this.isProject,
    required this.selectedPlatform,
    required this.onPlatformChanged,
    required this.linkLabelCtrl,
    required this.linkUrlCtrl,
    required this.links,
    required this.onAddLink,
    required this.onRemoveLink,
    required this.coverAttachment,
    required this.docAttachment,
    required this.certAttachment,
    required this.onPickCover,
    required this.onClearCover,
    required this.onPickDoc,
    required this.onClearDoc,
    required this.onPickCert,
    required this.onClearCert,
    required this.skillInputCtrl,
    required this.skills,
    required this.onAddSkill,
    required this.onRemoveSkill,
    required this.lessonsCtrl,
    required this.accentColor,
    required this.saveGreen,
    required this.fieldBg,
    required this.subtleInputBg,
    required this.borderColor,
    required this.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    final linksWidget = FormLinksCard(
      isProject: isProject,
      selectedPlatform: selectedPlatform,
      onPlatformChanged: onPlatformChanged,
      labelCtrl: linkLabelCtrl,
      urlCtrl: linkUrlCtrl,
      links: links,
      onAddLink: onAddLink,
      onRemoveLink: onRemoveLink,
      accentColor: accentColor,
      cardBg: fieldBg,
      inputBg: subtleInputBg,
      borderColor: borderColor,
      textColor: textPrimary,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FormSectionHeader(
          title: isProject
              ? 'Cover Image, Links & Reflection'
              : 'Cover Image, Proof & Skills',
          subtitle: 'Uploaded photos or certificates automatically appear as the cover image on your Journey & Category cards.',
          textColor: textPrimary,
        ),
        if (isProject) ...[
          linksWidget,
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FormUploadTile(
                  icon: Icons.image_outlined,
                  iconColor: accentColor,
                  title: 'Cover / Shots',
                  fileName: coverAttachment?.name,
                  cardBg: fieldBg,
                  borderColor: borderColor,
                  textColor: textPrimary,
                  onTap: onPickCover,
                  onClear: onClearCover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FormUploadTile(
                  icon: Icons.description_outlined,
                  iconColor: saveGreen,
                  title: 'Project Brief',
                  fileName: docAttachment?.name,
                  cardBg: fieldBg,
                  borderColor: borderColor,
                  textColor: textPrimary,
                  onTap: onPickDoc,
                  onClear: onClearDoc,
                ),
              ),
            ],
          ),
        ] else ...[
          Row(
            children: [
              Expanded(
                child: FormUploadTile(
                  icon: Icons.workspace_premium_outlined,
                  iconColor: const Color(0xFFD97706),
                  title: 'Certificate',
                  fileName: certAttachment?.name,
                  cardBg: fieldBg,
                  borderColor: borderColor,
                  textColor: textPrimary,
                  onTap: onPickCert,
                  onClear: onClearCert,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FormUploadTile(
                  icon: Icons.image_outlined,
                  iconColor: accentColor,
                  title: 'Cover Photo',
                  fileName: coverAttachment?.name,
                  cardBg: fieldBg,
                  borderColor: borderColor,
                  textColor: textPrimary,
                  onTap: onPickCover,
                  onClear: onClearCover,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FormUploadTile(
                  icon: Icons.description_outlined,
                  iconColor: saveGreen,
                  title: 'Document',
                  fileName: docAttachment?.name,
                  cardBg: fieldBg,
                  borderColor: borderColor,
                  textColor: textPrimary,
                  onTap: onPickDoc,
                  onClear: onClearDoc,
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 18),
        FormTagSelector(
          label: isProject ? 'Skills Applied' : 'Skills Practiced',
          hint: 'Type a skill and tap Add',
          controller: skillInputCtrl,
          selectedTags: skills,
          suggestedTags: isProject
              ? const <String>[]
              : FormConstants.experienceSkillSuggestions,
          accentColor: accentColor,
          fieldBg: fieldBg,
          borderColor: borderColor,
          textColor: textPrimary,
          onAdd: onAddSkill,
          onRemove: onRemoveSkill,
        ),
        if (!isProject) ...[linksWidget, const SizedBox(height: 18)],
        FormLabeledField(
          label: isProject ? 'Key Takeaways' : 'Lessons Learned',
          controller: lessonsCtrl,
          hint: isProject
              ? 'What technical or design insight stood out while building this?'
              : 'What did this experience teach you?',
          maxLines: 3,
          showResizeHandle: true,
          fieldBg: fieldBg,
          borderColor: borderColor,
          textColor: textPrimary,
        ),
      ],
    );
  }
}
