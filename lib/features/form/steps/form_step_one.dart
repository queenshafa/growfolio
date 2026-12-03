import 'package:flutter/material.dart';

import '../models/form_constants.dart';
import '../widgets/experience_form_widgets.dart';

class FormStepOne extends StatelessWidget {
  final bool isProject;
  final TextEditingController titleCtrl;
  final String selectedSubType;
  final ValueChanged<String> onSubTypeChanged;
  final TextEditingController orgCtrl;
  final DateTime startDate;
  final DateTime endDate;
  final bool isOngoing;
  final ValueChanged<bool> onOngoingChanged;
  final VoidCallback onPickStart;
  final VoidCallback onPickEnd;
  final Color accentColor;
  final Color fieldBg;
  final Color borderColor;
  final Color textPrimary;

  const FormStepOne({
    super.key,
    required this.isProject,
    required this.titleCtrl,
    required this.selectedSubType,
    required this.onSubTypeChanged,
    required this.orgCtrl,
    required this.startDate,
    required this.endDate,
    required this.isOngoing,
    required this.onOngoingChanged,
    required this.onPickStart,
    required this.onPickEnd,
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
        FormSectionHeader(
          title: isProject ? 'Project Identity' : 'Experience Basics',
          subtitle: isProject
              ? 'Name your build, select the project type, and set the build period.'
              : 'Record the activity name, event or organization, and timeframe.',
          textColor: textPrimary,
        ),
        FormLabeledField(
          label: isProject ? 'Project Name' : 'Experience Title',
          isRequired: true,
          controller: titleCtrl,
          hint: isProject
              ? 'e.g., Campus Study Planner App'
              : 'e.g., Website Design Competition',
          fieldBg: fieldBg,
          borderColor: borderColor,
          textColor: textPrimary,
        ),
        FormDropdownField(
          label: isProject ? 'Project Type' : 'Activity Focus',
          value: selectedSubType,
          items: isProject
              ? FormConstants.projectTypes
              : FormConstants.activityFocusOptions,
          fieldBg: fieldBg,
          borderColor: borderColor,
          textColor: textPrimary,
          onChanged: onSubTypeChanged,
        ),
        FormLabeledField(
          label: isProject
              ? 'Project Context / Client'
              : 'Organization / Event Name',
          isRequired: true,
          controller: orgCtrl,
          hint: isProject
              ? 'Personal Project'
              : 'e.g., Student Council, National Olympiad',
          fieldBg: fieldBg,
          borderColor: borderColor,
          textColor: textPrimary,
        ),
        Row(
          children: [
            Expanded(
              child: FormDateField(
                label: isProject ? 'Started' : 'Start Date',
                value: FormConstants.formatDisplayDate(startDate),
                fieldBg: fieldBg,
                borderColor: borderColor,
                textColor: textPrimary,
                onTap: onPickStart,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FormDateField(
                label: isProject ? 'Completed' : 'End Date',
                value: isOngoing
                    ? 'Present'
                    : FormConstants.formatDisplayDate(endDate),
                enabled: !isOngoing,
                fieldBg: fieldBg,
                borderColor: borderColor,
                textColor: textPrimary,
                onTap: onPickEnd,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: () => onOngoingChanged(!isOngoing),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                SizedBox(
                  width: 22,
                  height: 22,
                  child: Checkbox(
                    value: isOngoing,
                    activeColor: accentColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    side: const BorderSide(
                      color: Color(0xFF94A3B8),
                      width: 1.5,
                    ),
                    onChanged: (val) => onOngoingChanged(val ?? false),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  isProject
                      ? 'This project is currently in progress'
                      : 'Currently active in this role',
                  style: TextStyle(
                    color: textPrimary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
