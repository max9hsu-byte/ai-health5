class AIAlert {
  final String id;
  final String title;
  final String level;
  final String summary;
  final String detail;
  final List<String> linkedHealthItemCodes;
  final List<String> linkedGeneLoci;

  const AIAlert({
    required this.id,
    required this.title,
    required this.level,
    required this.summary,
    required this.detail,
    required this.linkedHealthItemCodes,
    required this.linkedGeneLoci,
  });
}
