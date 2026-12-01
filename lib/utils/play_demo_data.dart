import 'package:flutter/foundation.dart';

import 'flutter_runtime.dart';

/// Fikcyjne seedowane dane tylko w `flutter test`.
/// Na urządzeniu i w AAB tablica korzysta wyłącznie z Firestore.
class PlayDemoData {
  @visibleForTesting
  static bool? debugEnabled;

  static bool get enabled => debugEnabled ?? isFlutterWidgetTest;

  static List<T> orEmpty<T>(List<T> seeded) => enabled ? seeded : <T>[];

  static const catalogIds = {
    'pro-hydraulik-olechow',
    'pro-remonty-widzew',
    'pro-zamek-janow',
  };

  static const helpPostIds = {
    'help-kran-olechow',
    'help-zamek-janow',
    'help-malowanie-widzew',
  };

  static const announcementTitles = {
    'Uwaga! Dziki przy ul. Leśnej / w pobliżu parku',
    'Poszukiwany hydraulik - ul. Główna',
    'Znaleziono klucze w parku osiedlowym',
    'Awaria oświetlenia przy ul. Szkolnej',
    'Oddam sprawną pralkę za darmo (odbiór na osiedlu)',
  };

  static const samplePhones = {
    '+48 600 111 222',
    '+48 600 333 444',
    '+48 600 555 666',
    '+48 512 100 200',
    '+48 512 300 400',
    '+48 42 000 00 00',
  };
}
