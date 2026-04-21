import '../domain/entities/gene_record.dart';

abstract class GeneRepository {
  Future<List<GeneRecord>> getAllGeneRecords();
  Future<void> addGeneRecord(GeneRecord record);
  Future<List<GeneRecord>> getRecordsByGeneItemCode(String geneItemCode);
}
