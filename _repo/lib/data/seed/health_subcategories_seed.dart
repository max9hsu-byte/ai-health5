import '../../domain/entities/health_subcategory.dart';

const healthSubcategories = [
  HealthSubcategory(id: 'cbc', categoryCode: 'A', nameZh: '血液常規檢驗', nameEn: 'CBC', sortOrder: 1),
  HealthSubcategory(id: 'glucose', categoryCode: 'A', nameZh: '血糖檢查', nameEn: 'Glucose Test', sortOrder: 2),
  HealthSubcategory(id: 'lipid', categoryCode: 'A', nameZh: '血脂肪檢查', nameEn: 'Lipid Test', sortOrder: 3),
  HealthSubcategory(id: 'renal', categoryCode: 'A', nameZh: '腎功能檢查', nameEn: 'Renal Function', sortOrder: 4),
  HealthSubcategory(id: 'liver', categoryCode: 'A', nameZh: '肝功能檢查', nameEn: 'Liver Function', sortOrder: 5),
  HealthSubcategory(id: 'cancer_marker', categoryCode: 'A', nameZh: '防癌篩檢', nameEn: 'Cancer Marker', sortOrder: 6),
];
