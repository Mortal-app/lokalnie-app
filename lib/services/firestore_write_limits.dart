/// Limity pól zgodne z `firestore.rules` (Spark, bez Cloud Functions).
class FirestoreWriteLimits {
  static const title = 200;
  static const category = 80;
  static const subDistrict = 120;
  static const description = 4000;
  static const authorName = 80;
  static const price = 80;
  static const time = 40;
  static const imageBase64 = 220000;
  static const reportReason = 120;
  static const reportTitle = 200;
  static const announcementId = 120;
  static const fcmToken = 4096;
  static const email = 120;
  static const displayName = 80;
  static const authProvider = 40;
  static const chatMessage = 2000;
  static const feedbackMessage = 2000;
  static const comments = 40;
  static const proProductId = 'lokalnie_pro_monthly';

  static const titleTooLong = 'Tytuł jest za długi (maks. 200 znaków).';
  static const descriptionTooLong = 'Opis jest za długi (maks. 4000 znaków).';
  static const chatTooLong = 'Wiadomość jest za długa (maks. 2000 znaków).';

  static String clip(String value, int max) {
    final trimmed = value.trim();
    if (trimmed.length <= max) return trimmed;
    return trimmed.substring(0, max);
  }

  static String? clipOrNull(String? value, int max) {
    if (value == null) return null;
    final clipped = clip(value, max);
    return clipped.isEmpty ? null : clipped;
  }
}

/// Blokuje drugie wywołanie, zanim skończy się pierwsze (dwuklik / Enter+tap).
class OnceSubmitGuard {
  var _busy = false;

  bool get isBusy => _busy;

  bool tryStart() {
    if (_busy) return false;
    _busy = true;
    return true;
  }

  void finish() {
    _busy = false;
  }
}
