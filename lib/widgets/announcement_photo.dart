import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../models/announcement.dart';
import '../theme/widzew_ui.dart';
import '../utils/base64_image_cache.dart';

/// Ramka zdjęcia ogłoszenia: stała proporcja 4:3, tło i contain
/// (bez rozciągania i obcinania krawędzi).
class AnnouncementPhotoFrame extends StatelessWidget {
  static const aspectRatio = 4 / 3;

  final Widget child;
  final Widget? overlay;
  final bool compact;

  const AnnouncementPhotoFrame({
    super.key,
    required this.child,
    this.overlay,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final radius = compact
        ? const BorderRadius.all(Radius.circular(12))
        : WidzewUi.borderRadius;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: radius,
        border: Border.all(
          color: scheme.outline.withValues(alpha: 0.35),
        ),
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: AspectRatio(
          aspectRatio: aspectRatio,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: ColoredBox(color: scheme.surfaceContainerHighest),
              ),
              Positioned.fill(child: child),
              if (overlay != null) Positioned.fill(child: overlay!),
            ],
          ),
        ),
      ),
    );
  }
}

class AnnouncementPhoto extends StatelessWidget {
  final Announcement announcement;
  final BoxFit fit;
  final double? memCacheWidth;
  final double? memCacheHeight;
  final bool compact;

  const AnnouncementPhoto({
    super.key,
    required this.announcement,
    this.fit = BoxFit.contain,
    this.memCacheWidth,
    this.memCacheHeight,
    this.compact = false,
  });

  static Uint8List? decodeBytes(Announcement announcement) {
    final raw = _raw(announcement);
    if (raw == null) return null;
    return Base64ImageCache.decodeFor(id: announcement.id, raw: raw);
  }

  static MemoryImage? providerOf(Announcement announcement) {
    final raw = _raw(announcement);
    if (raw == null) return null;
    return Base64ImageCache.imageFor(id: announcement.id, raw: raw);
  }

  static String? _raw(Announcement announcement) {
    final embedded = announcement.imageBase64;
    if (embedded != null && embedded.isNotEmpty) return embedded;
    final url = announcement.imageUrl;
    if (url != null && url.startsWith('data:image')) return url;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final cacheWidth = memCacheWidth == null
        ? WidzewUi.listingThumbCachePixels(context, compact: compact)
        : WidzewUi.imageCachePixels(context, memCacheWidth!);
    final cacheHeight = memCacheHeight == null
        ? null
        : WidzewUi.imageCachePixels(context, memCacheHeight!);
    final provider = providerOf(announcement);
    if (provider != null) {
      return Image(
        image: ResizeImage(
          provider,
          width: cacheWidth,
          height: cacheHeight,
        ),
        fit: fit,
        gaplessPlayback: true,
        filterQuality: FilterQuality.low,
        errorBuilder: (_, _, _) => const _PhotoFallback(),
      );
    }

    final url = announcement.imageUrl;
    if (url != null &&
        url.isNotEmpty &&
        (url.startsWith('http://') || url.startsWith('https://'))) {
      return Image.network(
        url,
        fit: fit,
        cacheWidth: cacheWidth,
        cacheHeight: cacheHeight,
        gaplessPlayback: true,
        filterQuality: FilterQuality.low,
        errorBuilder: (_, _, _) => const _PhotoFallback(),
      );
    }

    final path = announcement.imagePath;
    if (!kIsWeb && path != null && path.isNotEmpty) {
      return Image.file(
        File(path),
        fit: fit,
        cacheWidth: cacheWidth,
        cacheHeight: cacheHeight,
        gaplessPlayback: true,
        filterQuality: FilterQuality.low,
        errorBuilder: (_, _, _) => const _PhotoFallback(),
      );
    }

    return const _PhotoFallback();
  }
}

class _PhotoFallback extends StatelessWidget {
  const _PhotoFallback();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.red.shade50,
      child: const Center(
        child: Icon(Icons.broken_image_outlined, color: Color(0xFFD32F2F)),
      ),
    );
  }
}
