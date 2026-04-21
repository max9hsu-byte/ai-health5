class GeneItemDefinition {
  final String geneItemCode;
  final String groupCode;
  final String itemLabel;
  final String geneLocus;
  final String description;
  final String clinicalMeaning;
  final List<String> relatedHealthItemCodes;
  final List<String> ocrKeywords;
  final List<String> aliases;
  final bool supportsOCR;
  final bool supportsManualInput;
  final bool supportsCrossAnalysis;

  const GeneItemDefinition({
    required this.geneItemCode,
    required this.groupCode,
    required this.itemLabel,
    required this.geneLocus,
    required this.description,
    required this.clinicalMeaning,
    required this.relatedHealthItemCodes,
    required this.ocrKeywords,
    required this.aliases,
    required this.supportsOCR,
    required this.supportsManualInput,
    required this.supportsCrossAnalysis,
  });
}
