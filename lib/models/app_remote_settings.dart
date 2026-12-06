import '../config/pro_access.dart';

/// Zdalna konfiguracja aplikacji (`config/app_settings`, `config/app`, `app_config/pro`).
class AppRemoteSettings {
  static const collection = 'config';
  static const documentId = 'app_settings';
  static const freeProField = 'freeProForEveryone';
  static const proFreeForAllField = 'proFreeForAll';
  static const launchBanner = ProAccess.banner;

  final bool freeProForEveryone;

  const AppRemoteSettings({this.freeProForEveryone = ProAccess.proFreeForAll});

  bool get proFreeForAll => freeProForEveryone;

  static const missingOrOffline = AppRemoteSettings();

  factory AppRemoteSettings.fromJson(Map<String, dynamic>? json) {
    if (json == null) return missingOrOffline;
    final named = _asBool(json[proFreeForAllField]);
    final legacy = _asBool(json[freeProField]);
    if (named == false || legacy == false) {
      return const AppRemoteSettings(freeProForEveryone: false);
    }
    if (named == true || legacy == true) {
      return const AppRemoteSettings(freeProForEveryone: true);
    }
    return missingOrOffline;
  }

  static bool? _asBool(Object? value) {
    if (value is bool) return value;
    return null;
  }
}
