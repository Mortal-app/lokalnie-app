/// Centralny przełącznik PRO. Ustaw [proFreeForAll] na `false`,
/// żeby wrócić do płatnej subskrypcji Google Play.
class ProAccess {
  ProAccess._();

  /// Lokalny fallback: brak dokumentu Firestore, błąd sieci, pierwsze otwarcie.
  static const bool proFreeForAll = true;

  static const banner =
      'Teraz abonament PRO jest za darmo dla wszystkich! Korzystaj z funkcji bez opłat.';

  static bool hasProAccess({
    required bool paidActive,
    bool? proFreeForAll,
  }) {
    return (proFreeForAll ?? ProAccess.proFreeForAll) || paidActive;
  }
}
