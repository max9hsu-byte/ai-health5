import '../../../domain/entities/app_settings.dart';
import 'local_json_storage.dart';

class SettingsLocalDatasource {
  static const _filename = 'app_settings.json';
  final LocalJsonStorage storage;

  SettingsLocalDatasource(this.storage);

  Future<AppSettings?> getSettings() async {
    final map = await storage.readMap(_filename);
    if (map == null) return null;
    return AppSettings.fromJson(map);
  }

  Future<void> saveSettings(AppSettings settings) async {
    await storage.writeMap(_filename, settings.toJson());
  }
}
