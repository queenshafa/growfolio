import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:growfolio/features/portfolio/services/porrtfolio_pdf_generator.dart';
import 'package:growfolio/providers/growfolio_providers.dart';
import 'package:printing/printing.dart';

import '../../../core/theme/app_theme.dart';
import 'pdf_document_sheet.dart';
import 'portfolio_builder_modal.dart';

class PortfolioPdfPreviewModal extends ConsumerWidget {
  const PortfolioPdfPreviewModal({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const PortfolioPdfPreviewModal(),
    );
  }

  Future<void> _exportPdf(WidgetRef ref) async {
    final state = ref.read(growfolioProvider);
    final selectedItems = state.experiences
        .where((e) => state.portfolio.selectedIds.contains(e.id))
        .toList();

    final bytes = await PortfolioPdfGenerator.buildPdf(
      profile: state.profile,
      portfolio: state.portfolio,
      selectedItems: selectedItems,
    );

    final safeName = state.profile.fullName.replaceAll(' ', '_');
    await Printing.sharePdf(
      bytes: bytes,
      filename: '${safeName}_Portfolio.pdf',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(growfolioProvider);
    final isDark = state.themeMode == ThemeMode.dark;
    final textColor = isDark ? Colors.white : AppColors.primaryText;
    final sheetBg = isDark ? const Color(0xFF0F172A) : const Color(0xFFE2E8F0);

    final selectedItems = state.experiences
        .where((e) => state.portfolio.selectedIds.contains(e.id))
        .toList();

    return Container(
      height: MediaQuery.of(context).size.height * 0.90,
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
              color: isDark ? Colors.white24 : const Color(0xFF94A3B8),
              borderRadius: BorderRadius.circular(99),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 12, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Portfolio PDF Preview',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    PortfolioBuilderModal.show(context);
                  },
                  icon: const Icon(Icons.edit_outlined, size: 16),
                  label: const Text('Edit'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
              child: PdfDocumentSheet(
                profile: state.profile,
                portfolio: state.portfolio,
                selectedItems: selectedItems,
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
              child: FilledButton.icon(
                onPressed: () => _exportPdf(ref),
                icon: const Icon(Icons.ios_share_rounded, size: 18),
                label: const Text(
                  'Download / Share PDF',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
