import '../../domain/entities/app_settings.dart';
import '../../repositories/settings_repository.dart';
import '../datasources/local/settings_local_datasource.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDatasource datasource;

  SettingsRepositoryImpl(this.datasource);

  @override
  Future<AppSettings?> getSettings() => datasource.getSettings();

  @override
  Future<void> saveSettings(AppSettings settings) => datasource.saveSettings(settings);
}
