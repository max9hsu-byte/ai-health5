import 'dart:io';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/analysis_result.dart';
import '../models/gene_record.dart';
import '../models/health_record.dart';

class PremiumPdfReportService {
  Future<File> buildPremiumReport({
    required List<HealthRecord> healthRecords,
    required List<GeneRecord> geneRecords,
    required AnalysisResult analysis,
  }) async {
    final pdf = pw.Document();
    final fmt = DateFormat('yyyy-MM-dd HH:mm');

    pdf.addPage(
      pw.MultiPage(
        margin: const pw.EdgeInsets.all(28),
        build: (context) => [
          pw.Container(
            padding: const pw.EdgeInsets.all(24),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(width: 1.2),
              borderRadius: pw.BorderRadius.circular(18),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text('AI Health Premium Report', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 6),
                pw.Text('Precision Health Analytics & Genetic Cross Analysis', style: const pw.TextStyle(fontSize: 11)),
                pw.SizedBox(height: 18),
                pw.Row(
                  children: [
                    _metricCard('Health Score', analysis.healthScore.toString()),
                    pw.SizedBox(width: 10),
                    _metricCard('Risk Level', analysis.riskLevel),
                    pw.SizedBox(width: 10),
                    _metricCard('Generated', fmt.format(DateTime.now())),
                  ],
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 18),
          _sectionTitle('Executive Summary'),
          pw.Paragraph(text: analysis.summary),
          _sectionTitle('AI Alerts'),
          ...analysis.alerts.map((e) => pw.Bullet(text: '${e.title}｜${e.summary}')),
          _sectionTitle('Cross Analysis'),
          ...analysis.crossAnalysis.map((e) => pw.Bullet(text: e)),
          _sectionTitle('Health Records Snapshot'),
          pw.Table.fromTextArray(
            headers: ['Item', 'Value', 'Unit', 'Date'],
            data: healthRecords.map((e) => [
              e.itemName,
              e.value.toString(),
              e.unit,
              DateFormat('yyyy-MM-dd').format(e.recordDate),
            ]).toList(),
          ),
          pw.SizedBox(height: 14),
          _sectionTitle('Genetic Findings'),
          pw.Table.fromTextArray(
            headers: ['Function', 'Locus', 'Genotype', 'Risk'],
            data: geneRecords.map((e) => [
              e.itemLabel,
              e.geneLocus,
              e.genotype,
              e.riskLevel,
            ]).toList(),
          ),
          pw.SizedBox(height: 14),
          _sectionTitle('Recommendations'),
          ...analysis.recommendations.map((e) => pw.Bullet(text: e)),
          pw.SizedBox(height: 18),
          pw.Divider(),
          pw.Text(
            'Disclaimer: This report is for health management reference only and does not replace physician diagnosis.',
            style: const pw.TextStyle(fontSize: 9),
          ),
        ],
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/ai_health_premium_report.pdf');
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  pw.Widget _sectionTitle(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 8, bottom: 8),
      child: pw.Text(text, style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
    );
  }

  pw.Widget _metricCard(String title, String value) {
    return pw.Expanded(
      child: pw.Container(
        padding: const pw.EdgeInsets.all(12),
        decoration: pw.BoxDecoration(
          border: pw.Border.all(width: 0.8),
          borderRadius: pw.BorderRadius.circular(12),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(title, style: const pw.TextStyle(fontSize: 9)),
            pw.SizedBox(height: 5),
            pw.Text(value, style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
