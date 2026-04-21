class AppSettings {
  final String languageCode;
  final bool notificationEnabled;
  final bool aiAlertEnabled;
  final bool localEncryptionEnabled;
  final bool autoBackupEnabled;
  final bool esgSyncEnabled;
  final bool shareByEmailEnabled;
  final bool shareByBluetoothEnabled;
  final bool shareByServerEnabled;
  final bool darkModeEnabled;

  const AppSettings({
    required this.languageCode,
    required this.notificationEnabled,
    required this.aiAlertEnabled,
    required this.localEncryptionEnabled,
    required this.autoBackupEnabled,
    required this.esgSyncEnabled,
    required this.shareByEmailEnabled,
    required this.shareByBluetoothEnabled,
    required this.shareByServerEnabled,
    required this.darkModeEnabled,
  });

  Map<String, dynamic> toJson() => {
    'languageCode': languageCode,
    'notificationEnabled': notificationEnabled,
    'aiAlertEnabled': aiAlertEnabled,
    'localEncryptionEnabled': localEncryptionEnabled,
    'autoBackupEnabled': autoBackupEnabled,
    'esgSyncEnabled': esgSyncEnabled,
    'shareByEmailEnabled': shareByEmailEnabled,
    'shareByBluetoothEnabled': shareByBluetoothEnabled,
    'shareByServerEnabled': shareByServerEnabled,
    'darkModeEnabled': darkModeEnabled,
  };

  factory AppSettings.fromJson(Map<String, dynamic> json) => AppSettings(
    languageCode: json['languageCode'] as String,
    notificationEnabled: json['notificationEnabled'] as bool,
    aiAlertEnabled: json['aiAlertEnabled'] as bool,
    localEncryptionEnabled: json['localEncryptionEnabled'] as bool,
    autoBackupEnabled: json['autoBackupEnabled'] as bool,
    esgSyncEnabled: json['esgSyncEnabled'] as bool,
    shareByEmailEnabled: json['shareByEmailEnabled'] as bool,
    shareByBluetoothEnabled: json['shareByBluetoothEnabled'] as bool,
    shareByServerEnabled: json['shareByServerEnabled'] as bool,
    darkModeEnabled: json['darkModeEnabled'] as bool,
  );
}
