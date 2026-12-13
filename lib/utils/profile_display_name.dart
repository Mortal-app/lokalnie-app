/// Nazwa pod avatarem na Profilu — spójna ze statusem konta.
class ProfileDisplayName {
  ProfileDisplayName._();

  static const Set<String> placeholders = {
    'Sąsiad',
    'Sąsiadka',
    'Neighbor',
    'Gość',
    'Guest',
    'Гість',
    'Użytkownik',
    'User',
    'Користувач',
  };

  static bool isCustom(String name) {
    final trimmed = name.trim();
    return trimmed.isNotEmpty && !placeholders.contains(trimmed);
  }

  static bool isSignedIn({
    required bool isAnonymous,
    required String email,
  }) {
    return !isAnonymous && email.trim().isNotEmpty;
  }

  static String emailLocalPart(String email) {
    final trimmed = email.trim();
    final at = trimmed.indexOf('@');
    if (at <= 0) return '';
    return trimmed.substring(0, at);
  }

  static String resolve({
    required bool isAnonymous,
    required String email,
    required String storedName,
    required String guestLabel,
    required String userFallback,
  }) {
    if (!isSignedIn(isAnonymous: isAnonymous, email: email)) {
      return isCustom(storedName) ? storedName.trim() : guestLabel;
    }
    if (isCustom(storedName)) return storedName.trim();
    final local = emailLocalPart(email);
    if (local.isNotEmpty) return local;
    return userFallback;
  }
}
