import 'package:flutter/material.dart';
import '../state/app_state.dart';
import '../widgets/section_card.dart';
import 'full_report_page.dart';

class AnalysisPage extends StatelessWidget {
  final AppState state;
  const AnalysisPage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final analysis = state.analysis;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('AI 分析中心', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('健康總分 ${analysis.healthScore}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('風險等級：${analysis.riskLevel}'),
              const SizedBox(height: 12),
              Text(analysis.summary),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('基因交叉分析', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...analysis.crossAnalysis.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text('• $e'),
              )),
            ],
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FullReportPage(state: state))),
          child: const Text('開啟高端報告頁'),
        ),
      ],
    );
  }
}
