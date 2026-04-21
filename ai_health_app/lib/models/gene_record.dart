class GeneRecord {
  final String id;
  final String group;
  final String itemLabel;
  final String geneLocus;
  final String genotype;
  final String riskLevel;
  final String description;
  final DateTime recordDate;

  const GeneRecord({
    required this.id,
    required this.group,
    required this.itemLabel,
    required this.geneLocus,
    required this.genotype,
    required this.riskLevel,
    required this.description,
    required this.recordDate,
  });
}
