import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../utils/flutter_runtime.dart';
import '../utils/privacy_log.dart';
import 'firestore_write_limits.dart';

class FeedbackItem {
  final String id;
  final String message;
  final DateTime? createdAt;
  final String? userId;
  final String? userEmail;
  final String platform;

  const FeedbackItem({
    required this.id,
    required this.message,
    this.createdAt,
    this.userId,
    this.userEmail,
    this.platform = 'android',
  });

  factory FeedbackItem.fromDoc(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    final stamp = data['createdAt'];
    return FeedbackItem(
      id: doc.id,
      message: (data['message'] as String? ?? '').trim(),
      createdAt: stamp is Timestamp ? stamp.toDate() : null,
      userId: (data['userId'] as String?)?.trim(),
      userEmail: (data['userEmail'] as String?)?.trim(),
      platform: (data['platform'] as String? ?? 'android').trim(),
    );
  }

  String get createdLabel {
    final at = createdAt?.toLocal();
    if (at == null) return 'Oczekuje na serwer…';
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(at.day)}.${two(at.month)}.${at.year} ${two(at.hour)}:${two(at.minute)}';
  }

  String get authorLabel {
    final email = userEmail;
    if (email != null && email.isNotEmpty) return email;
    final uid = userId;
    if (uid != null && uid.isNotEmpty) return uid;
    return 'Gość (bez konta)';
  }
}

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
        'userEmail': _userEmail(),
        'platform': 'android',
      });
      PrivacyLog.debug('Feedback OK');
      return true;
    } catch (error) {
      PrivacyLog.debug('Feedback FAILED', error);
      rethrow;
    }
  }

  static Stream<List<FeedbackItem>> watch() {
    if (isFlutterWidgetTest) {
      return Stream.value(const []);
    }
    return FirebaseFirestore.instance
        .collection(collection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => [for (final doc in snap.docs) FeedbackItem.fromDoc(doc)]);
  }

  static Future<void> delete(String id) async {
    final trimmed = id.trim();
    if (trimmed.isEmpty) return;
    if (isFlutterWidgetTest) return;
    await FirebaseFirestore.instance
        .collection(collection)
        .doc(trimmed)
        .delete();
  }

  static String? _userId() {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null && uid.isNotEmpty) return uid;
    } catch (_) {}
    return null;
  }

  static String? _userEmail() {
    try {
      final email = FirebaseAuth.instance.currentUser?.email?.trim();
      if (email != null && email.isNotEmpty) {
        return FirestoreWriteLimits.clip(email, FirestoreWriteLimits.email);
      }
    } catch (_) {}
    return null;
  }
}
