import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/models/growfolio_models.dart';

class PortfolioPdfGenerator {
  static Future<Uint8List> buildPdf({
    required StudentProfile profile,
    required PortfolioConfig portfolio,
    required List<ExperienceItem> selectedItems,
  }) async {
    final doc = pw.Document();
    final ink = PdfColor.fromHex('#1E293B');
    final muted = PdfColor.fromHex('#64748B');
    final accent = PdfColor.fromHex('#5B85B5');

    final allSkills = <String>{
      ...profile.skills,
      for (final item in selectedItems) ...item.skills,
      for (final item in selectedItems) ...item.techStack,
    }.toList();

    final projects = selectedItems
        .where(
          (e) =>
              e.category == ExperienceCategory.project || e.results.isNotEmpty,
        )
        .toList();

    final certificates = selectedItems
        .where(
          (e) =>
              e.attachmentCount > 0 || e.subType.toLowerCase().contains('cert'),
        )
        .toList();

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(36),
        footer: (ctx) => pw.Column(
          children: [
            pw.Divider(color: PdfColors.grey300),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'Prepared with Growfolio',
                  style: pw.TextStyle(fontSize: 9, color: muted),
                ),
                pw.Text(
                  'Page ${ctx.pageNumber} of ${ctx.pagesCount}',
                  style: pw.TextStyle(fontSize: 9, color: muted),
                ),
              ],
            ),
          ],
        ),
        build: (_) => [
          pw.Text(
            profile.fullName,
            style: pw.TextStyle(
              fontSize: 22,
              fontWeight: pw.FontWeight.bold,
              color: ink,
            ),
          ),
          pw.SizedBox(height: 2),
          pw.Text(
            portfolio.headline,
            style: pw.TextStyle(
              fontSize: 12,
              fontWeight: pw.FontWeight.bold,
              color: accent,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            '${profile.schoolName} | ${profile.grade} | ${profile.email}',
            style: pw.TextStyle(fontSize: 10, color: muted),
          ),
          pw.SizedBox(height: 8),
          pw.Text(profile.bio, style: pw.TextStyle(fontSize: 10.5, color: ink)),
          pw.Divider(height: 20, color: PdfColors.grey300),
          _sectionTitle('SKILLS', accent),
          pw.SizedBox(height: 6),
          pw.Wrap(
            spacing: 6,
            runSpacing: 6,
            children: allSkills
                .map(
                  (s) => pw.Container(
                    padding: const pw.EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: pw.BoxDecoration(
                      color: PdfColor.fromHex('#F1F5F9'),
                      borderRadius: pw.BorderRadius.circular(4),
                    ),
                    child: pw.Text(
                      s,
                      style: pw.TextStyle(fontSize: 9.5, color: ink),
                    ),
                  ),
                )
                .toList(),
          ),
          pw.SizedBox(height: 16),
          _sectionTitle('SELECTED EXPERIENCES', accent),
          pw.SizedBox(height: 8),
          ...selectedItems.map((item) => _experienceBlock(item, ink, muted)),
          if (projects.isNotEmpty) ...[
            pw.SizedBox(height: 6),
            _sectionTitle('PROJECTS & ACHIEVEMENTS', accent),
            pw.SizedBox(height: 6),
            ...projects.map(
              (p) => pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 6),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      p.title,
                      style: pw.TextStyle(
                        fontSize: 11,
                        fontWeight: pw.FontWeight.bold,
                        color: ink,
                      ),
                    ),
                    if (p.results.isNotEmpty || p.description.isNotEmpty)
                      pw.Text(
                        p.results.isNotEmpty ? p.results : p.description,
                        style: pw.TextStyle(fontSize: 10, color: muted),
                      ),
                  ],
                ),
              ),
            ),
          ],
          if (certificates.isNotEmpty) ...[
            pw.SizedBox(height: 6),
            _sectionTitle('CERTIFICATES & PROOFS', accent),
            pw.SizedBox(height: 4),
            ...certificates.map(
              (c) => pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 3),
                child: pw.Text(
                  '- ${c.title} (${c.organization})',
                  style: pw.TextStyle(fontSize: 10, color: ink),
                ),
              ),
            ),
          ],
          pw.SizedBox(height: 10),
          _sectionTitle('EDUCATION', accent),
          pw.SizedBox(height: 4),
          pw.Text(
            profile.schoolName,
            style: pw.TextStyle(
              fontSize: 11,
              fontWeight: pw.FontWeight.bold,
              color: ink,
            ),
          ),
          pw.Text(
            '${profile.educationLevel} | ${profile.grade}',
            style: pw.TextStyle(fontSize: 10, color: muted),
          ),
        ],
      ),
    );

    return doc.save();
  }

  static pw.Widget _sectionTitle(String title, PdfColor accent) => pw.Text(
    title,
    style: pw.TextStyle(
      fontSize: 10,
      fontWeight: pw.FontWeight.bold,
      color: accent,
    ),
  );

  static pw.Widget _experienceBlock(
    ExperienceItem item,
    PdfColor ink,
    PdfColor muted,
  ) => pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 10),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              item.title,
              style: pw.TextStyle(
                fontSize: 11.5,
                fontWeight: pw.FontWeight.bold,
                color: ink,
              ),
            ),
            pw.Text(
              '${item.startDate} - ${item.endDate}',
              style: pw.TextStyle(fontSize: 9.5, color: muted),
            ),
          ],
        ),
        pw.Text(
          '${item.role} | ${item.organization} | ${item.subType}',
          style: pw.TextStyle(fontSize: 10, color: muted),
        ),
        if (item.description.isNotEmpty)
          pw.Text(
            item.description,
            style: pw.TextStyle(fontSize: 10, color: ink),
          ),
        if (item.results.isNotEmpty)
          pw.Text(
            'Outcome: ${item.results}',
            style: pw.TextStyle(
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
              color: ink,
            ),
          ),
      ],
    ),
  );
}
