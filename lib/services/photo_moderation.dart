import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

/// Lokalna, lekka ocena miniaturki (Spark — bez zewnętrznego API).
/// Nie blokuje publikacji; może jedynie zasugerować zmianę lub oznaczenie.
class PhotoModerationResult {
  final bool reviewSuggested;
  final double skinShare;

  const PhotoModerationResult.clean({this.skinShare = 0})
    : reviewSuggested = false;

  const PhotoModerationResult.review({required this.skinShare})
    : reviewSuggested = true;
}

class PhotoModeration {
  PhotoModeration._();

  static const _sampleSize = 48;
  static const _hardSkinShare = 0.86;
  static const _softSkinShare = 0.70;
  static const _sceneHueBuckets = 4;

  /// W testach widgetowych można wymusić wynik bez dekodowania pliku.
  @visibleForTesting
  static PhotoModerationResult? debugOverride;

  @visibleForTesting
  static void resetDebug() {
    debugOverride = null;
  }

  static PhotoModerationResult inspectBytes(Uint8List? bytes) {
    final forced = debugOverride;
    if (forced != null) return forced;
    if (bytes == null || bytes.isEmpty) {
      return const PhotoModerationResult.clean();
    }
    try {
      final decoded = img.decodeImage(bytes);
      if (decoded == null) return const PhotoModerationResult.clean();
      return inspectImage(decoded);
    } catch (_) {
      return const PhotoModerationResult.clean();
    }
  }

  static PhotoModerationResult inspectBase64(String? encoded) {
    final forced = debugOverride;
    if (forced != null) return forced;
    final raw = encoded?.trim() ?? '';
    if (raw.isEmpty) return const PhotoModerationResult.clean();
    try {
      return inspectBytes(base64Decode(raw));
    } catch (_) {
      return const PhotoModerationResult.clean();
    }
  }

  static PhotoModerationResult inspectImage(img.Image source) {
    final forced = debugOverride;
    if (forced != null) return forced;
    final sample = source.width <= _sampleSize && source.height <= _sampleSize
        ? source
        : img.copyResize(
            source,
            width: _sampleSize,
            interpolation: img.Interpolation.nearest,
          );
    var skin = 0;
    var total = 0;
    final hues = List<int>.filled(12, 0);
    for (final pixel in sample) {
      final r = pixel.r.toInt();
      final g = pixel.g.toInt();
      final b = pixel.b.toInt();
      total += 1;
      if (_isSkinTone(r, g, b)) skin += 1;
      hues[_hueBucket(r, g, b)] += 1;
    }
    if (total == 0) return const PhotoModerationResult.clean();
    final share = skin / total;
    final diversity = hues.where((count) => count >= (total * 0.04)).length;
    final unusualCloseUp =
        share >= _softSkinShare && diversity < _sceneHueBuckets;
    if (share >= _hardSkinShare || unusualCloseUp) {
      return PhotoModerationResult.review(skinShare: share);
    }
    return PhotoModerationResult.clean(skinShare: share);
  }

  static bool _isSkinTone(int r, int g, int b) {
    if (r < 70 || g < 35 || b < 15) return false;
    if (r <= g || r <= b) return false;
    if ((r - g).abs() < 12) return false;
    final cb = 128 + (-0.168736 * r - 0.331264 * g + 0.5 * b);
    final cr = 128 + (0.5 * r - 0.418688 * g - 0.081312 * b);
    return cb >= 77 && cb <= 127 && cr >= 133 && cr <= 173;
  }

  static int _hueBucket(int r, int g, int b) {
    final max = r > g ? (r > b ? r : b) : (g > b ? g : b);
    final min = r < g ? (r < b ? r : b) : (g < b ? g : b);
    final delta = max - min;
    if (delta == 0) return 0;
    double hue;
    if (max == r) {
      hue = 60 * (((g - b) / delta) % 6);
    } else if (max == g) {
      hue = 60 * (((b - r) / delta) + 2);
    } else {
      hue = 60 * (((r - g) / delta) + 4);
    }
    if (hue < 0) hue += 360;
    return (hue / 30).floor().clamp(0, 11);
  }
}
