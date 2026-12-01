import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

import '../utils/base64_image_cache.dart';
import '../utils/flutter_runtime.dart';

class LocalImageCompressor {
  static const maxWidth = 1024;
  static const jpegQuality = 74;
  static const listingMaxWidth = 1024;
  static const listingMaxBytes = 150 * 1024;
  static const _listingQualities = [74, 64, 52, 40];

  static Future<String> compressFile(String path) async {
    try {
      if (isFlutterWidgetTest) return path;
      return await compute(_compressFileSync, path);
    } catch (_) {
      return path;
    }
  }

  static String _compressFileSync(String path) {
    try {
      final file = File(path);
      if (!file.existsSync()) return path;
      final decoded = img.decodeImage(file.readAsBytesSync());
      if (decoded == null) return path;
      final resized = _fitLongestSide(decoded, maxWidth);
      final jpeg = img.encodeJpg(resized, quality: jpegQuality);
      final directory = file.parent.path;
      final stem = file.uri.pathSegments.last.replaceAll(
        RegExp(r'\.[^.]+$'),
        '',
      );
      final out = File(
        '$directory${Platform.pathSeparator}${stem}_w$maxWidth.jpg',
      );
      out.writeAsBytesSync(jpeg, flush: true);
      return out.path;
    } catch (_) {
      return path;
    }
  }

  static img.Image _fitLongestSide(img.Image source, int maxSide) {
    final longest = source.width >= source.height ? source.width : source.height;
    if (longest <= maxSide) return source;
    if (source.width >= source.height) {
      return img.copyResize(
        source,
        width: maxSide,
        interpolation: img.Interpolation.linear,
      );
    }
    return img.copyResize(
      source,
      height: maxSide,
      interpolation: img.Interpolation.linear,
    );
  }

  /// Miniaturka ogłoszenia: max 1024 px i poniżej 150 KB JPEG.
  static Uint8List? compressListingBytes(Uint8List bytes) {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return null;
    var work = _fitLongestSide(decoded, listingMaxWidth);
    Uint8List? smallest;
    for (final quality in _listingQualities) {
      final jpeg = Uint8List.fromList(img.encodeJpg(work, quality: quality));
      smallest = jpeg;
      if (jpeg.length <= listingMaxBytes) return jpeg;
    }
    for (final side in [720, 480]) {
      work = _fitLongestSide(work, side);
      final jpeg = Uint8List.fromList(img.encodeJpg(work, quality: 40));
      smallest = jpeg;
      if (jpeg.length <= listingMaxBytes) return jpeg;
    }
    if (smallest != null && smallest.length <= listingMaxBytes) return smallest;
    return null;
  }

  static String? encodeListingBase64FromBytes(Uint8List bytes) {
    final jpeg = compressListingBytes(bytes);
    if (jpeg == null || jpeg.isEmpty) return null;
    final encoded = base64Encode(jpeg);
    Base64ImageCache.remember(encoded, jpeg);
    return encoded;
  }

  static Future<String?> encodeListingBase64(String path) async {
    try {
      final file = File(path);
      if (!file.existsSync()) return null;
      final bytes = await file.readAsBytes();
      if (isFlutterWidgetTest) {
        return encodeListingBase64FromBytes(bytes);
      }
      final jpeg = await compute(compressListingBytes, bytes);
      if (jpeg == null || jpeg.isEmpty) return null;
      final encoded = base64Encode(jpeg);
      Base64ImageCache.remember(encoded, jpeg);
      return encoded;
    } catch (_) {
      return null;
    }
  }
}
