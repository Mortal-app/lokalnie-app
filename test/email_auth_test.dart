import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/main.dart';
import 'package:lokalnie_widzew/services/app_store.dart';
import 'package:lokalnie_widzew/services/email_auth_service.dart';
import 'package:lokalnie_widzew/services/firebase_session.dart';
import 'package:lokalnie_widzew/services/google_auth_service.dart';
import 'package:lokalnie_widzew/services/network_gate.dart';
import 'package:lokalnie_widzew/widgets/account_section.dart';
import 'package:shared_preferences/shared_preferences.dart';

void _enlarge(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Widget _host() {
  return AppLocalizations(
    locale: AppLocale.pl,
    child: MaterialApp(
      home: Scaffold(
        body: StatefulBuilder(
          builder: (context, setState) {
            return AccountSection(
              isAnonymous: FirebaseSession.isAnonymous,
              email: FirebaseSession.email,
              currentDisplayName: 'Sąsiad',
              onSessionChanged: () => setState(() {}),
            );
          },
        ),
      ),
    ),
  );
}

Future<void> _fillGuestForm(
  WidgetTester tester, {
  required String email,
  required String password,
  String name = '',
}) async {
  await tester.enterText(find.byKey(const ValueKey('account-email-field')), email);
  await tester.enterText(
    find.byKey(const ValueKey('account-password-field')),
    password,
  );
  if (name.isNotEmpty) {
    await tester.enterText(find.byKey(const ValueKey('account-name-field')), name);
  }
  await tester.pump();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    EmailAuthService.resetDebug();
    GoogleAuthService.clearDebugAccount();
  });

  tearDown(() {
    EmailAuthService.resetDebug();
    GoogleAuthService.clearDebugAccount();
  });

  test('validation covers empty, invalid email and weak password', () {
    expect(
      EmailAuthService.validate(email: '', password: 'secret1'),
      'Podaj adres e-mail.',
    );
    expect(
      EmailAuthService.validate(email: 'nie-mail', password: 'secret1'),
      'Podaj prawidłowy adres e-mail.',
    );
    expect(
      EmailAuthService.validate(email: 'a@b.pl', password: '123'),
      'Hasło musi mieć co najmniej 6 znaków.',
    );
    expect(EmailAuthService.validate(email: 'a@b.pl', password: 'secret1'), isNull);
  });

  test('auth error codes stay in Polish', () {
    expect(
      EmailAuthService.messageFor('email-already-in-use'),
      contains('e-mail jest już zajęty'),
    );
    expect(EmailAuthService.messageFor('weak-password'), contains('za słabe'));
    expect(
      EmailAuthService.messageFor('invalid-credential'),
      'Błędny e-mail albo hasło.',
    );
    expect(
      EmailAuthService.messageFor('wrong-password'),
      'Błędny e-mail albo hasło.',
    );
  });

  test('debug register links the anonymous session and rejects duplicates', () async {
    FirebaseSession.debugApply(uid: 'anon-1', anonymous: true);
    final created = await EmailAuthService.register(
      email: 'sasiad@example.com',
      password: 'tajne12',
      displayName: 'Ania',
    );
    expect(created.ok, isTrue);
    expect(FirebaseSession.uid, 'anon-1');
    expect(FirebaseSession.email, 'sasiad@example.com');
    expect(FirebaseSession.isAnonymous, isFalse);
    expect(FirebaseSession.hasEmailAccount, isTrue);

    final duplicate = await EmailAuthService.register(
      email: 'sasiad@example.com',
      password: 'tajne12',
    );
    expect(duplicate.ok, isFalse);
    expect(duplicate.message, contains('zajęty'));
  });

  test('debug login rejects bad passwords and accepts a matching account', () async {
    await EmailAuthService.register(
      email: 'login@example.com',
      password: 'haslo12',
    );
    await EmailAuthService.signOut();
    expect(FirebaseSession.isAnonymous, isTrue);

    final bad = await EmailAuthService.signIn(
      email: 'login@example.com',
      password: 'zlehaslo',
    );
    expect(bad.ok, isFalse);
    expect(bad.message, 'Błędny e-mail albo hasło.');

    final ok = await EmailAuthService.signIn(
      email: 'login@example.com',
      password: 'haslo12',
    );
    expect(ok.ok, isTrue);
    expect(FirebaseSession.email, 'login@example.com');
    expect(FirebaseSession.isAnonymous, isFalse);
  });

  testWidgets('guest profile shows register and login, signed-in shows logout', (
    tester,
  ) async {
    _enlarge(tester);
    await tester.pumpWidget(_host());
    expect(find.byKey(const ValueKey('account-section')), findsOneWidget);
    expect(find.text('Gość — sesja na tym telefonie'), findsOneWidget);
    expect(find.byKey(const ValueKey('account-register-button')), findsOneWidget);
    expect(find.byKey(const ValueKey('account-login-button')), findsOneWidget);
    expect(find.byKey(const ValueKey('account-logout-button')), findsNothing);

    await _fillGuestForm(
      tester,
      email: 'ania@example.com',
      password: 'tajne12',
      name: 'Ania',
    );
    await tester.tap(find.byKey(const ValueKey('account-register-button')));
    await tester.pumpAndSettle();

    expect(find.text('Zalogowano: ania@example.com'), findsOneWidget);
    expect(find.byKey(const ValueKey('account-register-button')), findsNothing);
    expect(find.byKey(const ValueKey('account-logout-button')), findsOneWidget);
    expect(find.textContaining('Konto zostało utworzone'), findsOneWidget);
  });

  testWidgets('form shows occupied email and weak password in Polish', (
    tester,
  ) async {
    _enlarge(tester);
    EmailAuthService.registeredPasswords['zajety@example.com'] = 'tajne12';
    await tester.pumpWidget(_host());

    await _fillGuestForm(tester, email: 'zly', password: '1');
    await tester.tap(find.byKey(const ValueKey('account-register-button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('account-error')), findsOneWidget);
    expect(find.text('Podaj prawidłowy adres e-mail.'), findsOneWidget);

    await _fillGuestForm(tester, email: 'ok@example.com', password: '123');
    await tester.tap(find.byKey(const ValueKey('account-register-button')));
    await tester.pumpAndSettle();
    expect(find.text('Hasło musi mieć co najmniej 6 znaków.'), findsOneWidget);

    await _fillGuestForm(
      tester,
      email: 'zajety@example.com',
      password: 'tajne12',
    );
    await tester.tap(find.byKey(const ValueKey('account-register-button')));
    await tester.pumpAndSettle();
    expect(find.textContaining('e-mail jest już zajęty'), findsOneWidget);
  });

  testWidgets('login then logout restores the guest profile', (tester) async {
    _enlarge(tester);
    await EmailAuthService.register(
      email: 'powrot@example.com',
      password: 'tajne12',
    );
    await EmailAuthService.signOut();
    await tester.pumpWidget(_host());

    await _fillGuestForm(
      tester,
      email: 'powrot@example.com',
      password: 'zlehaslo',
    );
    await tester.tap(find.byKey(const ValueKey('account-login-button')));
    await tester.pumpAndSettle();
    expect(find.text('Błędny e-mail albo hasło.'), findsOneWidget);

    await _fillGuestForm(
      tester,
      email: 'powrot@example.com',
      password: 'tajne12',
    );
    await tester.tap(find.byKey(const ValueKey('account-login-button')));
    await tester.pumpAndSettle();
    expect(find.text('Zalogowano: powrot@example.com'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('account-logout-button')));
    await tester.pumpAndSettle();
    expect(find.text('Gość — sesja na tym telefonie'), findsOneWidget);
    expect(find.byKey(const ValueKey('account-register-button')), findsOneWidget);
  });

  testWidgets('full app stays open as a guest and updates profile after register', (
    tester,
  ) async {
    _enlarge(tester);
    await tester.pumpWidget(
      LokalnieWidzewApp(
        store: MemoryAppStore(),
        networkGate: FakeNetworkGate(current: false),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Lokalnie'), findsWidgets);
    expect(FirebaseSession.isAnonymous, isTrue);

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('account-section')), findsOneWidget);
    expect(find.text('Gość — sesja na tym telefonie'), findsOneWidget);

    await _fillGuestForm(
      tester,
      email: 'profil@example.com',
      password: 'tajne12',
      name: 'Ola',
    );
    await Scrollable.ensureVisible(
      tester.element(find.byKey(const ValueKey('account-register-button'))),
      alignment: 0.55,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('account-register-button')));
    await tester.pumpAndSettle();
    expect(find.text('Zalogowano: profil@example.com'), findsOneWidget);
    expect(find.text('Ola'), findsWidgets);

    await tester.tap(find.text('Główna'));
    await tester.pumpAndSettle();
    expect(find.text('Lokalnie'), findsWidgets);
    expect(FirebaseSession.hasEmailAccount, isTrue);
  });

  testWidgets('guest profile shows Google sign-in and debug login works', (
    tester,
  ) async {
    _enlarge(tester);
    await tester.pumpWidget(_host());
    expect(find.byKey(const ValueKey('account-google-button')), findsOneWidget);
    expect(find.text('Kontynuuj z Google'), findsOneWidget);
    expect(find.text('lub e-mail'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('account-google-button')));
    await tester.pumpAndSettle();
    expect(find.text('Zalogowano: google-test@example.com'), findsOneWidget);
    expect(find.byKey(const ValueKey('account-google-button')), findsNothing);
    expect(find.byKey(const ValueKey('account-logout-button')), findsOneWidget);
    expect(FirebaseSession.usesGoogle, isTrue);
    expect(FirebaseSession.usesPassword, isFalse);
    expect(GoogleAuthService.debugSignedIn, isTrue);
    expect(find.textContaining('Zalogowano przez Google'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('account-logout-button')));
    await tester.pumpAndSettle();
    expect(find.text('Gość — sesja na tym telefonie'), findsOneWidget);
    expect(find.byKey(const ValueKey('account-google-button')), findsOneWidget);
    expect(FirebaseSession.isAnonymous, isTrue);
    expect(GoogleAuthService.debugSignedIn, isFalse);
  });
}
