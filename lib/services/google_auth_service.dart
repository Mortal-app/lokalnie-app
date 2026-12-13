import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../utils/flutter_runtime.dart';
import '../utils/privacy_log.dart';
import 'email_auth_service.dart';
import 'firebase_session.dart';
import 'user_session_firestore.dart';

/// Logowanie Google na Spark (Auth + Firestore, bez Storage).
class GoogleAuthService {
  static var _initialized = false;
  static var debugSignedIn = false;
  static const debugEmail = 'google-test@example.com';
  static const _webClientId =
      '425824923906-5bog72p2vrbj6ho49ltvk754kjvglscv.apps.googleusercontent.com';

  static void clearDebugAccount() {
    debugSignedIn = false;
  }

  static Future<void> ensureReady() async {
    if (_initialized || isFlutterWidgetTest) return;
    await GoogleSignIn.instance.initialize(serverClientId: _webClientId);
    _initialized = true;
  }

  static Future<AuthActionResult> signIn() async {
    if (isFlutterWidgetTest) {
      debugSignedIn = true;
      final uid = FirebaseSession.uid.isEmpty
          ? 'uid-google'
          : FirebaseSession.uid;
      FirebaseSession.applyLocalSession(
        uid: uid,
        email: debugEmail,
        anonymous: false,
        provider: 'google',
      );
      return const AuthActionResult.success(
        'Zalogowano przez Google.',
        displayName: 'Konto Google',
      );
    }
    try {
      await ensureReady();
      if (!GoogleSignIn.instance.supportsAuthenticate()) {
        return const AuthActionResult.failure(
          'Logowanie Google nie jest dostępne na tej platformie.',
        );
      }
      final account = await GoogleSignIn.instance.authenticate(
        scopeHint: const ['email', 'profile'],
      );
      return await _completeWithAccount(account);
    } on GoogleSignInException catch (error) {
      return AuthActionResult.failure(_messageForGoogleException(error));
    } on FirebaseAuthException catch (error) {
      return AuthActionResult.failure(_messageForFirebase(error));
    } on PlatformException catch (error) {
      return AuthActionResult.failure(_messageForPlatform(error));
    } catch (error) {
      PrivacyLog.debug('Google signIn FAILED', error);
      return AuthActionResult.failure(
        'Nie udało się zalogować przez Google (${_errorDetail(error)}).',
      );
    }
  }

  static Future<AuthActionResult> _completeWithAccount(
    GoogleSignInAccount account,
  ) async {
    final idToken = account.authentication.idToken;
    if (idToken == null || idToken.isEmpty) {
      return const AuthActionResult.failure(
        'Brak tokenu Google. Dodaj odciski SHA w Firebase i pobierz nowy google-services.json.',
      );
    }
    final credential = GoogleAuthProvider.credential(idToken: idToken);
    await FirebaseSession.ensureSignedIn();
    final auth = FirebaseAuth.instance;
    final user = auth.currentUser;
    if (user != null && user.isAnonymous) {
      try {
        await user.linkWithCredential(credential);
      } on FirebaseAuthException catch (error) {
        if (error.code == 'credential-already-in-use' ||
            error.code == 'email-already-in-use' ||
            error.code == 'provider-already-linked') {
          await auth.signInWithCredential(credential);
        } else {
          rethrow;
        }
      }
    } else {
      await auth.signInWithCredential(credential);
    }
    FirebaseSession.syncFromAuth();
    final name = account.displayName?.trim() ?? '';
    await UserSessionFirestore.saveProfile(
      uid: FirebaseSession.uid,
      email: FirebaseSession.email,
      displayName: name,
      authProvider: 'google',
    );
    return AuthActionResult.success(
      'Zalogowano przez Google.',
      displayName: name,
    );
  }

  static String _messageForGoogleException(GoogleSignInException error) {
    if (error.code == GoogleSignInExceptionCode.canceled &&
        !_looksLikeConfigFailure(error)) {
      return 'Anulowano logowanie przez Google.';
    }
    return 'Nie udało się zalogować przez Google (${_errorDetail(error)}).';
  }

  static bool _looksLikeConfigFailure(Object error) {
    final blob = error.toString().toLowerCase();
    return blob.contains('sha') ||
        blob.contains('12500') ||
        blob.contains('developer_error') ||
        blob.contains('10:') ||
        blob.contains('api_exception') ||
        blob.contains('configuration') ||
        blob.contains('sign_in_failed');
  }

  static String _messageForFirebase(FirebaseAuthException error) {
    final code = error.code.trim();
    final hint = EmailAuthService.messageFor(code);
    final extra = (error.message ?? '').trim();
    if (extra.isEmpty || extra == hint) return '$hint ($code)';
    return '$hint ($code: $extra)';
  }

  static String _messageForPlatform(PlatformException error) {
    final code = error.code.trim();
    if ((code == 'sign_in_canceled' ||
            code == 'sign_in_cancelled' ||
            code == 'ERROR_ABORTED_BY_USER' ||
            code == 'canceled') &&
        !_looksLikeConfigFailure(error)) {
      return 'Anulowano logowanie przez Google.';
    }
    return 'Nie udało się zalogować przez Google (${_errorDetail(error)}).';
  }

  static String _errorDetail(Object error) {
    if (error is PlatformException) {
      final code = error.code.trim();
      final message = (error.message ?? '').trim();
      if (code.isEmpty) return message.isEmpty ? 'platform' : message;
      if (message.isEmpty) return code;
      return '$code: $message';
    }
    if (error is GoogleSignInException) {
      final code = error.code.name;
      final text = error.toString().trim();
      if (text.isEmpty || text == code) return code;
      return '$code: $text';
    }
    final text = error.toString().trim();
    if (text.length <= 160) return text;
    return text.substring(0, 160);
  }

  static Future<void> signOutSilently({bool disconnect = false}) async {
    if (isFlutterWidgetTest) {
      debugSignedIn = false;
      return;
    }
    try {
      await ensureReady();
      if (disconnect) {
        await GoogleSignIn.instance.disconnect();
      } else {
        await GoogleSignIn.instance.signOut();
      }
    } catch (error) {
      PrivacyLog.debug('Google signOut FAILED', error);
    }
  }

  static Future<void> prepareAccountDeletion() async {
    if (isFlutterWidgetTest || !FirebaseSession.usesGoogle) return;
    try {
      await ensureReady();
      final account = await GoogleSignIn.instance.authenticate(
        scopeHint: const ['email', 'profile'],
      );
      final idToken = account.authentication.idToken;
      if (idToken == null || idToken.isEmpty) return;
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      await user.reauthenticateWithCredential(
        GoogleAuthProvider.credential(idToken: idToken),
      );
    } catch (error) {
      PrivacyLog.debug('Google reauth FAILED', error);
    }
  }
}
