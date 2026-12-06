import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../utils/flutter_runtime.dart';
import '../utils/privacy_log.dart';
import 'firestore_write_limits.dart';

/// Kolekcja `feedback` — sugestie z okna „Masz pomysł na ulepszenie?”.
class FeedbackFirestore {
  static const collection = 'feedback';

  static Future<bool> submit(String message) async {
    final text = FirestoreWriteLimits.clip(
      message,
      FirestoreWriteLimits.feedbackMessage,
    );
    if (text.isEmpty) return false;
    if (isFlutterWidgetTest) return true;
    try {
      await FirebaseFirestore.instance.collection(collection).add({
        'message': text,
        'createdAt': FieldValue.serverTimestamp(),
        'userId': _userId(),
        'platform': 'android',
      });
      PrivacyLog.debug('Feedback OK');
      return true;
    } catch (error) {
      PrivacyLog.debug('Feedback FAILED', error);
      rethrow;
    }
  }

  static String? _userId() {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null && uid.isNotEmpty) return uid;
    } catch (_) {}
    return null;
  }
}
