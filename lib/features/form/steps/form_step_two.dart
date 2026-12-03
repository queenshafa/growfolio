import 'package:flutter/material.dart';

import '../models/form_constants.dart';
import '../widgets/experience_form_widgets.dart';

class FormStepTwo extends StatelessWidget {
  final bool isProject;
  final TextEditingController roleCtrl;
  final TextEditingController descCtrl;
  final TextEditingController contributionCtrl;
  final TextEditingController resultCtrl;
  final TextEditingController techInputCtrl;
  final List<String> techStack;
  final ValueChanged<String> onAddTech;
  final ValueChanged<String> onRemoveTech;
  final Color accentColor;
  final Color fieldBg;
  final Color borderColor;
  final Color textPrimary;

  const FormStepTwo({
    super.key,
    required this.isProject,
    required this.roleCtrl,
    required this.descCtrl,
    required this.contributionCtrl,
    required this.resultCtrl,
    required this.techInputCtrl,
    required this.techStack,
    required this.onAddTech,
    required this.onRemoveTech,
    required this.accentColor,
    required this.fieldBg,
    required this.borderColor,
    required this.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isProject)
          FormSectionHeader(
            title: 'Role & Impact',
            subtitle: 'Explain your role, contributions, and achievements.',
            textColor: textPrimary,
          ),
        FormLabeledField(
          label: isProject ? 'Your Role in Project' : 'Role / Position',
          isRequired: true,
          controller: roleCtrl,
          hint: isProject
              ? 'e.g., Frontend Developer, UI Designer'
              : 'e.g., Public Relations Staff, Volunteer Tutor',
          fieldBg: fieldBg,
          borderColor: borderColor,
          textColor: textPrimary,
        ),
        FormLabeledField(
          label: isProject ? 'Project Summary & Goal' : 'Activity Description',
          isRequired: true,
          controller: descCtrl,
          hint: isProject
              ? 'What problem does this project solve and who is it for?'
              : 'What was this event, competition, or organization about?',
          maxLines: 3,
          showResizeHandle: true,
          fieldBg: fieldBg,
          borderColor: borderColor,
          textColor: textPrimary,
        ),
        FormLabeledField(
          label: isProject
              ? 'Key Implementation & Features'
              : 'Your Contribution',
          controller: contributionCtrl,
          hint: isProject
              ? 'What core features, architecture, or designs did you build?'
              : 'What responsibilities, initiatives, or deliverables did you lead?',
          maxLines: 3,
          showResizeHandle: true,
          fieldBg: fieldBg,
          borderColor: borderColor,
          textColor: textPrimary,
        ),
        if (isProject)
          FormTagSelector(
            label: 'Tech Stack & Tools',
            hint: 'e.g., React, Figma, Python',
            controller: techInputCtrl,
            selectedTags: techStack,
            suggestedTags: FormConstants.techSuggestions,
            accentColor: accentColor,
            fieldBg: fieldBg,
            borderColor: borderColor,
            textColor: textPrimary,
            onAdd: onAddTech,
            onRemove: onRemoveTech,
          ),
        FormLabeledField(
          label: isProject
              ? 'Outcome / Impact Metrics'
              : 'Results & Recognition',
          controller: resultCtrl,
          hint: isProject
              ? 'e.g., 500+ active users, 40% faster load time'
              : 'e.g., 2nd Place Winner, Certificate of Distinction',
          maxLines: 2,
          showResizeHandle: true,
          fieldBg: fieldBg,
          borderColor: borderColor,
          textColor: textPrimary,
        ),
      ],
    );
  }
}
