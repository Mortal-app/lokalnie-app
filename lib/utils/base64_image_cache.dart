import 'dart:collection';
import 'dart:convert';

import 'package:flutter/foundation.dart';

/// Ograniczony cache zdekodowanych miniaturek Spark (`imageBase64`).
///
/// Ten sam `Uint8List` wraca przy kolejnym `decode`, więc [MemoryImage]
/// trafia w [ImageCache] zamiast dekodować Base64 przy każdym przewinięciu.
class Base64ImageCache {
  static const maxEntries = 32;
  static const maxBytes = 6 * 1024 * 1024;

  static final LinkedHashMap<String, Uint8List> _entries = LinkedHashMap();
  static var _bytes = 0;

  @visibleForTesting
  static int get length => _entries.length;

  @visibleForTesting
  static int get byteLength => _bytes;

  @visibleForTesting
  static void clear() {
    _entries.clear();
    _bytes = 0;
  }

  static String keyFor(String raw) => '${raw.length}:${raw.hashCode}';

  static Uint8List? decode(String raw) {
    if (raw.isEmpty) return null;
    final key = keyFor(raw);
    final cached = _entries.remove(key);
    if (cached != null) {
      _entries[key] = cached;
      return cached;
    }
    try {
      final payload = raw.contains(',') ? raw.split(',').last : raw;
      if (payload.isEmpty) return null;
      final bytes = base64Decode(payload);
      if (bytes.isEmpty) return null;
      _store(key, bytes);
      return bytes;
    } catch (_) {
      return null;
    }
  }

  static void remember(String raw, Uint8List bytes) {
    if (raw.isEmpty || bytes.isEmpty) return;
    _store(keyFor(raw), bytes);
  }

  static void _store(String key, Uint8List bytes) {
    final existing = _entries.remove(key);
    if (existing != null) _bytes -= existing.length;
    _entries[key] = bytes;
    _bytes += bytes.length;
    while (_entries.length > maxEntries ||
        (_bytes > maxBytes && _entries.length > 1)) {
      final firstKey = _entries.keys.first;
      final evicted = _entries.remove(firstKey);
      if (evicted == null) break;
      _bytes -= evicted.length;
    }
  }
}
