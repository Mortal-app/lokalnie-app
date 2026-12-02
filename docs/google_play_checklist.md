# Google Play Console — Lokalnie (`pl.patryk.lokalnie`)

Zestawienie do ręcznego przeklikania w konsoli. Źródło: aktualny kod w `lib/`, `pubspec.yaml`, `android/` i `firestore.rules`. Spark Firebase (0 zł) — bez Storage.

Ostatnia aktualizacja zestawienia: 2 grudnia 2026.

### Stan wydania `1.0.8+9`

| Temat | Status |
|---|---|
| Wersja | `pubspec.yaml` i `AppInfo`: **1.0.8+9** (`versionName` 1.0.8, `versionCode` 9). Application ID `pl.patryk.lokalnie`. Kody 4–8 są już zajęte w Play Console. |
| Podpis release | `android/app/build.gradle.kts` → `signingConfigs.release` z `android/key.properties` (`keyAlias=upload`, `storeFile=upload-keystore.jks` względem `android/app`). Brak pliku = błąd budowy, nie podpis debug. `key.properties` i `*.jks` są w `.gitignore`. |
| GPS / lokalizacja urządzenia | **Brak.** Manifest bez `ACCESS_FINE` / `ACCESS_COARSE`. Brak `geolocator`. `WidzewLocation.current()` w produkcji zwraca `unavailable`. Dzielnica i miejsce to pola tekstowe; Nominatim dostaje tylko wpisane `q`. UI nie pokazuje „Szukam GPS” ani opcjonalnego GPS. |
| Zdjęcia | Galeria: Android Photo Picker (`image_picker` 1.2.4 + `useAndroidPhotoPicker`). `READ_MEDIA_IMAGES` pochodziło z **własnego** `android/app/src/main/AndroidManifest.xml` (od kopii z 8.11.2026, na starą galerię `image_picker`) — **żaden plugin w `pubspec.yaml` go nie deklaruje**. W manifeście jest `tools:node="remove"`, więc scalony release **nie** ma tego uprawnienia. Miniaturka: `imageBase64` w Firestore. |
| GitHub Pages | Polityka z `/docs` na `main`. `docs/.nojekyll` wyłącza Jekyll (uniknięcie padu `jekyll-build-pages`). `docs/index.html` + `docs/privacy-policy.html` jako pliki statyczne: `https://mortal-app.github.io/lokalnie-app/privacy-policy.html`. |

---

## 1. Paczka do wgrania

| Pole | Wartość |
|---|---|
| Plik AAB | `c:\Users\Patryk\lokalnie_widzew\build\app\outputs\bundle\release\app-release.aab` |
| Ścieżka względna | `build\app\outputs\bundle\release\app-release.aab` |
| `versionName` | `1.0.8` |
| `versionCode` | `9` |
| Wersja pubspec | `1.0.8+9` |
| Application ID | `pl.patryk.lokalnie` |
| Nazwa | Lokalnie |
| Język karty | polski |
| Kategoria (propozycja) | Styl życia (ew. Dom) |
| Rozmiar ostatniego AAB | 70,1 MB (73 501 560 bajtów, 2 grudnia 2026) |

W Konsoli: **Testowanie i publikowanie → Produkcja** (albo test wewnętrzny) → **Utwórz nową wersję** → wgraj AAB.

---

## 2. Kontakt i polityka prywatności

| Pole w konsoli | Wklej |
|---|---|
| E-mail dewelopera / RODO | `sfgame1818@gmail.com` |
| Polityka prywatności | `https://mortal-app.github.io/lokalnie-app/privacy-policy.html` |
| Telefon | zostaw puste (w aplikacji nie ma numeru admina) |
| Strona | ten sam URL polityki |

Wklej URL polityki w **Store listing → Privacy policy** oraz w **Bezpieczeństwo danych**.

---

## 3. Krótki opis (max 80 znaków)

```
Ogłoszenia sąsiedzkie: Oddam/Kupię, fachowcy i sprawy z okolicy.
```

64 znaki.

---

## 4. Pełny opis

```
Lokalnie to tablica ogłoszeń sąsiedzkich. Przeglądaj i dodawaj wpisy z okolicy: Oddam/Kupię, fachowcy, złota rączka, remont, zgubione i znalezione, jedzenie, wydarzenia, alerty i inne sprawy osiedlowe.

Co możesz zrobić
• wystawić ogłoszenie z opcjonalnym zdjęciem
• zapisać ulubione, polubić wpis i dodać komentarz
• napisać do sąsiada — wiadomości zostają na Twoim telefonie
• zgłosić nieodpowiednią treść albo zablokować użytkownika
• przeglądać katalog fachowców i giełdę zleceń

Konto
Startujesz od razu, bez obowiązkowej rejestracji. Opcjonalnie połączysz Google albo e-mail i hasło, żeby odzyskać konto. Własne ogłoszenia edytujesz, oznaczasz jako zakończone i usuwasz z profilu. Całe konto i dane skasujesz w Ustawieniach.

Lokalnie PRO
Konto mieszkańca jest darmowe. Pakiet Lokalnie PRO jest dla fachowców: wizytówka w katalogu, telefon na profilu, alerty o zleceniach i odznaka. Opłatę rozlicza Google Play. Aplikacja nie zbiera danych karty płatniczej.

Prywatność
Brak reklamowej analityki i śledzenia lokalizacji urządzenia. Powiadomienia możesz wyłączyć w profilu.

Polityka prywatności: https://mortal-app.github.io/lokalnie-app/privacy-policy.html
Kontakt: sfgame1818@gmail.com
```

### Co nowego (1.0.8)

```
Zdjęcia z galerii przez systemowy Photo Picker — bez dostępu do całej galerii.
```

---

## 5. Bezpieczeństwo danych (Data safety)

**Czy aplikacja zbiera dane?** Tak  
**Sprzedajecie dane?** Nie  
**Reklamy / identyfikatory reklamowe / analityka reklamowa?** Nie  
**Szyfrowanie w transporcie?** Tak  
**Użytkownicy mogą poprosić o usunięcie?** Tak — Ustawienia → Usuń moje konto i dane

Udostępnianie stronom trzecim: **Nie** (Firebase Auth, Firestore, FCM i Play Billing działają jako procesorzy po stronie dewelopera).

| Typ danych | Zbierać | Wymagane | Cele | Źródło w kodzie |
|---|---|---|---|---|
| Lokalizacja przybliżona | **Nie** | — | — | brak `geolocator`, brak `ACCESS_FINE` / `ACCESS_COARSE` |
| Lokalizacja dokładna | **Nie** | — | — | j.w.; `WidzewLocation.current()` w produkcji zwraca unavailable |
| Imię | Tak | Nie | funkcja aplikacji | nazwa profilu, `authorName` ogłoszenia |
| Adres e-mail | Tak | Nie | konto | opcjonalna rejestracja e-mail+hasło albo Google Sign-In |
| Identyfikatory użytkownika | Tak | Tak (sesja chmury) | konto, funkcja | Firebase Auth `uid` (start anonimowy) |
| Zdjęcia | Tak | Nie | funkcja | miniaturka `imageBase64` w Firestore, &lt;150 KB; **bez** Firebase Storage |
| Nagrania głosowe | Tak | Nie | funkcja | notatka głosowa w czacie, **tylko lokalnie** |
| Inne treści UGC | Tak | Nie | funkcja | ogłoszenia, komentarze, zgłoszenia; czat na urządzeniu |
| Historia wyszukiwania | Tak | Nie | funkcja | SharedPreferences |
| Interakcje w aplikacji | Tak | Nie | funkcja | polubienia, zapisane, wyświetlenia (cudze wpisy zostają lokalnie) |
| Identyfikatory urządzenia | Tak | Nie | funkcja | token FCM; wyłączane przełącznikiem Powiadomienia |
| Historia zakupów | Tak | Nie | funkcja, konto | `isPro`, `proProductId`, `proExpiryAt` w `users/{uid}` |
| Dane karty / płatności | **Nie** | — | — | tylko Google Play Billing |
| Kontakty, kalendarz, zdrowie | **Nie** | — | — | brak uprawnień; dial/SMS przez intent |
| Dzienniki awarii / Analytics | **Nie** | — | — | brak Crashlytics i Firebase Analytics |

Uwaga: w konsoli zaznacz **brak lokalizacji** — zgodne z kodem i `docs/privacy-policy.html` (brak GPS; dzielnica to pole tekstowe).

---

## 6. Klasyfikacja wiekowa (IARC)

Aplikacja **nie jest grą**. Nie kieruj jej do dzieci (Families Policy).

| Pytanie | Odpowiedź |
|---|---|
| Przemoc, krew, groza | Nie |
| Treści seksualne / nagość jako funkcja | Nie |
| Wulgarny język jako funkcja | Nie |
| Narkotyki, alkohol, tytoń jako funkcja | Nie |
| Hazard | Nie |
| Zakupy cyfrowe | **Tak** — subskrypcja |
| Użytkownicy mogą tworzyć i widzieć treści innych | **Tak** |
| Użytkownicy mogą się komunikować | **Tak** (komentarze + czat lokalny) |
| Udostępnianie bieżącej lokalizacji GPS innym | **Nie** |
| Użytkownicy mogą podać dane kontaktowe (telefon w ogłoszeniu) | **Tak** |
| Nieograniczony internet (linki, przeglądarka) | **Tak** (polityka, share, dial/SMS) |
| Grupa docelowa | **18+** (albo min. 16+). Nie zaznaczaj poniżej 13 lat |

IARC podbije kategorię przez UGC i czat (często PEGI 12). To oczekiwane.

---

## 7. Treści generowane przez użytkowników (UGC)

| Pytanie | Zaznacz | W kodzie |
|---|---|---|
| Aplikacja zawiera UGC | **Tak** | tablica ogłoszeń |
| UGC to główny cel | **Tak** | |
| Użytkownicy widzą treści innych | **Tak** | Firestore `announcements` (sesja Auth, też anonimowa) |
| Użytkownicy mogą wchodzić w interakcje | **Tak** | komentarze, polubienia, czat, katalog |
| Można zgłosić treść | **Tak** | Zgłoś treść / Zgłoś nadużycie / Zgłoś nieaktualne |
| Powody zgłoszenia | Spam / Reklama, Treść obraźliwa, Oszustwo | `BoardSafety.reportReasons` → `content_reports` |
| Można zablokować użytkownika | **Tak** | karta, szczegóły, czat, lista rozmów |
| Moderacja | **Tak, mieszana** | filtr słów, lekka kontrola zdjęcia na urządzeniu, max 3 wpisy/dzień, ukrycie po 3 zgłoszeniach, usuwanie własnych wpisów |
| Kierowana do dzieci | **Nie** | |
| Kontakt do zgłoszeń | `sfgame1818@gmail.com` | |

Tekst procedur (gdy konsola prosi o opis):

```
Użytkownik zgłasza ogłoszenie (spam, treść obraźliwa, oszustwo) albo oznacza wpis jako nieaktualny. Zgłoszenie trafia do Firestore (content_reports). Po 3 zgłoszeniach wpis jest ukrywany na urządzeniu. Można zablokować autora (ogłoszenia i wiadomości znikają lokalnie). Publikację ograniczają filtr słów, kontrola zdjęcia, limit 3 ogłoszeń dziennie i cooldown. Właściciel edytuje i usuwa swoje wpisy. Konto i dane: Ustawienia → Usuń moje konto i dane. Zgłoszenia do sfgame1818@gmail.com.
```

---

## 8. Subskrypcje / zakupy w aplikacji

IAP **jest w kodzie** — zadeklaruj je, nawet przy darmowym starcie PRO (`freeProForEveryone`).

| Pole | Wartość z kodu |
|---|---|
| Czy są produkty w aplikacji? | **Tak** |
| Czy są subskrypcje? | **Tak** |
| Product ID | `lokalnie_pro_monthly` |
| Typ | Subskrypcja, okres miesięczny (`periodDays = 31`) |
| Tytuł | `Lokalnie PRO — fachowiec` |
| Cena orientacyjna | `19,99 zł / miesiąc` (faktyczną cenę ustawia Play) |
| Opis produktu | `Miesięczny abonament katalogu fachowców: wizytówka, numer telefonu, giełda zleceń i odznaka zaufania.` |
| Przywracanie zakupów | **Tak** (`onRestorePurchases`) |
| Darmowe konto mieszkańca | **Tak** — zakup nie jest wymagany do tablicy |
| `freeProForEveryone` | flaga w `config/app_settings`, tylko konsola Firebase (klient nie może jej zapisać). Brak dokumentu / offline = PRO włączone dla wszystkich. Zakup Play zostaje w kodzie. |

Tekst korzyści (karta subskrypcji):

```
Konto Fachowca PRO: wizytówka w katalogu, telefon na profilu, alerty o zleceniach z okolicy, przyjmowanie zapytań „Szukam fachowca” i odznaka zaufania. Konto mieszkańca pozostaje darmowe. Płatność wyłącznie przez Google Play.
```

W **Play Console → Monetize → Subscriptions** utwórz produkt o **dokładnie** ID `lokalnie_pro_monthly`. Inaczej aplikacja pokaże cenę orientacyjną i nie zacznie zakupu.

---

## 9. Uprawnienia (AndroidManifest)

Zaznacz w deklaracji uprawnień zgodnie z manifestem:

- `INTERNET`, `ACCESS_NETWORK_STATE`
- `POST_NOTIFICATIONS`
- `CAMERA` (opcjonalne zdjęcie z aparatu)
- `RECORD_AUDIO` (notatka głosowa w czacie)
- `com.android.vending.BILLING`

**Nie** ma `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, `READ_MEDIA_IMAGES` ani `READ_EXTERNAL_STORAGE`. Galeria idzie przez systemowy Android Photo Picker.

---

## 10. Co i tak trzeba kliknąć ręcznie

1. Wgrać AAB (`1.0.8+9`).
2. Utworzyć subskrypcję `lokalnie_pro_monthly`.
3. Wkleić krótki i pełny opis, e-mail i URL polityki.
4. Wypełnić Bezpieczeństwo danych, UGC, klasyfikację wiekową i IAP według sekcji 5–8.
5. Dodać ikonę, feature graphic i zrzuty ekranu.
6. Nie wdrażać Firebase Storage — Spark; zdjęcia są w dokumentach Firestore.
7. Przeklikać App content według **sekcji 11**.

Firebase: projekt `lokalnie-bff8b`, Auth e-mail/hasło i Google włączone, `firestore.rules` wdrożone. Klient nie zapisuje `freeProForEveryone` / `isAdmin` / `role`. Google Sign-In na Androidzie wymaga SHA-1/SHA-256 (debug + upload + ewentualnie Play App Signing) w aplikacji `pl.patryk.lokalnie`, potem nowego `google-services.json` z `oauth_client`. Plan Spark — bez Storage.

---

## 11. Gotowe odpowiedzi do przeklikania (App content)

Ścieżka w konsoli: **Zasady → Zawartość aplikacji** (Policy → App content).  
Polityka: `https://mortal-app.github.io/lokalnie-app/privacy-policy.html`  
Kontakt: `sfgame1818@gmail.com`

### 11.1 Bezpieczeństwo danych

| Krok | Kliknij / wpisz |
|---|---|
| Czy aplikacja zbiera dane użytkowników? | **Tak** |
| Czy sprzedajecie dane? | **Nie** |
| Czy dane są szyfrowane w przesyle (HTTPS / TLS)? | **Tak** (Firebase Auth, Firestore, FCM, Play Billing) |
| Czy użytkownik może poprosić o usunięcie danych? | **Tak** |
| Jak usunąć | W aplikacji: **Ustawienia → Usuń moje konto i dane**. Kasuje profil, ogłoszenia i wizytówkę w Firestore oraz sesję na telefonie. Dodatkowo: e-mail `sfgame1818@gmail.com` |
| Udostępnianie stronom trzecim | **Nie** (Google Firebase i Play Billing jako procesorzy) |
| Reklamy / identyfikatory reklamowe | **Nie** |
| URL polityki | `https://mortal-app.github.io/lokalnie-app/privacy-policy.html` |

Typy danych — **zbierane** (cel: funkcja aplikacji / konto; nie wymagane, o ile nie podano inaczej):

- Imię / nazwa wyświetlana (profil, autor ogłoszenia)
- Adres e-mail — tylko po opcjonalnej rejestracji e-mail+hasło albo logowaniu przez Google
- Identyfikatory użytkownika — Firebase `uid` (**wymagane** do tablicy w chmurze; start **anonimowy**)
- Zdjęcia — opcjonalna miniaturka `imageBase64` w dokumencie ogłoszenia, &lt;150 KB; **brak Firebase Storage**
- Nagrania głosowe — notatka w czacie, **tylko na urządzeniu**
- Inne treści UGC — ogłoszenia, komentarze, zgłoszenia; czat lokalnie
- Historia wyszukiwania — lokalnie
- Interakcje w aplikacji — polubienia, zapisane, wyświetlenia
- Identyfikatory urządzenia — token FCM (wyłączany przełącznikiem Powiadomienia)
- Historia zakupów — `isPro` + produkt `lokalnie_pro_monthly` w `users/{uid}`

Typy danych — **nie zbierane**: lokalizacja GPS, dane karty, kontakty, kalendarz, zdrowie, Crashlytics, Analytics, reklamy.

W deklaracji zdjęć zaznacz, że pliki idą do Firestore jako Base64, nie do Storage.

### 11.2 Treści generowane przez użytkowników (UGC)

| Krok | Kliknij / wpisz |
|---|---|
| Aplikacja zawiera UGC | **Tak** |
| UGC to główny cel | **Tak** (tablica ogłoszeń sąsiedzkich) |
| Użytkownicy widzą treści innych | **Tak** |
| Użytkownicy mogą się komunikować | **Tak** (komentarze, czat lokalny) |
| Można zgłosić nieodpowiednią treść | **Tak** — Zgłoś treść / Zgłoś nadużycie / Zgłoś nieaktualne |
| Powody zgłoszenia | Spam / Reklama, Treść obraźliwa, Oszustwo |
| Zgłoszenia trafiają do | Firestore `content_reports` |
| Można zablokować użytkownika | **Tak** |
| Moderacja | **Tak** — filtr zakazanych słów, kontrola zdjęcia na urządzeniu, max 3 ogłoszenia/dzień, ukrycie po 3 zgłoszeniach, usuwanie własnych wpisów |
| Kierowana do dzieci | **Nie** |
| Kontakt do zgłoszeń | `sfgame1818@gmail.com` |

Tekst procedur (gdy konsola wymaga opisu):

```
Użytkownik zgłasza ogłoszenie (spam, treść obraźliwa, oszustwo) albo oznacza wpis jako nieaktualny. Zgłoszenie trafia do Firestore (content_reports). Po 3 zgłoszeniach wpis jest ukrywany na urządzeniu. Można zablokować autora. Publikację ograniczają filtr słów, kontrola zdjęcia, limit 3 ogłoszeń dziennie i cooldown. Właściciel edytuje i usuwa swoje wpisy. Konto: Ustawienia → Usuń moje konto i dane. Zgłoszenia: sfgame1818@gmail.com.
```

### 11.3 Dostęp do aplikacji (testowanie / recenzja)

Recenzent Play **nie potrzebuje loginu ani hasła**.

| Krok | Kliknij / wpisz |
|---|---|
| Czy cała aplikacja jest dostępna bez specjalnego dostępu? | **Tak** |
| Czy wymagane jest konto / logowanie do recenzji? | **Nie** |
| Instrukcja dla recenzenta | Zainstaluj i otwórz. Przy starcie Firebase sam tworzy sesję anonimową (`signInAnonymously`). Tablica, dodawanie ogłoszenia, zgłoszenia i czat działają bez e-maila. Opcjonalne konto e-mail+hasło albo **Kontynuuj z Google** jest w **Profil → Konto** — nie jest potrzebne do testu. |
| Login testowy | **nie dotyczy** — nie dodawaj danych logowania |
| PRO / katalog fachowca | Flaga `config/app_settings.freeProForEveryone` (domyślnie **tak**, gdy brak dokumentu lub offline) odblokowuje PRO bez zakupu. Zakup `lokalnie_pro_monthly` zostaje w kodzie. |

Nie zaznaczaj „część funkcji wymaga logowania” tylko dlatego, że Firestore sprawdza `request.auth != null` — sesja jest zakładana automatycznie.

### 11.4 Reklamy i zakupy w aplikacji

| Krok | Kliknij / wpisz |
|---|---|
| Czy aplikacja zawiera reklamy? | **Nie** |
| AdMob / sieć reklamowa / ID reklamy | **Nie** (brak w `pubspec.yaml` i `lib/`) |
| Czy są produkty w aplikacji? | **Tak** |
| Czy są subskrypcje? | **Tak** |
| Product ID | `lokalnie_pro_monthly` |
| Typ | subskrypcja miesięczna |
| Tytuł | Lokalnie PRO — fachowiec |
| Cena (Play ustala właściwą) | orientacyjnie 19,99 zł / miesiąc |
| Czy zakup jest wymagany do korzystania z tablicy? | **Nie** — konto mieszkańca jest darmowe |
| `freeProForEveryone` | zdalna flaga startu; klient **nie może** jej zapisać (`firestore.rules`). Brak dokumentu = PRO dla wszystkich |
| Przywracanie zakupów | **Tak** |
| Dane karty w aplikacji | **Nie** — wyłącznie Google Play Billing |

Deklaracja w **Monetyzacja → Produkty / Subskrypcje**: utwórz produkt o ID **dokładnie** `lokalnie_pro_monthly`. W **Zawartość aplikacji → Reklamy** zostaw „Nie”. W **Bezpieczeństwo danych** nie zaznaczaj celów reklamowych.
