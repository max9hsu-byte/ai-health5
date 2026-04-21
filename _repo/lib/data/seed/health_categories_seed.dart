import '../../domain/entities/health_category.dart';

const healthCategories = [
  HealthCategory(code: 'A', nameZh: '常規血液檢查', nameEn: 'Routine Blood Test', sortOrder: 1, enabled: true),
  HealthCategory(code: 'B', nameZh: '進階血液檢查', nameEn: 'Advanced Blood Test', sortOrder: 2, enabled: true),
  HealthCategory(code: 'C', nameZh: '特定血液檢查', nameEn: 'Specific Blood Test', sortOrder: 3, enabled: true),
  HealthCategory(code: 'D', nameZh: '癌症篩檢', nameEn: 'Cancer Screening', sortOrder: 4, enabled: true),
  HealthCategory(code: 'E', nameZh: '基因檢測', nameEn: 'Genetic Test', sortOrder: 5, enabled: true),
];
