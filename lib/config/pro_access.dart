/// Centralny przełącznik PRO. Ustaw [proFreeForAll] na `false`
/// (albo `proFreeForAll` / `freeProForEveryone` w `config/app_settings`),
/// żeby cofnąć darmowy start i wrócić do płatnej subskrypcji Google Play.
/// Konta bez opłaconego `isPro` wtedy znów widzą zwykłe konto / ekran abonamentu.
class ProAccess {
  ProAccess._();

  /// Lokalny fallback i domyślny start: brak dokumentu Firestore, błąd sieci, pierwsze otwarcie.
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
