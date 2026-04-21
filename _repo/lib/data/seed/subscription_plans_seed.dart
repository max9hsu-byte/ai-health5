import '../../core/constants/feature_codes.dart';
import '../../domain/entities/subscription_plan.dart';

const subscriptionPlans = [
  SubscriptionPlan(planId: 'free', nameZh: '免費版', nameEn: 'Free', billingType: 'monthly', priceUsd: 0, priceTwd: 0, description: '基本紀錄功能與部分分析', featureCodes: [FeatureCodes.recordBasic, FeatureCodes.chartView], active: true),
  SubscriptionPlan(planId: 'pro_monthly', nameZh: 'Pro 月費版', nameEn: 'Pro Monthly', billingType: 'monthly', priceUsd: 3, priceTwd: 90, description: '完整分析與無廣告', featureCodes: [FeatureCodes.recordBasic, FeatureCodes.chartView, FeatureCodes.ocrInput, FeatureCodes.bluetoothSync, FeatureCodes.basicPdfExport, FeatureCodes.fullAiAnalysis, FeatureCodes.geneCrossAnalysis, FeatureCodes.adFree], active: true),
  SubscriptionPlan(planId: 'full_report_one_time', nameZh: '完整分析報告單次版', nameEn: 'Full Report One-time', billingType: 'one_time', priceUsd: 3, priceTwd: 90, description: '單次輸出完整分析報告', featureCodes: [FeatureCodes.oneTimeFullReport, FeatureCodes.fullAiAnalysis, FeatureCodes.geneCrossAnalysis], active: true),
  SubscriptionPlan(planId: 'esg_sync_addon', nameZh: 'ESG 同步加購', nameEn: 'ESG Sync Add-on', billingType: 'monthly', priceUsd: 3, priceTwd: 90, description: '開啟 Email / 藍牙 / 伺服器資料同步', featureCodes: [FeatureCodes.emailShare, FeatureCodes.bluetoothShare, FeatureCodes.serverSync, FeatureCodes.enterpriseBinding, FeatureCodes.enterpriseTags], active: true),
];
