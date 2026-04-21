import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../core/utils/responsive.dart';
import '../state/app_state.dart';
import '../widgets/section_card.dart';
import '../widgets/stat_chip.dart';
import 'full_report_page.dart';

class DashboardPage extends StatelessWidget {
  final AppState state;
  const DashboardPage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final analysis = state.analysis;
    final metrics = analysis.metrics;

    final mainContent = ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('AI 精準健康儀表板', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(analysis.summary, style: const TextStyle(color: AppTheme.subInk)),
              const SizedBox(height: 18),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: metrics.map((m) => SizedBox(width: 150, child: StatChip(label: m.title, value: m.value, tone: m.tone))).toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('AI 健康提醒', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...analysis.alerts.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: e.level == 'high' ? const Color(0xFFFEE2E2) : const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(e.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(e.summary),
                    ],
                  ),
                ),
              )),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FullReportPage(state: state))),
                child: const Text('查看完整分析'),
              ),
            ],
          ),
        ),
      ],
    );

    if (context.isTablet) {
      return Row(
        children: [
          Expanded(flex: 6, child: mainContent),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 20, 20, 20),
              child: SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('基因風險摘要', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ...state.geneRecords.map((g) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('${g.itemLabel} / ${g.geneLocus}'),
                      subtitle: Text(g.genotype),
                      trailing: Text(g.riskLevel),
                    )),
                  ],
                ),
              ),
            ),
          )
        ],
      );
    }

    return mainContent;
  }
}
