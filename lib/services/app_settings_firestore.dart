import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../config/pro_access.dart';
import '../models/app_remote_settings.dart';
import '../utils/flutter_runtime.dart';
import '../utils/privacy_log.dart';

/// Odczyt flagi PRO. Brak dokumentu, błąd i tryb offline = [ProAccess.proFreeForAll].
class AppSettingsFirestore {
  static const collection = AppRemoteSettings.collection;
  static const documentId = AppRemoteSettings.documentId;

  static const _sources = <(String, String)>[
    (AppRemoteSettings.collection, AppRemoteSettings.documentId),
    ('config', 'app'),
    ('app_config', 'pro'),
  ];

  @visibleForTesting
  static bool? debugFreeProForEveryone;

  static bool get currentFreePro =>
      debugFreeProForEveryone ?? ProAccess.proFreeForAll;

  static Future<bool> loadFreeProForEveryone({
    Future<Map<String, dynamic>?> Function()? fetchDoc,
  }) async {
    if (fetchDoc == null && debugFreeProForEveryone != null) {
      return debugFreeProForEveryone!;
    }
    if (fetchDoc == null && isFlutterWidgetTest) return currentFreePro;
    try {
      final data = fetchDoc != null ? await fetchDoc() : await _readDoc();
      return AppRemoteSettings.fromJson(data).proFreeForAll;
    } catch (error) {
      PrivacyLog.debug('app_settings read FAILED', error);
      return ProAccess.proFreeForAll;
    }
  }

  static Future<Map<String, dynamic>?> _readDoc() async {
    for (final source in _sources) {
      final snap = await FirebaseFirestore.instance
          .collection(source.$1)
          .doc(source.$2)
          .get();
      if (!snap.exists) continue;
      final data = snap.data();
      if (data == null || data.isEmpty) continue;
      return data;
    }
    return null;
  }
}
