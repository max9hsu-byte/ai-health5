import '../../domain/entities/gene_record.dart';
import '../../repositories/gene_repository.dart';
import '../datasources/local/gene_local_datasource.dart';

class GeneRepositoryImpl implements GeneRepository {
  final GeneLocalDatasource datasource;

  GeneRepositoryImpl(this.datasource);

  @override
  Future<void> addGeneRecord(GeneRecord record) => datasource.add(record);

  @override
  Future<List<GeneRecord>> getAllGeneRecords() => datasource.getAll();

  @override
  Future<List<GeneRecord>> getRecordsByGeneItemCode(String geneItemCode) async {
    final all = await datasource.getAll();
    return all.where((e) => e.geneItemCode == geneItemCode).toList()
      ..sort((a, b) => b.recordDate.compareTo(a.recordDate));
  }
}
