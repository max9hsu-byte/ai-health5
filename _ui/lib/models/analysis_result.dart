import 'ai_alert.dart';

class AnalysisMetric {
  final String title;
  final String value;
  final String tone;

  const AnalysisMetric({
    required this.title,
    required this.value,
    required this.tone,
  });
}

class AnalysisResult {
  final int healthScore;
  final String riskLevel;
  final String summary;
  final List<AIAlert> alerts;
  final List<String> recommendations;
  final List<AnalysisMetric> metrics;
  final List<String> crossAnalysis;

  const AnalysisResult({
    required this.healthScore,
    required this.riskLevel,
    required this.summary,
    required this.alerts,
    required this.recommendations,
    required this.metrics,
    required this.crossAnalysis,
  });
}
