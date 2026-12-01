import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../models/app_remote_settings.dart';
import '../utils/flutter_runtime.dart';
import '../utils/privacy_log.dart';

/// Odczyt `config/app_settings`. Brak dokumentu, błąd i tryb offline = PRO za 0 zł.
class AppSettingsFirestore {
  static const collection = AppRemoteSettings.collection;
  static const documentId = AppRemoteSettings.documentId;

  @visibleForTesting
  static bool? debugFreeProForEveryone;

  static bool get currentFreePro => debugFreeProForEveryone ?? true;

  static Future<bool> loadFreeProForEveryone({
    Future<Map<String, dynamic>?> Function()? fetchDoc,
  }) async {
    if (fetchDoc == null && debugFreeProForEveryone != null) {
      return debugFreeProForEveryone!;
    }
    if (fetchDoc == null && isFlutterWidgetTest) return currentFreePro;
    try {
      final data = fetchDoc != null ? await fetchDoc() : await _readDoc();
      return AppRemoteSettings.fromJson(data).freeProForEveryone;
    } catch (error) {
      PrivacyLog.debug('app_settings read FAILED', error);
      return true;
    }
  }

  static Future<Map<String, dynamic>?> _readDoc() async {
    final snap = await FirebaseFirestore.instance
        .collection(collection)
        .doc(documentId)
        .get();
    if (!snap.exists) return null;
    return snap.data();
  }
}
