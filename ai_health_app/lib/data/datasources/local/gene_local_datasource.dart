import '../../../domain/entities/gene_record.dart';
import 'local_json_storage.dart';

class GeneLocalDatasource {
  static const _filename = 'gene_records.json';
  final LocalJsonStorage storage;

  GeneLocalDatasource(this.storage);

  Future<List<GeneRecord>> getAll() async {
    final data = await storage.readList(_filename);
    return data.map(GeneRecord.fromJson).toList();
  }

  Future<void> saveAll(List<GeneRecord> items) async {
    await storage.writeList(_filename, items.map((e) => e.toJson()).toList());
  }

  Future<void> add(GeneRecord item) async {
    final current = await getAll();
    current.insert(0, item);
    await saveAll(current);
  }
}
