import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:growfolio/providers/growfolio_providers.dart';

import '../../core/theme/app_theme.dart';
import 'widgets/included_entries_card.dart';
import 'widgets/portfolio_builder_modal.dart';
import 'widgets/portfolio_pdf_preview_modal.dart';
import 'widgets/portfolio_summary_card.dart';

class PortfolioScreen extends ConsumerWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(growfolioProvider);
    final notifier = ref.read(growfolioProvider.notifier);
    final isDark = state.themeMode == ThemeMode.dark;
    final textColor = isDark ? Colors.white : AppColors.primaryText;

    final selectedItems = state.experiences
        .where((e) => state.portfolio.selectedIds.contains(e.id))
        .toList();

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Portfolio',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                  Text(
                    'Curate and share your best work.',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: isDark
                          ? AppColors.darkMuted
                          : AppColors.lightMuted,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: notifier.toggleTheme,
                style: IconButton.styleFrom(
                  backgroundColor: isDark
                      ? AppColors.darkCard
                      : AppColors.lightCard,
                ),
                icon: Icon(
                  isDark ? Icons.wb_sunny_rounded : Icons.nightlight_round,
                  size: 18,
                  color: isDark ? AppColors.gold : textColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          PortfolioSummaryCard(
            profile: state.profile,
            portfolio: state.portfolio,
            selectedCount: selectedItems.length,
            onPreview: () => PortfolioPdfPreviewModal.show(context),
            onEditBuilder: () => PortfolioBuilderModal.show(context),
          ),
          const SizedBox(height: 16),
          IncludedEntriesCard(
            items: selectedItems,
            totalEntries: state.experiences.length,
          ),
          const SizedBox(height: 14),
          InkWell(
            onTap: () => PortfolioPdfPreviewModal.show(context),
            borderRadius: BorderRadius.circular(22),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkCardAlt
                          : AppColors.lightSoftBlue,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(
                      Icons.picture_as_pdf_outlined,
                      size: 18,
                      color: isDark ? AppColors.primary : AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Export Portfolio as PDF',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 18,
                    color: isDark ? AppColors.darkMuted : AppColors.lightMuted,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
