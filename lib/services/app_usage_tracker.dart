import 'dart:math' as math;

import 'package:shared_preferences/shared_preferences.dart';

/// Czas spędzony w aplikacji: sekundy w SharedPreferences + bieżąca sesja.
///
/// Ujemne delty i skoki zegara są obcinane, żeby licznik nie zamarzał
/// ani nie skakał o dni. Ułamek minuty zostaje w sekundach.
class AppUsageTracker {
  static const maxSessionSlice = Duration(hours: 6);
  static const prefsKey = 'timeSpentSeconds';

  static Duration displayed({
    required int savedMs,
    required DateTime? sessionStartedAt,
    required DateTime now,
  }) {
    final saved = Duration(milliseconds: savedMs < 0 ? 0 : savedMs);
    final start = sessionStartedAt;
    if (start == null) return saved;
    return saved + _clampedDelta(start, now);
  }

  static int commitMs({
    required int savedMs,
    required DateTime? sessionStartedAt,
    required DateTime now,
  }) {
    return displayed(
      savedMs: savedMs,
      sessionStartedAt: sessionStartedAt,
      now: now,
    ).inMilliseconds;
  }

  static Duration _clampedDelta(DateTime start, DateTime now) {
    var delta = now.difference(start);
    if (delta.isNegative) return Duration.zero;
    if (delta > maxSessionSlice) return maxSessionSlice;
    return delta;
  }

  static int secondsFromMs(int milliseconds) {
    if (milliseconds <= 0) return 0;
    return milliseconds ~/ 1000;
  }

  static int msFromSeconds(int seconds) {
    if (seconds <= 0) return 0;
    return seconds * 1000;
  }

  static int mergeMs({
    required int localMs,
    required int extraSeconds,
  }) {
    final local = localMs < 0 ? 0 : localMs;
    final extra = extraSeconds < 0 ? 0 : extraSeconds;
    return math.max(local, msFromSeconds(extra));
  }

  static int unsyncedSeconds({
    required int committedMs,
    required int syncedSeconds,
  }) {
    final total = secondsFromMs(committedMs);
    final synced = syncedSeconds < 0 ? 0 : syncedSeconds;
    if (total <= synced) return 0;
    return total - synced;
  }

  static Future<int> loadLocalSeconds() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final value = preferences.getInt(prefsKey) ?? 0;
      return value < 0 ? 0 : value;
    } catch (_) {
      return 0;
    }
  }

  static Future<void> saveLocalSeconds(int seconds) async {
    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setInt(prefsKey, seconds < 0 ? 0 : seconds);
    } catch (_) {}
  }

  static String format(Duration duration, {String locale = 'pl'}) {
    final totalMinutes = duration.inMinutes;
    if (totalMinutes < 1) {
      return switch (locale) {
        'uk' => 'менше хвилини',
        'en' => 'less than a minute',
        _ => 'mniej niż minutę',
      };
    }
    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;
    if (hours == 0) {
      return '$minutes min';
    }
    if (minutes == 0) {
      return switch (locale) {
        'uk' => '$hours год',
        'en' => hours == 1 ? '1 h' : '$hours h',
        _ => '$hours godz.',
      };
    }
    return switch (locale) {
      'uk' => '$hours год $minutes хв',
      'en' => '$hours h $minutes min',
      _ => '$hours godz. $minutes min',
    };
  }
}
