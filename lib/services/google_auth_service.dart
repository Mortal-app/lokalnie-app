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
  static Future<void>? _ready;
  static var debugSignedIn = false;
  static const debugEmail = 'google-test@example.com';
  static const _webClientId =
      '425824923906-5bog72p2vrbj6ho49ltvk754kjvglscv.apps.googleusercontent.com';

  static void clearDebugAccount() {
    debugSignedIn = false;
  }

  static Future<void> ensureReady() {
    if (isFlutterWidgetTest) return Future.value();
    return _ready ??= _initializeOnce();
  }

  static Future<void> _initializeOnce() async {
    try {
      await GoogleSignIn.instance.initialize(serverClientId: _webClientId);
    } catch (error) {
      _ready = null;
      rethrow;
    }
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
      await FirebaseSession.bootstrap();
      await ensureReady();
      if (!GoogleSignIn.instance.supportsAuthenticate()) {
        return const AuthActionResult.failure(
          'Logowanie Google nie jest dostępne na tej platformie.',
        );
      }
      final account = await _authenticateForFirebase();
      return await _completeWithAccount(account);
    } on GoogleSignInException catch (error) {
      PrivacyLog.debug('Google signIn FAILED', error);
      return AuthActionResult.failure(_messageFor(error));
    } on FirebaseAuthException catch (error) {
      PrivacyLog.debug('Google FirebaseAuth FAILED', error);
      return AuthActionResult.failure(_fullError('FirebaseAuthException', error));
    } on PlatformException catch (error) {
      PrivacyLog.debug('Google PlatformException FAILED', error);
      return AuthActionResult.failure(_fullError('PlatformException', error));
    } catch (error) {
      PrivacyLog.debug('Google signIn FAILED', error);
      return AuthActionResult.failure(
        _fullError(error.runtimeType.toString(), error),
      );
    }
  }

  /// Nie wołamy signOut przed pierwszym authenticate — to samo wpycha
  /// Credential Manager w [16] Account reauth failed. Czyścimy sesję
  /// tylko po tym błędzie albo przy wylogowaniu.
  static Future<GoogleSignInAccount> _authenticateForFirebase() async {
    try {
      final silent = GoogleSignIn.instance.attemptLightweightAuthentication();
      if (silent != null) {
        final restored = await silent;
        if (restored != null) return restored;
      }
    } catch (error) {
      PrivacyLog.debug('Google lightweight auth skipped', error);
    }
    try {
      return await GoogleSignIn.instance.authenticate();
    } on GoogleSignInException catch (error) {
      if (!_isReauthFailure(error)) rethrow;
      PrivacyLog.debug('Google reauth failed, clearing session', error);
      await _clearGoogleSessionSafely(disconnect: true);
      return GoogleSignIn.instance.authenticate();
    }
  }

  static Future<void> _clearGoogleSessionSafely({bool disconnect = false}) async {
    try {
      if (disconnect) {
        await GoogleSignIn.instance.disconnect();
      } else {
        await GoogleSignIn.instance.signOut();
      }
    } catch (error) {
      PrivacyLog.debug('Google session clear FAILED', error);
      if (disconnect) {
        try {
          await GoogleSignIn.instance.signOut();
        } catch (signOutError) {
          PrivacyLog.debug('Google signOut FAILED', signOutError);
        }
      }
    }
  }

  static Future<AuthActionResult> _completeWithAccount(
    GoogleSignInAccount account,
  ) async {
    final idToken = account.authentication.idToken;
    if (idToken == null || idToken.isEmpty) {
      return const AuthActionResult.failure(
        'Brak tokenu Google (idToken=null). Sprawdź SHA-1/SHA-256 w Firebase '
        'oraz Web client ID (serverClientId).',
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

  static bool _isReauthFailure(GoogleSignInException error) {
    final blob = '${error.description} ${error.details} $error'.toLowerCase();
    return blob.contains('reauth') || blob.contains('account reauth failed');
  }

  static bool _isUserCancel(GoogleSignInException error) {
    if (error.code != GoogleSignInExceptionCode.canceled) return false;
    if (_isReauthFailure(error)) return false;
    final blob = '${error.description} $error'.toLowerCase();
    return blob.contains('cancelled by user') ||
        blob.contains('canceled by user') ||
        blob.contains('sign_in_canceled');
  }

  static String _messageFor(GoogleSignInException error) {
    if (_isUserCancel(error)) {
      return 'Anulowano logowanie przez Google.';
    }
    if (_isReauthFailure(error)) {
      return 'Google nie dokończyło logowania (Account reauth failed). '
          'Zamknij wybór konta i spróbuj ponownie. Jeśli wraca, w Firebase '
          'przy pl.patryk.lokalnie dodaj SHA-1 i SHA-256 klucza z Play App Signing.';
    }
    return _fullError('GoogleSignInException', error);
  }

  static String _fullError(String kind, Object error) {
    final parts = <String>['Google: $kind'];
    if (error is GoogleSignInException) {
      parts.add('code=${error.code.name}');
      final description = error.description?.trim() ?? '';
      if (description.isNotEmpty) parts.add('message=$description');
      if (error.details != null) parts.add('details=${error.details}');
    } else if (error is FirebaseAuthException) {
      parts.add('code=${error.code}');
      final message = (error.message ?? '').trim();
      if (message.isNotEmpty) parts.add('message=$message');
    } else if (error is PlatformException) {
      parts.add('code=${error.code}');
      final message = (error.message ?? '').trim();
      if (message.isNotEmpty) parts.add('message=$message');
      if (error.details != null) parts.add('details=${error.details}');
    }
    return parts.join(' · ');
  }

  static Future<void> signOutSilently({bool disconnect = false}) async {
    if (isFlutterWidgetTest) {
      debugSignedIn = false;
      return;
    }
    try {
      await ensureReady();
      await _clearGoogleSessionSafely(disconnect: disconnect);
    } catch (error) {
      PrivacyLog.debug('Google signOut FAILED', error);
    }
  }

  static Future<void> prepareAccountDeletion() async {
    if (isFlutterWidgetTest || !FirebaseSession.usesGoogle) return;
    try {
      await ensureReady();
      final account = await GoogleSignIn.instance.authenticate();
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
