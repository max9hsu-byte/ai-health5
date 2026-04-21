import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import '../services/premium_pdf_report_service.dart';
import '../state/app_state.dart';
import '../widgets/section_card.dart';

class FullReportPage extends StatefulWidget {
  final AppState state;
  const FullReportPage({super.key, required this.state});

  @override
  State<FullReportPage> createState() => _FullReportPageState();
}

class _FullReportPageState extends State<FullReportPage> {
  bool loading = false;
  String? savedPath;

  @override
  Widget build(BuildContext context) {
    final analysis = widget.state.analysis;

    return Scaffold(
      appBar: AppBar(title: const Text('完整分析報告')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('醫療高端報告總覽', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(analysis.summary),
                const SizedBox(height: 12),
                ...analysis.recommendations.map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('• $e'),
                )),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('報告輸出', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                if (savedPath != null) Text('已輸出：$savedPath'),
                if (loading) const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: CircularProgressIndicator(),
                ),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton(
                      onPressed: loading ? null : () async {
                        setState(() => loading = true);
                        final file = await PremiumPdfReportService().buildPremiumReport(
                          healthRecords: widget.state.healthRecords,
                          geneRecords: widget.state.geneRecords,
                          analysis: analysis,
                        );
                        setState(() {
                          loading = false;
                          savedPath = file.path;
                        });
                      },
                      child: const Text('生成 PDF'),
                    ),
                    OutlinedButton(
                      onPressed: savedPath == null ? null : () async {
                        await Printing.sharePdf(
                          bytes: await PremiumPdfReportService().buildPremiumReport(
                            healthRecords: widget.state.healthRecords,
                            geneRecords: widget.state.geneRecords,
                            analysis: analysis,
                          ).then((f) => f.readAsBytes()),
                          filename: 'ai_health_premium_report.pdf',
                        );
                      },
                      child: const Text('分享 PDF'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('基因交叉分析明細', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                ...analysis.crossAnalysis.map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text('• $e'),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
