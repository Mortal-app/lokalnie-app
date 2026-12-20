import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../utils/flutter_runtime.dart';
import '../utils/privacy_log.dart';
import 'email_verification.dart';
import 'firebase_session.dart';
import 'user_session_firestore.dart';

class AuthActionResult {
  final bool ok;
  final String message;
  final String displayName;
  final bool googleReset;

  const AuthActionResult.success(this.message, {this.displayName = ''})
    : ok = true,
      googleReset = false;

  const AuthActionResult.failure(this.message, {this.googleReset = false})
    : ok = false,
      displayName = '';
}

/// Rejestracja i logowanie e-mail/hasło na Spark (Auth + Firestore, bez Storage).
class EmailAuthService {
  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  @visibleForTesting
  static final registeredPasswords = <String, String>{};

  static void clearDebugAccount() {
    registeredPasswords.clear();
    FirebaseSession.applyLocalSession(anonymous: true);
  }

  @visibleForTesting
  static void resetDebug() => clearDebugAccount();

  static Future<AuthActionResult> register({
    required String email,
    required String password,
    String displayName = '',
  }) async {
    final invalid = validate(email: email, password: password);
    if (invalid != null) return AuthActionResult.failure(invalid);
    final trimmedEmail = email.trim().toLowerCase();
    final name = displayName.trim();
    if (isFlutterWidgetTest) {
      return _debugRegister(trimmedEmail, password, name);
    }
    try {
      final auth = FirebaseAuth.instance;
      await FirebaseSession.ensureSignedIn();
      var user = auth.currentUser;
      if (user != null && user.isAnonymous) {
        try {
          await user.linkWithCredential(
            EmailAuthProvider.credential(
              email: trimmedEmail,
              password: password,
            ),
          );
        } on FirebaseAuthException catch (error) {
          if (error.code == 'provider-already-linked') {
            final created = await auth.createUserWithEmailAndPassword(
              email: trimmedEmail,
              password: password,
            );
            user = created.user;
          } else {
            rethrow;
          }
        }
      } else if (user == null || (user.email ?? '').isEmpty) {
        final created = await auth.createUserWithEmailAndPassword(
          email: trimmedEmail,
          password: password,
        );
        user = created.user;
      } else {
        return const AuthActionResult.failure(
          'Jesteś już zalogowany na konto e-mail.',
        );
      }
      user = auth.currentUser ?? user;
      if (name.isNotEmpty) {
        await user?.updateDisplayName(name);
      }
      FirebaseSession.syncFromAuth();
      await UserSessionFirestore.saveProfile(
        uid: FirebaseSession.uid,
        email: trimmedEmail,
        displayName: name,
      );
      final verify = await EmailVerification.sendIfNeeded();
      return AuthActionResult.success(
        verify.ok
            ? 'Konto zostało utworzone. ${EmailVerification.sentMessage}'
            : 'Konto zostało utworzone. ${verify.message}',
        displayName: name,
      );
    } on FirebaseAuthException catch (error) {
      return AuthActionResult.failure(messageFor(error.code));
    } catch (error) {
      PrivacyLog.debug('register FAILED', error);
      return const AuthActionResult.failure(
        'Nie udało się utworzyć konta. Spróbuj ponownie.',
      );
    }
  }

  static Future<AuthActionResult> signIn({
    required String email,
    required String password,
  }) async {
    final invalid = validate(email: email, password: password);
    if (invalid != null) return AuthActionResult.failure(invalid);
    final trimmedEmail = email.trim().toLowerCase();
    if (isFlutterWidgetTest) {
      return _debugSignIn(trimmedEmail, password);
    }
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: trimmedEmail,
        password: password,
      );
      FirebaseSession.syncFromAuth();
      final profile = await UserSessionFirestore.readProfile(
        uid: FirebaseSession.uid,
      );
      final name = (profile?['displayName'] as String?)?.trim() ?? '';
      return AuthActionResult.success(
        'Zalogowano. Witaj z powrotem.',
        displayName: name,
      );
    } on FirebaseAuthException catch (error) {
      return AuthActionResult.failure(messageFor(error.code));
    } catch (error) {
      PrivacyLog.debug('signIn FAILED', error);
      return const AuthActionResult.failure(
        'Nie udało się zalogować. Spróbuj ponownie.',
      );
    }
  }

  static Future<AuthActionResult> signOut() async {
    if (isFlutterWidgetTest) {
      FirebaseSession.applyLocalSession(anonymous: true);
      return const AuthActionResult.success(
        'Wylogowano. Możesz dalej przeglądać tablicę jako gość.',
      );
    }
    try {
      await FirebaseAuth.instance.signOut();
    } catch (error) {
      PrivacyLog.debug('signOut FAILED', error);
    }
    FirebaseSession.clearLocal();
    await FirebaseSession.ensureSignedIn();
    return const AuthActionResult.success(
      'Wylogowano. Możesz dalej przeglądać tablicę jako gość.',
    );
  }

  static String? validate({required String email, required String password}) {
    final trimmed = email.trim();
    if (trimmed.isEmpty) return 'Podaj adres e-mail.';
    if (!_emailPattern.hasMatch(trimmed)) {
      return 'Podaj prawidłowy adres e-mail.';
    }
    if (password.length < 6) {
      return 'Hasło musi mieć co najmniej 6 znaków.';
    }
    return null;
  }

  static String messageFor(String code) {
    return switch (code) {
      'email-already-in-use' || 'credential-already-in-use' =>
        'Ten e-mail jest już zajęty. Zaloguj się albo użyj innego adresu.',
      'weak-password' => 'Hasło jest za słabe. Użyj co najmniej 6 znaków.',
      'invalid-email' => 'Podaj prawidłowy adres e-mail.',
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' ||
      'invalid-login-credentials' ||
      'INVALID_LOGIN_CREDENTIALS' =>
        'Błędny e-mail albo hasło.',
      'too-many-requests' =>
        'Za dużo prób. Poczekaj chwilę i spróbuj ponownie.',
      'network-request-failed' =>
        'Brak połączenia. Sprawdź internet i spróbuj ponownie.',
      'requires-recent-login' =>
        'Dla bezpieczeństwa zaloguj się ponownie, a potem usuń konto.',
      'operation-not-allowed' =>
        'Logowanie e-mailem jest chwilowo niedostępne.',
      'user-disabled' => 'To konto zostało wyłączone.',
      _ => 'Nie udało się dokończyć operacji. Spróbuj ponownie.',
    };
  }

  static AuthActionResult _debugRegister(
    String email,
    String password,
    String displayName,
  ) {
    if (registeredPasswords.containsKey(email)) {
      return AuthActionResult.failure(messageFor('email-already-in-use'));
    }
    registeredPasswords[email] = password;
    final uid = FirebaseSession.uid.isEmpty
        ? 'uid-$email'
        : FirebaseSession.uid;
    FirebaseSession.applyLocalSession(uid: uid, email: email, anonymous: false);
    return AuthActionResult.success(
      'Konto zostało utworzone. ${EmailVerification.sentMessage}',
      displayName: displayName,
    );
  }

  static AuthActionResult _debugSignIn(String email, String password) {
    final saved = registeredPasswords[email];
    if (saved == null || saved != password) {
      return AuthActionResult.failure(messageFor('invalid-credential'));
    }
    FirebaseSession.applyLocalSession(
      uid: 'uid-$email',
      email: email,
      anonymous: false,
    );
    return const AuthActionResult.success('Zalogowano. Witaj z powrotem.');
  }
}
