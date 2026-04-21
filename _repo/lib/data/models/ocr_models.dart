class OCRRawLine {
  final String rawText;
  final int lineIndex;

  const OCRRawLine({
    required this.rawText,
    required this.lineIndex,
  });
}

class OCRMatchedItem {
  final String itemCode;
  final String matchedKeyword;
  final String rawLine;
  final String extractedValue;
  final String? extractedUnit;
  final double? extractedNumericValue;

  const OCRMatchedItem({
    required this.itemCode,
    required this.matchedKeyword,
    required this.rawLine,
    required this.extractedValue,
    this.extractedUnit,
    this.extractedNumericValue,
  });
}
