import 'package:shared_preferences/shared_preferences.dart';

import '../models/widzew_skin.dart';

/// Osobny, mały klucz — nie zależy od zapisu całego [AppSnapshot].
class ThemeSkinStore {
  static const prefsKey = 'widzew_skin';

  static Future<WidzewSkin?> loadSaved() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final raw = preferences.getString(prefsKey);
      if (raw == null || raw.trim().isEmpty) return null;
      return WidzewSkinX.fromStorage(raw);
    } catch (_) {
      return null;
    }
  }

  static Future<void> save(WidzewSkin skin) async {
    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString(prefsKey, skin.name);
    } catch (_) {}
  }
}
