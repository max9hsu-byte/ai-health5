import '../../../domain/entities/health_record.dart';
import 'local_json_storage.dart';

class HealthLocalDatasource {
  static const _filename = 'health_records.json';
  final LocalJsonStorage storage;

  HealthLocalDatasource(this.storage);

  Future<List<HealthRecord>> getAll() async {
    final data = await storage.readList(_filename);
    return data.map(HealthRecord.fromJson).toList();
  }

  Future<void> saveAll(List<HealthRecord> items) async {
    await storage.writeList(_filename, items.map((e) => e.toJson()).toList());
  }

  Future<void> add(HealthRecord item) async {
    final current = await getAll();
    current.insert(0, item);
    await saveAll(current);
  }
}
