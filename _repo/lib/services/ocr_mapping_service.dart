import '../data/models/ocr_models.dart';
import '../domain/entities/gene_item_definition.dart';
import '../domain/entities/gene_record.dart';
import '../domain/entities/health_item_definition.dart';
import '../domain/entities/health_record.dart';

class OCRMappingService {
  List<OCRMatchedItem> mapHealthReport({
    required List<OCRRawLine> lines,
    required List<HealthItemDefinition> itemDefinitions,
  }) {
    final results = <OCRMatchedItem>[];
    final seen = <String>{};

    for (final line in lines) {
      final normalized = line.rawText.toLowerCase();
      for (final item in itemDefinitions) {
        final keywords = [...item.ocrKeywords, ...item.aliases];
        for (final keyword in keywords) {
          if (keyword.trim().isEmpty) continue;
          if (normalized.contains(keyword.toLowerCase())) {
            final number = _extractFirstNumber(line.rawText);
            final unit = _extractUnit(line.rawText, item.unit);
            final key = '${item.itemCode}-${line.lineIndex}';
            if (seen.contains(key)) continue;
            seen.add(key);
            results.add(
              OCRMatchedItem(
                itemCode: item.itemCode,
                matchedKeyword: keyword,
                rawLine: line.rawText,
                extractedValue: number ?? '',
                extractedUnit: unit,
                extractedNumericValue: number != null ? double.tryParse(number) : null,
              ),
            );
            break;
          }
        }
      }
    }
    return results;
  }

  List<HealthRecord> toHealthRecords({
    required List<OCRMatchedItem> matches,
    required DateTime recordDate,
    Map<String, String>? itemDefaultUnits,
  }) {
    return matches.map((m) {
      final unit = m.extractedUnit ?? itemDefaultUnits?[m.itemCode] ?? '';
      return HealthRecord(
        id: '${m.itemCode}-${recordDate.microsecondsSinceEpoch}',
        itemCode: m.itemCode,
        valueRaw: m.extractedValue,
        valueNum: m.extractedNumericValue,
        unit: unit,
        recordDate: recordDate,
        sourceType: 'ocr',
        note: m.rawLine,
        isAbnormal: false,
        abnormalLevel: null,
        imagePath: null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    }).toList();
  }

  List<GeneRecord> mapGeneReport({
    required List<OCRRawLine> lines,
    required List<GeneItemDefinition> geneDefinitions,
    required DateTime recordDate,
  }) {
    final results = <GeneRecord>[];
    final seen = <String>{};

    for (final line in lines) {
      final normalized = line.rawText.toLowerCase();
      for (final item in geneDefinitions) {
        final keywords = [item.itemLabel, item.geneLocus, ...item.ocrKeywords, ...item.aliases];
        final matched = keywords.any((k) => normalized.contains(k.toLowerCase()));
        if (!matched) continue;

        final genotype = _extractGenotype(line.rawText);
        final risk = _extractRisk(line.rawText);
        final key = '${item.geneItemCode}-${line.lineIndex}';
        if (seen.contains(key)) continue;
        seen.add(key);

        results.add(
          GeneRecord(
            id: '${item.geneItemCode}-${recordDate.microsecondsSinceEpoch}',
            geneItemCode: item.geneItemCode,
            genotype: genotype ?? '',
            riskLevel: risk ?? 'unknown',
            resultText: line.rawText,
            recordDate: recordDate,
            sourceType: 'ocr',
            imagePath: null,
            note: null,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        );
        break;
      }
    }
    return results;
  }

  String? _extractFirstNumber(String input) {
    final match = RegExp(r'\b\d+(?:\.\d+)?\b').firstMatch(input);
    return match?.group(0);
  }

  String? _extractUnit(String input, String defaultUnit) {
    if (defaultUnit.isNotEmpty && input.toLowerCase().contains(defaultUnit.toLowerCase())) {
      return defaultUnit;
    }
    final unitMatch = RegExp(r'(mg/dL|g/dL|U/L|ng/mL|U/mL|%|fL|pg|uIU/mL|10\^3/uL|10\^6/uL)', caseSensitive: false).firstMatch(input);
    return unitMatch?.group(0) ?? (defaultUnit.isNotEmpty ? defaultUnit : null);
  }

  String? _extractGenotype(String input) {
    final match = RegExp(r'\b([ACGT]{2}|E\d/E\d|E\dE\d)\b', caseSensitive: false).firstMatch(input);
    return match?.group(0);
  }

  String? _extractRisk(String input) {
    if (input.contains('高')) return 'high';
    if (input.contains('中')) return 'medium';
    if (input.contains('低')) return 'low';
    final lower = input.toLowerCase();
    if (lower.contains('high')) return 'high';
    if (lower.contains('medium')) return 'medium';
    if (lower.contains('low')) return 'low';
    return null;
  }
}
