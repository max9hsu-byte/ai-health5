import '../../domain/entities/health_record.dart';
import '../../repositories/health_repository.dart';
import '../datasources/local/health_local_datasource.dart';

class HealthRepositoryImpl implements HealthRepository {
  final HealthLocalDatasource datasource;

  HealthRepositoryImpl(this.datasource);

  @override
  Future<void> addRecord(HealthRecord record) => datasource.add(record);

  @override
  Future<List<HealthRecord>> getAllRecords() => datasource.getAll();

  @override
  Future<List<HealthRecord>> getRecordsByItemCode(String itemCode) async {
    final all = await datasource.getAll();
    return all.where((e) => e.itemCode == itemCode).toList()
      ..sort((a, b) => b.recordDate.compareTo(a.recordDate));
  }
}
