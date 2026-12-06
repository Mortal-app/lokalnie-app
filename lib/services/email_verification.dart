import 'package:firebase_auth/firebase_auth.dart';

import '../utils/flutter_runtime.dart';
import '../utils/privacy_log.dart';
import 'firebase_session.dart';

class EmailVerifyResult {
  final bool ok;
  final String message;

  const EmailVerifyResult.success(this.message) : ok = true;

  const EmailVerifyResult.failure(this.message) : ok = false;
}

/// Potwierdzenie adresu e-mail przed dodaniem ogłoszenia (bez opłat).
class EmailVerification {
  EmailVerification._();

  static const cooldown = Duration(seconds: 60);
  static const sentMessage =
      'Wysłaliśmy link na Twój e-mail. Kliknij go, a potem Odśwież status.';
  static const blockedMessage =
      'Potwierdź adres e-mail, żeby dodać ogłoszenie. To nic nie kosztuje.';
  static const guestMessage =
      'Załóż konto e-mail i potwierdź adres, żeby dodawać ogłoszenia.';

  static DateTime? _lastSentAt;

  static bool get bypass => isFlutterWidgetTest;

  static User? get _user {
    try {
      return FirebaseAuth.instance.currentUser;
    } catch (_) {
      return null;
    }
  }

  static bool get isEmailVerified {
    if (bypass) return true;
    return _user?.emailVerified == true;
  }

  static bool get canPublishAnnouncement => isEmailVerified;

  static bool get hasEmailToVerify {
    if (bypass) return false;
    final user = _user;
    if (user == null || user.emailVerified) return false;
    return (user.email ?? '').trim().isNotEmpty;
  }

  static Future<EmailVerifyResult> sendIfNeeded({bool force = false}) async {
    if (bypass) {
      return const EmailVerifyResult.success('Tryb testowy — e-mail pominięty.');
    }
    final user = _user;
    if (user == null) {
      return const EmailVerifyResult.failure(guestMessage);
    }
    if (user.emailVerified) {
      return const EmailVerifyResult.success('Adres e-mail jest już potwierdzony.');
    }
    if ((user.email ?? '').trim().isEmpty) {
      return const EmailVerifyResult.failure(guestMessage);
    }
    final last = _lastSentAt;
    if (!force &&
        last != null &&
        DateTime.now().difference(last) < cooldown) {
      return const EmailVerifyResult.failure(
        'Link został już wysłany. Sprawdź skrzynkę albo poczekaj chwilę.',
      );
    }
    try {
      await user.sendEmailVerification();
      _lastSentAt = DateTime.now();
      return const EmailVerifyResult.success(sentMessage);
    } on FirebaseAuthException catch (error) {
      PrivacyLog.debug('sendEmailVerification FAILED', error);
      final code = error.code;
      final message = switch (code) {
        'too-many-requests' =>
          'Za dużo prób. Poczekaj chwilę i spróbuj ponownie.',
        'network-request-failed' =>
          'Brak połączenia. Sprawdź internet i spróbuj ponownie.',
        _ => 'Nie udało się wysłać maila. Spróbuj ponownie za chwilę.',
      };
      return EmailVerifyResult.failure(message);
    } catch (error) {
      PrivacyLog.debug('sendEmailVerification FAILED', error);
      return const EmailVerifyResult.failure(
        'Nie udało się wysłać maila. Spróbuj ponownie za chwilę.',
      );
    }
  }

  static Future<bool> reload() async {
    if (bypass) return true;
    final user = _user;
    if (user == null) return false;
    try {
      await user.reload();
      FirebaseSession.syncFromAuth();
      return FirebaseAuth.instance.currentUser?.emailVerified == true;
    } catch (error) {
      PrivacyLog.debug('email reload FAILED', error);
      return FirebaseAuth.instance.currentUser?.emailVerified == true;
    }
  }
}
