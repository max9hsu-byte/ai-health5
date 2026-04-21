class HealthRecord {
  final String id;
  final String category;
  final String subcategory;
  final String itemCode;
  final String itemName;
  final double value;
  final String unit;
  final String? normalRange;
  final DateTime recordDate;
  final String sourceType;
  final String? note;

  const HealthRecord({
    required this.id,
    required this.category,
    required this.subcategory,
    required this.itemCode,
    required this.itemName,
    required this.value,
    required this.unit,
    this.normalRange,
    required this.recordDate,
    required this.sourceType,
    this.note,
  });
}
