/// Czas spędzony w aplikacji: zapis lokalny + bieżąca sesja.
///
/// Spark / SharedPreferences — bez Firestore. Ujemne delty i skoki zegara
/// są obcinane, żeby licznik nie zamarzał ani nie skakał o dni.
class AppUsageTracker {
  static const maxSessionSlice = Duration(hours: 6);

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
