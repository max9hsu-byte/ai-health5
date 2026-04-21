import '../domain/entities/health_record.dart';

abstract class HealthRepository {
  Future<List<HealthRecord>> getAllRecords();
  Future<void> addRecord(HealthRecord record);
  Future<List<HealthRecord>> getRecordsByItemCode(String itemCode);
}
