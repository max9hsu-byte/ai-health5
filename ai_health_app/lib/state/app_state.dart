import 'package:flutter/foundation.dart';
import '../data/sample_data.dart';
import '../models/analysis_result.dart';
import '../models/gene_record.dart';
import '../models/health_record.dart';
import '../services/ai_analysis_engine.dart';

class AppState extends ChangeNotifier {
  final AIAnalysisEngine engine = AIAnalysisEngine();

  List<HealthRecord> healthRecords = List.of(sampleHealthRecords);
  List<GeneRecord> geneRecords = List.of(sampleGeneRecords);
  late AnalysisResult analysis = engine.analyze(
    healthRecords: healthRecords,
    geneRecords: geneRecords,
  );

  void refreshAnalysis() {
    analysis = engine.analyze(
      healthRecords: healthRecords,
      geneRecords: geneRecords,
    );
    notifyListeners();
  }

  void addHealthRecord(HealthRecord record) {
    healthRecords.insert(0, record);
    refreshAnalysis();
  }

  void addGeneRecord(GeneRecord record) {
    geneRecords.insert(0, record);
    refreshAnalysis();
  }
}
