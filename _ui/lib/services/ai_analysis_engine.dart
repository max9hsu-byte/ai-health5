import '../models/ai_alert.dart';
import '../models/analysis_result.dart';
import '../models/gene_record.dart';
import '../models/health_record.dart';

class AIAnalysisEngine {
  AnalysisResult analyze({
    required List<HealthRecord> healthRecords,
    required List<GeneRecord> geneRecords,
  }) {
    int score = 92;
    final alerts = <AIAlert>[];
    final recommendations = <String>[];
    final metrics = <AnalysisMetric>[];
    final crossAnalysis = <String>[];

    double? valueOf(String code) {
      try {
        return healthRecords.firstWhere((e) => e.itemCode == code).value;
      } catch (_) {
        return null;
      }
    }

    GeneRecord? geneOf(String locus) {
      try {
        return geneRecords.firstWhere((e) => e.geneLocus == locus);
      } catch (_) {
        return null;
      }
    }

    final glucose = valueOf('fasting_glucose');
    final a1c = valueOf('hba1c');
    final ldl = valueOf('ldl');
    final tg = valueOf('tg');
    final gpt = valueOf('gpt_alt');

    final apoe = geneOf('APOE');
    final adrb2 = geneOf('ADRB2');
    final nqo1 = geneOf('NQO1');
    final egf = geneOf('EGF');

    if (glucose != null && glucose > 100) {
      score -= 8;
      alerts.add(
        AIAlert(
          id: 'a1',
          title: '血糖有上升趨勢',
          level: 'medium',
          summary: '空腹血糖高於理想區間。',
          detail: '空腹血糖 ${glucose.toStringAsFixed(0)} mg/dL，建議搭配 HbA1c 與生活型態一起觀察。',
          linkedHealthItemCodes: ['fasting_glucose', 'hba1c'],
          linkedGeneLoci: adrb2 != null ? ['ADRB2'] : [],
        ),
      );
      recommendations.add('控制精緻澱粉與晚間進食頻率，並在 8-12 週後複檢。');
    }

    if (a1c != null && a1c >= 5.7) {
      score -= 6;
      recommendations.add('建議建立血糖月趨勢追蹤並提高有氧活動頻率。');
    }

    if (ldl != null && ldl > 100) {
      score -= 10;
      alerts.add(
        AIAlert(
          id: 'a2',
          title: '脂質風險偏高',
          level: 'high',
          summary: 'LDL 高於建議值。',
          detail: 'LDL ${ldl.toStringAsFixed(0)} mg/dL，建議搭配 APOE 基因與三酸甘油脂一起分析。',
          linkedHealthItemCodes: ['ldl', 'hdl', 'tg'],
          linkedGeneLoci: apoe != null ? ['APOE'] : [],
        ),
      );
      recommendations.add('降低高油脂與反式脂肪攝取，並增加阻力訓練。');
    }

    if (tg != null && tg > 150) {
      score -= 6;
      recommendations.add('三酸甘油脂偏高，建議調整酒精與糖分攝取。');
    }

    if (gpt != null && gpt > 40) {
      score -= 7;
      alerts.add(
        AIAlert(
          id: 'a3',
          title: '肝功能需要留意',
          level: 'medium',
          summary: 'GPT 超出理想值。',
          detail: 'GPT ${gpt.toStringAsFixed(0)} U/L，建議搭配 NQO1 與生活習慣一起評估。',
          linkedHealthItemCodes: ['gpt_alt'],
          linkedGeneLoci: nqo1 != null ? ['NQO1'] : [],
        ),
      );
      recommendations.add('減少酒精與熬夜，並留意體重與肝功能追蹤。');
    }

    if (apoe != null && apoe.riskLevel == 'medium' && ldl != null && ldl > 100) {
      score -= 8;
      crossAnalysis.add('APOE 中風險 + LDL 偏高：心血管風險升高，建議密集追蹤 LDL、TG 與腰圍。');
    }

    if (adrb2 != null && adrb2.riskLevel == 'medium' && glucose != null && glucose > 100) {
      score -= 5;
      crossAnalysis.add('ADRB2 中風險 + 空腹血糖上升：代謝調節壓力增加，建議追蹤 HbA1c 與胰島素阻抗。');
    }

    if (nqo1 != null && nqo1.riskLevel == 'high' && gpt != null && gpt > 40) {
      score -= 6;
      crossAnalysis.add('NQO1 高風險 + GPT 偏高：肝臟解毒壓力較高，建議降低酒精與環境毒素暴露。');
    }

    if (egf != null && egf.riskLevel == 'high') {
      crossAnalysis.add('EGF 高風險：建議固定追蹤 AFP、肝功能與腹部影像檢查頻率。');
    }

    if (crossAnalysis.isEmpty) {
      crossAnalysis.add('目前未偵測到高強度交叉風險，但仍建議維持定期追蹤。');
    }

    metrics.addAll([
      AnalysisMetric(title: '健康總分', value: score.clamp(0, 100).toString(), tone: score >= 80 ? 'good' : score >= 60 ? 'mid' : 'high'),
      AnalysisMetric(title: '血糖風險', value: glucose != null && glucose > 100 ? '中' : '低', tone: glucose != null && glucose > 100 ? 'mid' : 'good'),
      AnalysisMetric(title: '脂質風險', value: ldl != null && ldl > 100 ? '高' : '低', tone: ldl != null && ldl > 100 ? 'high' : 'good'),
      AnalysisMetric(title: '基因交叉', value: crossAnalysis.length.toString(), tone: crossAnalysis.length >= 2 ? 'mid' : 'good'),
    ]);

    final riskLevel = score >= 80 ? '低' : score >= 60 ? '中' : '高';
    final summary = '依據目前血液數據與基因資料，你的整體風險層級為 $riskLevel。最需要關注的主軸是脂質代謝、血糖調節與肝臟解毒壓力。';

    return AnalysisResult(
      healthScore: score.clamp(0, 100),
      riskLevel: riskLevel,
      summary: summary,
      alerts: alerts,
      recommendations: recommendations.isEmpty ? ['目前建議維持規律追蹤與健康生活型態。'] : recommendations,
      metrics: metrics,
      crossAnalysis: crossAnalysis,
    );
  }
}
