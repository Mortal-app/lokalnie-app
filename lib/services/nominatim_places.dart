import 'dart:convert';
import 'dart:io';

import '../utils/flutter_runtime.dart';
import '../utils/privacy_log.dart';

/// Podpowiedzi adresu z OSM Nominatim — tylko po debounce, po wpisanym tekście.
class NominatimPlaces {
  static const minQueryLength = 3;
  static const limit = 5;

  static Future<List<String>> lookup(String query) async {
    if (isFlutterWidgetTest) return const [];
    final trimmed = query.trim();
    if (trimmed.length < minQueryLength) return const [];
    final uri = Uri.https('nominatim.openstreetmap.org', '/search', {
      'q': trimmed,
      'format': 'jsonv2',
      'limit': '$limit',
      'addressdetails': '0',
      'countrycodes': 'pl',
    });
    final client = HttpClient();
    try {
      final request = await client.getUrl(uri);
      request.headers.set(
        'User-Agent',
        'Lokalnie/1.0 (sfgame1818@gmail.com)',
      );
      request.headers.set('Accept-Language', 'pl');
      final response = await request.close().timeout(
        const Duration(seconds: 4),
      );
      if (response.statusCode != 200) return const [];
      final body = await response.transform(utf8.decoder).join();
      final data = jsonDecode(body);
      if (data is! List) return const [];
      final names = <String>[];
      for (final item in data) {
        if (item is! Map) continue;
        final name = item['display_name'];
        if (name is String && name.trim().isNotEmpty) {
          names.add(name.trim());
        }
        if (names.length >= limit) break;
      }
      return names;
    } catch (error) {
      PrivacyLog.debug('Nominatim lookup FAILED', error);
      return const [];
    } finally {
      client.close(force: true);
    }
  }
}
