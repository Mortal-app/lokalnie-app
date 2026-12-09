import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../models/pro_subscription.dart';
import '../utils/flutter_runtime.dart';
import '../utils/privacy_log.dart';
import 'firestore_write_limits.dart';

/// Dokument `users/{uid}` — token FCM i metadane sesji urządzenia.
class UserSessionFirestore {
  static const collection = 'users';

  static Future<void> saveFcmToken({
    required String uid,
    required String token,
  }) async {
    if (isFlutterWidgetTest) return;
    final trimmedUid = uid.trim();
    final trimmedToken = token.trim();
    if (trimmedUid.isEmpty || trimmedToken.isEmpty) return;
    try {
      await FirebaseFirestore.instance.collection(collection).doc(trimmedUid).set(
        {
          'fcmToken': FirestoreWriteLimits.clip(
            trimmedToken,
            FirestoreWriteLimits.fcmToken,
          ),
          'fcmUpdatedAt': FieldValue.serverTimestamp(),
          'platform': defaultTargetPlatform.name,
        },
        SetOptions(merge: true),
      );
      PrivacyLog.debug('FCM token zapisany uidLen=${trimmedUid.length}');
    } catch (error) {
      PrivacyLog.debug('FCM token save FAILED', error);
    }
  }

  static Future<void> saveProStatus({
    required String uid,
    required bool isPro,
    DateTime? expiryAt,
    String productId = ProProduct.id,
  }) async {
    if (isFlutterWidgetTest) return;
    final trimmedUid = uid.trim();
    if (trimmedUid.isEmpty) return;
    try {
      await FirebaseFirestore.instance.collection(collection).doc(trimmedUid).set(
        {
          'isPro': isPro,
          'proProductId': productId == FirestoreWriteLimits.proProductId
              ? productId
              : FirestoreWriteLimits.proProductId,
          'proExpiryAt': expiryAt?.toIso8601String(),
          'proUpdatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
      PrivacyLog.debug('PRO status zapisany isPro=$isPro');
    } catch (error) {
      PrivacyLog.debug('PRO status save FAILED', error);
    }
  }

  static const timeSpentField = 'timeSpentSeconds';

  static int? parseTimeSpentSeconds(Map<String, dynamic>? data) {
    if (data == null) return null;
    final value = data[timeSpentField];
    if (value is int) return value < 0 ? 0 : value;
    if (value is num) {
      final seconds = value.floor();
      return seconds < 0 ? 0 : seconds;
    }
    return null;
  }

  static Future<int?> readTimeSpentSeconds({required String uid}) async {
    final data = await readProfile(uid: uid);
    return parseTimeSpentSeconds(data);
  }

  static Future<bool> incrementTimeSpent({
    required String uid,
    required int seconds,
  }) async {
    if (isFlutterWidgetTest) return false;
    final trimmedUid = uid.trim();
    if (trimmedUid.isEmpty || seconds <= 0) return seconds <= 0;
    try {
      await FirebaseFirestore.instance.collection(collection).doc(trimmedUid).set(
        {
          timeSpentField: FieldValue.increment(seconds),
          'timeSpentUpdatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
      return true;
    } catch (error) {
      PrivacyLog.debug('timeSpent save FAILED', error);
      return false;
    }
  }

  static Future<void> saveProfile({
    required String uid,
    String email = '',
    String displayName = '',
    String authProvider = 'password',
  }) async {
    if (isFlutterWidgetTest) return;
    final trimmedUid = uid.trim();
    if (trimmedUid.isEmpty) return;
    try {
      await FirebaseFirestore.instance.collection(collection).doc(trimmedUid).set(
        {
          if (email.trim().isNotEmpty)
            'email': FirestoreWriteLimits.clip(
              email.trim().toLowerCase(),
              FirestoreWriteLimits.email,
            ),
          if (displayName.trim().isNotEmpty)
            'displayName': FirestoreWriteLimits.clip(
              displayName,
              FirestoreWriteLimits.displayName,
            ),
          'authProvider': FirestoreWriteLimits.clip(
            authProvider,
            FirestoreWriteLimits.authProvider,
          ),
          'profileUpdatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    } catch (error) {
      PrivacyLog.debug('profile save FAILED', error);
    }
  }

  static Future<Map<String, dynamic>?> readProfile({required String uid}) async {
    if (isFlutterWidgetTest) return null;
    final trimmedUid = uid.trim();
    if (trimmedUid.isEmpty) return null;
    try {
      final snap = await FirebaseFirestore.instance
          .collection(collection)
          .doc(trimmedUid)
          .get();
      return snap.data();
    } catch (error) {
      PrivacyLog.debug('profile read FAILED', error);
      return null;
    }
  }

  static Future<void> deleteUser({required String uid}) async {
    if (isFlutterWidgetTest) return;
    final trimmedUid = uid.trim();
    if (trimmedUid.isEmpty) return;
    try {
      await FirebaseFirestore.instance
          .collection(collection)
          .doc(trimmedUid)
          .delete();
      PrivacyLog.debug('users doc deleted');
    } catch (error) {
      PrivacyLog.debug('users doc delete FAILED', error);
    }
  }

  static Future<ProEntitlement?> readProStatus({required String uid}) async {
    if (isFlutterWidgetTest) return null;
    final trimmedUid = uid.trim();
    if (trimmedUid.isEmpty) return null;
    try {
      final snap = await FirebaseFirestore.instance
          .collection(collection)
          .doc(trimmedUid)
          .get();
      if (!snap.exists) return null;
      return ProEntitlement.fromUserDoc(snap.data());
    } catch (error) {
      PrivacyLog.debug('PRO status read FAILED', error);
      return null;
    }
  }
}
