import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class LocalJsonStorage {
  Future<File> _getFile(String filename) async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$filename');
  }

  Future<List<Map<String, dynamic>>> readList(String filename) async {
    final file = await _getFile(filename);
    if (!await file.exists()) {
      await file.writeAsString(jsonEncode([]));
      return [];
    }
    final content = await file.readAsString();
    if (content.trim().isEmpty) return [];
    final decoded = jsonDecode(content) as List<dynamic>;
    return decoded.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  Future<void> writeList(String filename, List<Map<String, dynamic>> data) async {
    final file = await _getFile(filename);
    await file.writeAsString(const JsonEncoder.withIndent('  ').convert(data));
  }

  Future<Map<String, dynamic>?> readMap(String filename) async {
    final file = await _getFile(filename);
    if (!await file.exists()) return null;
    final content = await file.readAsString();
    if (content.trim().isEmpty) return null;
    return Map<String, dynamic>.from(jsonDecode(content) as Map);
  }

  Future<void> writeMap(String filename, Map<String, dynamic> data) async {
    final file = await _getFile(filename);
    await file.writeAsString(const JsonEncoder.withIndent('  ').convert(data));
  }
}
