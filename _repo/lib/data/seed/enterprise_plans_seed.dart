import '../../core/constants/feature_codes.dart';
import '../../domain/entities/enterprise_plan.dart';

const enterprisePlans = [
  EnterprisePlan(planId: 'enterprise_50', nameZh: '企業授權 50 人以下', maxUsers: 50, annualPriceTwd: 60000, featureCodes: [FeatureCodes.enterpriseBinding, FeatureCodes.enterpriseTags, FeatureCodes.enterpriseEsgDashboard, FeatureCodes.serverSync], includesEsgDashboard: true, includesTagManagement: true, includesAnonymousExport: true, includesServerSync: true),
  EnterprisePlan(planId: 'enterprise_100', nameZh: '企業授權 100 人以下', maxUsers: 100, annualPriceTwd: 120000, featureCodes: [FeatureCodes.enterpriseBinding, FeatureCodes.enterpriseTags, FeatureCodes.enterpriseEsgDashboard, FeatureCodes.serverSync], includesEsgDashboard: true, includesTagManagement: true, includesAnonymousExport: true, includesServerSync: true),
  EnterprisePlan(planId: 'enterprise_custom', nameZh: '企業客製版', maxUsers: 999999, annualPriceTwd: 300000, featureCodes: [FeatureCodes.enterpriseBinding, FeatureCodes.enterpriseTags, FeatureCodes.enterpriseEsgDashboard, FeatureCodes.serverSync], includesEsgDashboard: true, includesTagManagement: true, includesAnonymousExport: true, includesServerSync: true),
];
