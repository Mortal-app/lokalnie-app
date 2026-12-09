import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../models/announcement.dart';
import '../utils/base64_image_cache.dart';
import '../utils/flutter_runtime.dart';
import '../utils/privacy_log.dart';
import 'admin_access.dart';
import 'firebase_session.dart';
import 'firestore_write_limits.dart';

/// Kolekcja `announcements` — źródło tablicy w czasie rzeczywistym.
class AnnouncementsFirestore {
  static const collection = 'announcements';
  static const pageSize = 30;
  static const mapPageSize = 100;

  static CollectionReference<Map<String, dynamic>> get _col =>
      FirebaseFirestore.instance.collection(collection);

  static Stream<List<Announcement>>? _sharedWatch;

  @visibleForTesting
  static void resetSharedWatch() {
    _sharedWatch = null;
  }

  static Stream<List<Announcement>> watch({String? categoryEquals}) {
    if (isFlutterWidgetTest) return const Stream.empty();
    final category = categoryEquals?.trim() ?? '';
    if (category.isNotEmpty) {
      return _queryStream(categoryEquals: category);
    }
    return _sharedWatch ??= _queryStream().asBroadcastStream();
  }

  static Stream<List<Announcement>> watchForMap() {
    if (isFlutterWidgetTest) return const Stream.empty();
    return _col
        .orderBy('publishedAt', descending: true)
        .limit(mapPageSize)
        .snapshots()
        .map((snapshot) {
          final items = <Announcement>[];
          for (final doc in snapshot.docs) {
            try {
              items.add(fromDoc(doc));
            } catch (error) {
              PrivacyLog.debug('Firestore map skip ${doc.id}: $error');
            }
          }
          return items;
        })
        .handleError((error, stackTrace) {
          PrivacyLog.debug('Firestore map watch: $error');
        });
  }

  static Stream<List<Announcement>> _queryStream({String categoryEquals = ''}) {
    Query<Map<String, dynamic>> query = _col;
    if (categoryEquals.isNotEmpty) {
      query = query.where('category', isEqualTo: categoryEquals);
    }
    return query
        .orderBy('publishedAt', descending: true)
        .limit(pageSize)
        .snapshots()
        .map((snapshot) {
          final items = <Announcement>[];
          for (final doc in snapshot.docs) {
            try {
              final item = fromDoc(doc);
              items.add(item);
              final embedded = item.imageBase64;
              if (embedded != null && embedded.isNotEmpty) {
                Base64ImageCache.decodeFor(id: item.id, raw: embedded);
              } else {
                final url = item.imageUrl;
                if (url != null && url.startsWith('data:image')) {
                  Base64ImageCache.decodeFor(id: item.id, raw: url);
                }
              }
            } catch (error) {
              PrivacyLog.debug('Firestore skip ${doc.id}: $error');
            }
          }
          items.sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
          return items;
        })
        .handleError((error, stackTrace) {
          PrivacyLog.debug('Firestore watch: $error');
        });
  }

  /// Cudze ogłoszenia: polubienia, zapisane i komentarze zostają lokalnie.
  static bool isWritableByCurrentUser(Announcement announcement) {
    final uid = FirebaseSession.uid;
    if (announcement.authorUid.isEmpty) return uid.isNotEmpty;
    return announcement.authorUid == uid;
  }

  static Future<Announcement> upsert(Announcement announcement) async {
    if (!isWritableByCurrentUser(announcement)) {
      PrivacyLog.debug('Firestore upsert skipped: not owner');
      return announcement;
    }
    final uid = FirebaseSession.uid;
    final withUid = announcement.copyWith(
      authorUid: announcement.authorUid.isNotEmpty
          ? announcement.authorUid
          : uid,
      category: Announcement.canonicalizeCategory(announcement.category),
      isMine: true,
    );
    final ref = withUid.id.isEmpty ? _col.doc() : _col.doc(withUid.id);
    await ref.set(toMap(withUid), SetOptions(merge: true));
    PrivacyLog.debug('Firestore announcement upsert ${ref.id}');
    return withUid.copyWith(id: ref.id, pendingSync: false);
  }

  static bool canDeleteByCurrentUser(Announcement announcement) {
    if (AdminAccess.canDeleteAnyAnnouncement) return true;
    return isWritableByCurrentUser(announcement);
  }

  static Future<void> delete(Announcement announcement) async {
    if (announcement.id.isEmpty) return;
    if (announcement.authorUid.isNotEmpty &&
        !canDeleteByCurrentUser(announcement)) {
      PrivacyLog.debug('Firestore delete skipped: not owner');
      return;
    }
    await _col.doc(announcement.id).delete();
  }

  static Future<int> deleteByAuthor(String uid) async {
    if (isFlutterWidgetTest) return 0;
    final trimmed = uid.trim();
    if (trimmed.isEmpty) return 0;
    try {
      final snap = await _col.where('authorUid', isEqualTo: trimmed).get();
      for (final doc in snap.docs) {
        await doc.reference.delete();
      }
      return snap.docs.length;
    } catch (error) {
      PrivacyLog.debug('Firestore deleteByAuthor FAILED', error);
      return 0;
    }
  }

  static Future<Announcement?> fetchIfAlive(Announcement item) async {
    if (item.title.trim().isEmpty) return null;
    if (isFlutterWidgetTest) return item;
    final id = item.id.trim();
    if (id.isEmpty) return item;
    try {
      final snap = await _col.doc(id).get();
      return fromDocument(snap);
    } catch (error) {
      PrivacyLog.debug('Firestore fetchIfAlive FAILED', error);
      return item;
    }
  }

  static Announcement? fromDocument(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    if (!doc.exists) return null;
    final raw = doc.data();
    if (raw == null) return null;
    final item = _fromData(doc.id, raw);
    if (item.title.trim().isEmpty && item.description.trim().isEmpty) {
      return null;
    }
    return item;
  }

  static Announcement fromDoc(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    return _fromData(doc.id, doc.data());
  }

  static Announcement _fromData(String id, Map<String, dynamic> source) {
    final data = Map<String, dynamic>.from(source);
    data['id'] = id;
    final published = data['publishedAt'];
    if (published is Timestamp) {
      data['publishedAt'] = published.toDate().toIso8601String();
    }
    final resolved = data['resolvedAt'];
    if (resolved is Timestamp) {
      data['resolvedAt'] = resolved.toDate().toIso8601String();
    }
    final item = Announcement.fromJson(data);
    final uid = FirebaseSession.uid;
    return item.copyWith(
      id: id,
      isMine: item.authorUid.isNotEmpty && item.authorUid == uid,
    );
  }

  static Map<String, Object?> toMap(Announcement announcement) {
    final json = announcement.toJson();
    json.remove('isFavorite');
    json.remove('isLiked');
    json.remove('isMine');
    json.remove('isSupported');
    json.remove('myReaction');
    json.remove('imagePath');
    json.remove('freeProForEveryone');
    json.remove('proFreeForAll');
    json.remove('isAdmin');
    json.remove('role');
    json['title'] = FirestoreWriteLimits.clip(
      announcement.title,
      FirestoreWriteLimits.title,
    );
    json['category'] = FirestoreWriteLimits.clip(
      Announcement.canonicalizeCategory(announcement.category),
      FirestoreWriteLimits.category,
    );
    json['subDistrict'] = FirestoreWriteLimits.clip(
      announcement.subDistrict,
      FirestoreWriteLimits.subDistrict,
    );
    json['description'] = FirestoreWriteLimits.clip(
      announcement.description,
      FirestoreWriteLimits.description,
    );
    json['authorName'] = FirestoreWriteLimits.clip(
      announcement.authorName,
      FirestoreWriteLimits.authorName,
    );
    json['time'] = FirestoreWriteLimits.clip(
      announcement.time,
      FirestoreWriteLimits.time,
    );
    json['price'] = FirestoreWriteLimits.clipOrNull(
      announcement.price,
      FirestoreWriteLimits.price,
    );
    final comments = announcement.comments;
    if (comments.length > FirestoreWriteLimits.comments) {
      json['comments'] = comments
          .take(FirestoreWriteLimits.comments)
          .map((comment) => comment.toJson())
          .toList();
    }
    final encoded = announcement.imageBase64;
    json['imageBase64'] =
        (encoded != null &&
            encoded.isNotEmpty &&
            encoded.length <= FirestoreWriteLimits.imageBase64)
        ? encoded
        : null;
    final url = announcement.imageUrl;
    if (url != null &&
        (url.startsWith('http://') || url.startsWith('https://')) &&
        url.length <= FirestoreWriteLimits.imageBase64) {
      json['imageUrl'] = url;
    } else {
      json.remove('imageUrl');
    }
    json['authorUid'] = announcement.authorUid.isNotEmpty
        ? announcement.authorUid
        : FirebaseSession.uid;
    json['titleLower'] = (json['title'] as String).toLowerCase();
    json['descriptionLower'] = (json['description'] as String).toLowerCase();
    return json;
  }
}
