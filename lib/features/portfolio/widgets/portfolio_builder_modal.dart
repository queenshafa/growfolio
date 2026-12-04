import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:growfolio/providers/growfolio_providers.dart';

import '../../../core/models/growfolio_models.dart';
import '../../../core/theme/app_theme.dart';
import 'builder_entry_tile.dart';
import 'builder_headline_card.dart';
import 'edit_entry_sheet.dart';
import 'portfolio_pdf_preview_modal.dart';

class PortfolioBuilderModal extends ConsumerStatefulWidget {
  const PortfolioBuilderModal({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const PortfolioBuilderModal(),
    );
  }

  @override
  ConsumerState<PortfolioBuilderModal> createState() =>
      _PortfolioBuilderModalState();
}

class _PortfolioBuilderModalState extends ConsumerState<PortfolioBuilderModal> {
  late final TextEditingController _headlineCtrl;

  @override
  void initState() {
    super.initState();
    final headline = ref.read(growfolioProvider).portfolio.headline;
    _headlineCtrl = TextEditingController(text: headline);
  }

  @override
  void dispose() {
    _headlineCtrl.dispose();
    super.dispose();
  }

  void _save({bool switchToPreview = false}) {
    FocusManager.instance.primaryFocus?.unfocus();
    ref
        .read(growfolioProvider.notifier)
        .updatePortfolio(headline: _headlineCtrl.text.trim());
    Navigator.pop(context);
    if (switchToPreview) {
      PortfolioPdfPreviewModal.show(context);
    }
  }

  void _openEditEntry(ExperienceItem item, bool isDark) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? AppColors.darkCard : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => EditEntrySheet(
        item: item,
        onSave: (updated) {
          ref.read(growfolioProvider.notifier).updateExperience(updated);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(growfolioProvider);
    final notifier = ref.read(growfolioProvider.notifier);
    final isDark = state.themeMode == ThemeMode.dark;
    final textColor = isDark ? Colors.white : AppColors.primaryText;
    final sheetBg = isDark ? const Color(0xFF0F172A) : const Color(0xFFF4F6F9);
    final selectedIds = state.portfolio.selectedIds;

    return Container(
      height: MediaQuery.of(context).size.height * 0.88,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: BoxDecoration(
        color: sheetBg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 10),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: isDark ? Colors.white24 : const Color(0xFFCBD5E1),
              borderRadius: BorderRadius.circular(99),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 12, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Edit Portfolio Builder',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => _save(switchToPreview: true),
                  child: const Text(
                    'Preview PDF',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close_rounded, color: textColor),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 20),
              children: [
                BuilderHeadlineCard(
                  headlineCtrl: _headlineCtrl,
                  selectedCount: selectedIds.length,
                  totalCount: state.experiences.length,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Select & Edit Entries',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        final allIds = state.experiences
                            .map((e) => e.id)
                            .toList();
                        notifier.updatePortfolio(
                          selectedIds: selectedIds.length == allIds.length
                              ? const []
                              : allIds,
                        );
                      },
                      child: Text(
                        selectedIds.length == state.experiences.length
                            ? 'Deselect All'
                            : 'Select All',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ...state.experiences.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: BuilderEntryTile(
                      item: item,
                      isSelected: selectedIds.contains(item.id),
                      onToggle: () => notifier.togglePortfolioEntry(item.id),
                      onEdit: () => _openEditEntry(item, isDark),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
              child: FilledButton(
                onPressed: () => _save(),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Done & Save Portfolio',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
