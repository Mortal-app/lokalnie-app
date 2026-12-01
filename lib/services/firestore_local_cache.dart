import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/flutter_runtime.dart';

/// Lokalny cache Firestore — ogłoszenia widać od razu przy kolejnym starcie.
class FirestoreLocalCache {
  static const cacheSizeBytes = 40 * 1024 * 1024;
  static var applied = false;

  static void apply() {
    if (applied || isFlutterWidgetTest) return;
    applied = true;
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: cacheSizeBytes,
    );
  }
}
