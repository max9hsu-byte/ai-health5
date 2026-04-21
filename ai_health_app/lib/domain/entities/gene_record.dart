class GeneRecord {
  final String id;
  final String geneItemCode;
  final String genotype;
  final String riskLevel;
  final String resultText;
  final DateTime recordDate;
  final String sourceType;
  final String? imagePath;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;

  const GeneRecord({
    required this.id,
    required this.geneItemCode,
    required this.genotype,
    required this.riskLevel,
    required this.resultText,
    required this.recordDate,
    required this.sourceType,
    this.imagePath,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'geneItemCode': geneItemCode,
    'genotype': genotype,
    'riskLevel': riskLevel,
    'resultText': resultText,
    'recordDate': recordDate.toIso8601String(),
    'sourceType': sourceType,
    'imagePath': imagePath,
    'note': note,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory GeneRecord.fromJson(Map<String, dynamic> json) => GeneRecord(
    id: json['id'] as String,
    geneItemCode: json['geneItemCode'] as String,
    genotype: json['genotype'] as String,
    riskLevel: json['riskLevel'] as String,
    resultText: json['resultText'] as String,
    recordDate: DateTime.parse(json['recordDate'] as String),
    sourceType: json['sourceType'] as String,
    imagePath: json['imagePath'] as String?,
    note: json['note'] as String?,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );
}
