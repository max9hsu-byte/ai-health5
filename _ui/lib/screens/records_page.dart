import 'package:flutter/material.dart';
import '../core/utils/responsive.dart';
import '../state/app_state.dart';
import '../widgets/section_card.dart';

class RecordsPage extends StatelessWidget {
  final AppState state;
  const RecordsPage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final list = ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('健康紀錄', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('血液檢查', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...state.healthRecords.map((e) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(e.itemName),
                subtitle: Text('${e.recordDate.year}-${e.recordDate.month.toString().padLeft(2, '0')}-${e.recordDate.day.toString().padLeft(2, '0')}'),
                trailing: Text('${e.value} ${e.unit}'),
              )),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('基因檢測', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...state.geneRecords.map((e) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('${e.itemLabel} / ${e.geneLocus}'),
                subtitle: Text(e.description),
                trailing: Text(e.riskLevel),
              )),
            ],
          ),
        ),
      ],
    );

    if (context.isTablet) {
      return Row(
        children: [
          Expanded(flex: 5, child: list),
          Expanded(
            flex: 4,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 20, 20, 20),
              child: SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('設計說明', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 12),
                    Text('此頁對應 Figma v3 的紀錄、基因詳細與分類式頁面，可延伸成 master-detail 平板布局。'),
                  ],
                ),
              ),
            ),
          )
        ],
      );
    }

    return list;
  }
}
