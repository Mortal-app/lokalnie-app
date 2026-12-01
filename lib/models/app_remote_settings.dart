/// Zdalna konfiguracja aplikacji z `config/app_settings` (Spark, bez Storage).
class AppRemoteSettings {
  static const collection = 'config';
  static const documentId = 'app_settings';
  static const freeProField = 'freeProForEveryone';
  static const launchBanner =
      'Funkcje PRO są obecnie odblokowane bezpłatnie dla wszystkich na start.';

  final bool freeProForEveryone;

  const AppRemoteSettings({this.freeProForEveryone = true});

  static const missingOrOffline = AppRemoteSettings();

  factory AppRemoteSettings.fromJson(Map<String, dynamic>? json) {
    if (json == null || !json.containsKey(freeProField)) {
      return missingOrOffline;
    }
    return AppRemoteSettings(freeProForEveryone: json[freeProField] != false);
  }
}
