import 'package:flutter/material.dart';

import '../../../core/models/growfolio_models.dart';

/// Model kecil untuk item link sementara di dalam form
class FormLinkEntry {
  final String platform;
  final String label;
  final String url;

  const FormLinkEntry({
    this.platform = 'Link',
    this.label = '',
    required this.url,
  });
}

/// 1. Switcher Pill: Experience Form vs Project Form
class FormCategoryToggle extends StatelessWidget {
  final ExperienceCategory selected;
  final Color accentColor;
  final bool isDark;
  final ValueChanged<ExperienceCategory> onChanged;

  const FormCategoryToggle({
    super.key,
    required this.selected,
    required this.accentColor,
    required this.isDark,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final containerBg = isDark
        ? const Color(0xFF1E293B)
        : const Color(0xFFF1F5F9);
    final unselectedText = isDark ? Colors.white70 : const Color(0xFF64748B);

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: containerBg,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: isDark ? Colors.white10 : const Color(0xFFE2E8F0),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ToggleSegment(
              icon: Icons.workspace_premium_outlined,
              label: 'Experience Form',
              isSelected: selected == ExperienceCategory.experience,
              accentColor: accentColor,
              unselectedColor: unselectedText,
              onTap: () => onChanged(ExperienceCategory.experience),
            ),
          ),
          Expanded(
            child: _ToggleSegment(
              icon: Icons.layers_outlined,
              label: 'Project Form',
              isSelected: selected == ExperienceCategory.project,
              accentColor: accentColor,
              unselectedColor: unselectedText,
              onTap: () => onChanged(ExperienceCategory.project),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleSegment extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final Color accentColor;
  final Color unselectedColor;
  final VoidCallback onTap;

  const _ToggleSegment({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.accentColor,
    required this.unselectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? accentColor : Colors.transparent,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected ? Colors.white : unselectedColor,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected ? Colors.white : unselectedColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 2. 3-Step Tab Bar
class FormStepBar extends StatelessWidget {
  final List<String> steps;
  final int currentIndex;
  final bool isDark;
  final ValueChanged<int> onStepTapped;

  const FormStepBar({
    super.key,
    required this.steps,
    required this.currentIndex,
    required this.isDark,
    required this.onStepTapped,
  });

  @override
  Widget build(BuildContext context) {
    final containerBg = isDark
        ? const Color(0xFF1E293B)
        : const Color(0xFFF1F5F9);
    final activePillBg = isDark ? const Color(0xFF334155) : Colors.white;
    final activeText = isDark ? Colors.white : const Color(0xFF1E293B);
    final inactiveText = isDark ? Colors.white54 : const Color(0xFF64748B);

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: containerBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? Colors.white10 : const Color(0xFFE2E8F0),
        ),
      ),
      child: Row(
        children: List.generate(steps.length, (index) {
          final isActive = index == currentIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onStepTapped(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                decoration: BoxDecoration(
                  color: isActive ? activePillBg : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: isActive
                      ? Border.all(
                          color: isDark
                              ? Colors.white24
                              : const Color(0xFFCBD5E1),
                        )
                      : null,
                ),
                child: Text(
                  steps[index],
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    color: isActive ? activeText : inactiveText,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// 3. Section Header (Judul + Deskripsi singkat di atas step)
class FormSectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color textColor;

  const FormSectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: textColor,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 12.5,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

/// 4. Labeled Text Field
class FormLabeledField extends StatelessWidget {
  final String label;
  final bool isRequired;
  final TextEditingController controller;
  final String hint;
  final int maxLines;
  final bool showResizeHandle;
  final TextInputType keyboardType;
  final Color fieldBg;
  final Color borderColor;
  final Color textColor;

  const FormLabeledField({
    super.key,
    required this.label,
    this.isRequired = false,
    required this.controller,
    required this.hint,
    this.maxLines = 1,
    this.showResizeHandle = false,
    this.keyboardType = TextInputType.text,
    required this.fieldBg,
    required this.borderColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              text: label,
              style: TextStyle(
                color: textColor,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              children: isRequired
                  ? const [
                      TextSpan(
                        text: ' *',
                        style: TextStyle(
                          color: Color(0xFF475569),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ]
                  : null,
            ),
          ),
          const SizedBox(height: 8),
          Stack(
            children: [
              TextField(
                controller: controller,
                maxLines: maxLines,
                keyboardType: keyboardType,
                style: TextStyle(color: textColor, fontSize: 14),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 13.5,
                  ),
                  filled: true,
                  fillColor: fieldBg,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 13,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: borderColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF7FA6CE),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              if (showResizeHandle && maxLines > 1)
                Positioned(
                  right: 6,
                  bottom: 6,
                  child: IgnorePointer(
                    child: Icon(
                      Icons.signal_cellular_4_bar,
                      size: 12,
                      color: Colors.grey.shade400,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 5. Labeled Dropdown Field (Project Type & Activity Focus)
class FormDropdownField extends StatelessWidget {
  final String label;
  final String value;
  final List<String> items;
  final Color fieldBg;
  final Color borderColor;
  final Color textColor;
  final ValueChanged<String> onChanged;

  const FormDropdownField({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.fieldBg,
    required this.borderColor,
    required this.textColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: fieldBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: borderColor),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: items.contains(value) ? value : items.first,
                isExpanded: true,
                dropdownColor: fieldBg,
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: textColor.withOpacity(0.75),
                ),
                style: TextStyle(
                  color: textColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                items: items
                    .map(
                      (item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(item),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) onChanged(val);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 6. Date Picker Field (Started / Completed / Start Date / End Date)
class FormDateField extends StatelessWidget {
  final String label;
  final String value;
  final bool enabled;
  final Color fieldBg;
  final Color borderColor;
  final Color textColor;
  final VoidCallback onTap;

  const FormDateField({
    super.key,
    required this.label,
    required this.value,
    this.enabled = true,
    required this.fieldBg,
    required this.borderColor,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: enabled ? fieldBg : fieldBg.withOpacity(0.6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: borderColor),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: enabled ? textColor : textColor.withOpacity(0.5),
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.calendar_today_outlined,
                  size: 16,
                  color: textColor.withOpacity(enabled ? 0.7 : 0.35),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// 7. Tag / Chip Selector (Tech Stack, Skills Applied, Skills Practiced)
class FormTagSelector extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final List<String> selectedTags;
  final List<String> suggestedTags;
  final Color accentColor;
  final Color fieldBg;
  final Color borderColor;
  final Color textColor;
  final ValueChanged<String> onAdd;
  final ValueChanged<String> onRemove;

  const FormTagSelector({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    required this.selectedTags,
    this.suggestedTags = const [],
    required this.accentColor,
    required this.fieldBg,
    required this.borderColor,
    required this.textColor,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final availableSuggestions = suggestedTags
        .where(
          (item) => !selectedTags.any(
            (sel) => sel.toLowerCase() == item.toLowerCase(),
          ),
        )
        .toList();

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  onSubmitted: onAdd,
                  style: TextStyle(color: textColor, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: const TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 13.5,
                    ),
                    filled: true,
                    fillColor: fieldBg,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: accentColor, width: 1.5),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              FilledButton(
                onPressed: () => onAdd(controller.text),
                style: FilledButton.styleFrom(
                  backgroundColor: accentColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Add',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
              ),
            ],
          ),

          // Tag yang sudah dipilih
          if (selectedTags.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: selectedTags.map((tag) {
                return Chip(
                  label: Text(
                    tag,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  backgroundColor: accentColor,
                  deleteIcon: const Icon(
                    Icons.close,
                    size: 15,
                    color: Colors.white,
                  ),
                  onDeleted: () => onRemove(tag),
                  shape: const StadiumBorder(),
                  side: BorderSide.none,
                  visualDensity: VisualDensity.compact,
                );
              }).toList(),
            ),
          ],

          // Quick-add suggestions (+ HTML & CSS, + Public Speaking, dll.)
          if (availableSuggestions.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: availableSuggestions.map((tag) {
                return InkWell(
                  onTap: () => onAdd(tag),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: fieldBg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: borderColor),
                    ),
                    child: Text(
                      '+ $tag',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: textColor.withOpacity(0.85),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
}

/// 8. Upload Action Card (Cover / Shots, Project Brief, Certificate, Document)
class FormUploadTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? fileName;
  final Color cardBg;
  final Color borderColor;
  final Color textColor;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  const FormUploadTile({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    this.fileName,
    required this.cardBg,
    required this.borderColor,
    required this.textColor,
    required this.onTap,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final isAttached = fileName != null && fileName!.isNotEmpty;

    return Stack(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isAttached ? iconColor : borderColor,
                width: isAttached ? 1.5 : 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(icon, size: 24, color: iconColor),
                    if (isAttached)
                      Positioned(
                        right: -6,
                        top: -4,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: Color(0xFF2E9E6B),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            size: 10,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (isAttached) ...[
                  const SizedBox(height: 4),
                  Text(
                    fileName!,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: iconColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (isAttached && onClear != null)
          Positioned(
            top: 6,
            right: 6,
            child: GestureDetector(
              onTap: onClear,
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.55),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, size: 12, color: Colors.white),
              ),
            ),
          ),
      ],
    );
  }
}

/// 9. Links Card (Versi Project dengan Dropdown Platform + Label, dan versi Experience)
class FormLinksCard extends StatelessWidget {
  final bool isProject;
  final String selectedPlatform;
  final List<String> platforms;
  final ValueChanged<String> onPlatformChanged;
  final TextEditingController labelCtrl;
  final TextEditingController urlCtrl;
  final List<FormLinkEntry> links;
  final VoidCallback onAddLink;
  final ValueChanged<int> onRemoveLink;
  final Color accentColor;
  final Color cardBg;
  final Color inputBg;
  final Color borderColor;
  final Color textColor;

  const FormLinksCard({
    super.key,
    required this.isProject,
    this.selectedPlatform = 'GitHub',
    this.platforms = const [
      'GitHub',
      'Live Demo',
      'Figma',
      'YouTube',
      'Website',
    ],
    required this.onPlatformChanged,
    required this.labelCtrl,
    required this.urlCtrl,
    required this.links,
    required this.onAddLink,
    required this.onRemoveLink,
    required this.accentColor,
    required this.cardBg,
    required this.inputBg,
    required this.borderColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.link_rounded, size: 18, color: accentColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isProject
                      ? 'Repository & Live Demo Links'
                      : 'Event or Showcase Link (Optional)',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          if (isProject) ...[
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: inputBg,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: borderColor),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: platforms.contains(selectedPlatform)
                            ? selectedPlatform
                            : platforms.first,
                        isExpanded: true,
                        dropdownColor: cardBg,
                        icon: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: textColor.withOpacity(0.75),
                        ),
                        style: TextStyle(
                          color: textColor,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                        ),
                        items: platforms
                            .map(
                              (p) => DropdownMenuItem(value: p, child: Text(p)),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) onPlatformChanged(v);
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: labelCtrl,
                    style: TextStyle(color: textColor, fontSize: 13.5),
                    decoration: InputDecoration(
                      hintText: 'Label (optional)',
                      hintStyle: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 13,
                      ),
                      filled: true,
                      fillColor: inputBg,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: borderColor),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: accentColor),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],

          // Baris Input URL + Tombol Add
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: urlCtrl,
                  keyboardType: TextInputType.url,
                  onSubmitted: (_) => onAddLink(),
                  style: TextStyle(color: textColor, fontSize: 13.5),
                  decoration: InputDecoration(
                    hintText: isProject
                        ? 'https://github.com/username/project'
                        : 'https://event-or-showcase-link.com',
                    hintStyle: const TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 13,
                    ),
                    filled: true,
                    fillColor: inputBg,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: accentColor),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              FilledButton(
                onPressed: onAddLink,
                style: FilledButton.styleFrom(
                  backgroundColor: accentColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 13,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  isProject ? '+ Add' : 'Add',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13.5,
                  ),
                ),
              ),
            ],
          ),

          // Daftar link yang sudah ditambahkan
          if (links.isNotEmpty) ...[
            const SizedBox(height: 10),
            ...List.generate(links.length, (idx) {
              final item = links[idx];
              final displayTitle = item.label.isNotEmpty
                  ? '${item.platform} • ${item.label}'
                  : (isProject ? item.platform : item.url);
              return Container(
                margin: const EdgeInsets.only(top: 6),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: inputBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: borderColor),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.open_in_new_rounded,
                      size: 15,
                      color: accentColor,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayTitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: textColor,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (isProject)
                            Text(
                              item.url,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 11.5,
                              ),
                            ),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () => onRemoveLink(idx),
                      child: const Icon(
                        Icons.close,
                        size: 16,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ],
      ),
    );
  }
}
