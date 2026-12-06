import 'package:shared_preferences/shared_preferences.dart';

/// Zapamiętuje e-mail i nazwę na tablicy. Hasła nie zapisujemy —
/// w projekcie nie ma `flutter_secure_storage`.
class LoginRememberStore {
  static const rememberKey = 'lokalnie_remember_login';
  static const emailKey = 'lokalnie_remember_email';
  static const nameKey = 'lokalnie_remember_display_name';

  static const defaultRemember = true;

  static Future<({bool remember, String email, String name})> load() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final remember = preferences.getBool(rememberKey) ?? defaultRemember;
      if (!remember) {
        return (remember: false, email: '', name: '');
      }
      return (
        remember: true,
        email: preferences.getString(emailKey)?.trim() ?? '',
        name: preferences.getString(nameKey)?.trim() ?? '',
      );
    } catch (_) {
      return (remember: defaultRemember, email: '', name: '');
    }
  }

  static Future<void> save({
    required String email,
    required String name,
  }) async {
    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setBool(rememberKey, true);
      await preferences.setString(emailKey, email.trim());
      await preferences.setString(nameKey, name.trim());
    } catch (_) {}
  }

  static Future<void> clear() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setBool(rememberKey, false);
      await preferences.remove(emailKey);
      await preferences.remove(nameKey);
    } catch (_) {}
  }
}
