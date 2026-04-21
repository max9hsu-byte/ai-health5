class HealthItemDefinition {
  final String itemCode;
  final String categoryCode;
  final String subcategoryId;
  final String nameZh;
  final String nameEn;
  final String shortName;
  final String unit;
  final String? normalRangeText;
  final double? normalMin;
  final double? normalMax;
  final String? description;
  final String? clinicalMeaning;
  final bool supportsChart;
  final bool supportsOCR;
  final bool supportsManualInput;
  final bool supportsBluetooth;
  final List<String> ocrKeywords;
  final List<String> aliases;

  const HealthItemDefinition({
    required this.itemCode,
    required this.categoryCode,
    required this.subcategoryId,
    required this.nameZh,
    required this.nameEn,
    required this.shortName,
    required this.unit,
    this.normalRangeText,
    this.normalMin,
    this.normalMax,
    this.description,
    this.clinicalMeaning,
    required this.supportsChart,
    required this.supportsOCR,
    required this.supportsManualInput,
    required this.supportsBluetooth,
    required this.ocrKeywords,
    required this.aliases,
  });
}
