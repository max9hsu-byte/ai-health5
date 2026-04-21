class HealthRecord {
  final String id;
  final String itemCode;
  final String valueRaw;
  final double? valueNum;
  final String unit;
  final DateTime recordDate;
  final String sourceType;
  final String? note;
  final bool isAbnormal;
  final String? abnormalLevel;
  final String? imagePath;
  final DateTime createdAt;
  final DateTime updatedAt;

  const HealthRecord({
    required this.id,
    required this.itemCode,
    required this.valueRaw,
    this.valueNum,
    required this.unit,
    required this.recordDate,
    required this.sourceType,
    this.note,
    required this.isAbnormal,
    this.abnormalLevel,
    this.imagePath,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'itemCode': itemCode,
    'valueRaw': valueRaw,
    'valueNum': valueNum,
    'unit': unit,
    'recordDate': recordDate.toIso8601String(),
    'sourceType': sourceType,
    'note': note,
    'isAbnormal': isAbnormal,
    'abnormalLevel': abnormalLevel,
    'imagePath': imagePath,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory HealthRecord.fromJson(Map<String, dynamic> json) => HealthRecord(
    id: json['id'] as String,
    itemCode: json['itemCode'] as String,
    valueRaw: json['valueRaw'] as String,
    valueNum: (json['valueNum'] as num?)?.toDouble(),
    unit: json['unit'] as String,
    recordDate: DateTime.parse(json['recordDate'] as String),
    sourceType: json['sourceType'] as String,
    note: json['note'] as String?,
    isAbnormal: json['isAbnormal'] as bool,
    abnormalLevel: json['abnormalLevel'] as String?,
    imagePath: json['imagePath'] as String?,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );
}
