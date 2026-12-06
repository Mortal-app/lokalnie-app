import 'package:firebase_auth/firebase_auth.dart';

import '../app_info.dart';
import 'firebase_session.dart';

/// Ukryte narzędzia tylko dla konta deweloperskiego.
class AdminAccess {
  static bool get isCurrentUser {
    final email = _email()?.trim().toLowerCase() ?? '';
    return email == AppInfo.adminEmail.toLowerCase();
  }

  static String? _email() {
    try {
      final authEmail = FirebaseAuth.instance.currentUser?.email;
      if (authEmail != null && authEmail.trim().isNotEmpty) {
        return authEmail;
      }
    } catch (_) {}
    final session = FirebaseSession.email;
    if (session.trim().isEmpty) return null;
    return session;
  }
}
