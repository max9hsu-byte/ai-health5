import 'package:flutter/material.dart';
import 'data/datasources/local/local_json_storage.dart';
import 'data/datasources/local/health_local_datasource.dart';
import 'data/datasources/local/gene_local_datasource.dart';
import 'data/repositories/health_repository_impl.dart';
import 'data/repositories/gene_repository_impl.dart';
import 'data/models/ocr_models.dart';
import 'data/seed/health_item_definitions_seed.dart';
import 'data/seed/gene_item_definitions_seed.dart';
import 'services/ocr_mapping_service.dart';

void main() {
  runApp(const AIHealthRepositoryPreviewApp());
}

class AIHealthRepositoryPreviewApp extends StatelessWidget {
  const AIHealthRepositoryPreviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = LocalJsonStorage();
    final healthRepo = HealthRepositoryImpl(HealthLocalDatasource(storage));
    final geneRepo = GeneRepositoryImpl(GeneLocalDatasource(storage));
    final ocrService = OCRMappingService();

    final healthMatches = ocrService.mapHealthReport(
      lines: const [
        OCRRawLine(rawText: 'WBC 6.2 10^3/uL', lineIndex: 0),
        OCRRawLine(rawText: 'HbA1c 5.8 %', lineIndex: 1),
        OCRRawLine(rawText: 'LDL 132 mg/dL', lineIndex: 2),
      ],
      itemDefinitions: healthItemDefinitions,
    );

    final geneMatches = ocrService.mapGeneReport(
      lines: const [
        OCRRawLine(rawText: '脂肪代謝功能 APOE E3/E4 中', lineIndex: 0),
        OCRRawLine(rawText: '肝癌 EGF GG 高', lineIndex: 1),
      ],
      geneDefinitions: geneItemDefinitions,
      recordDate: DateTime(2026, 4, 21),
    );

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Repository Preview')),
        body: FutureBuilder(
          future: Future.wait([
            healthRepo.getAllRecords(),
            geneRepo.getAllGeneRecords(),
          ]),
          builder: (context, snapshot) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text('Seed health items: ${healthItemDefinitions.length}'),
                Text('Seed gene items: ${geneItemDefinitions.length}'),
                const SizedBox(height: 12),
                Text('OCR health matches: ${healthMatches.length}'),
                ...healthMatches.map((e) => Text('${e.itemCode}: ${e.extractedValue} ${e.extractedUnit ?? ''}')),
                const SizedBox(height: 12),
                Text('OCR gene matches: ${geneMatches.length}'),
                ...geneMatches.map((e) => Text('${e.geneItemCode}: ${e.genotype} / ${e.riskLevel}')),
              ],
            );
          },
        ),
      ),
    );
  }
}
