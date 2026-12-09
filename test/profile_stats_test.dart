import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/main.dart';
import 'package:lokalnie_widzew/models/announcement.dart';
import 'package:lokalnie_widzew/models/community_stats.dart';
import 'package:lokalnie_widzew/services/app_store.dart';
import 'package:lokalnie_widzew/services/app_usage_tracker.dart';
import 'package:lokalnie_widzew/services/user_session_firestore.dart';
import 'package:lokalnie_widzew/services/network_gate.dart';
import 'package:lokalnie_widzew/services/stats_service.dart';
import 'package:lokalnie_widzew/widgets/community_stats_panel.dart';

Announcement _post({
  required String title,
  required String author,
  AnnouncementStatus status = AnnouncementStatus.current,
  DateTime? publishedAt,
}) {
  return Announcement(
    title: title,
    category: 'Sąsiedzi',
    subDistrict: 'Twoja okolica',
    time: 'Teraz',
    icon: Icons.campaign,
    publishedAt: publishedAt ?? DateTime(2026, 10, 13, 12),
    authorName: author,
    status: status,
  );
}

void main() {
  test('usage tracker adds the live session to saved time', () {
    final start = DateTime(2026, 11, 22, 12);
    final now = start.add(const Duration(minutes: 7));
    final shown = AppUsageTracker.displayed(
      savedMs: const Duration(hours: 1).inMilliseconds,
      sessionStartedAt: start,
      now: now,
    );
    expect(shown, const Duration(hours: 1, minutes: 7));
  });

  test('usage tracker ignores clock rollback and caps a runaway session', () {
    final start = DateTime(2026, 11, 22, 12);
    expect(
      AppUsageTracker.displayed(
        savedMs: 1000,
        sessionStartedAt: start,
        now: start.subtract(const Duration(hours: 2)),
      ),
      const Duration(milliseconds: 1000),
    );
    final capped = AppUsageTracker.displayed(
      savedMs: 0,
      sessionStartedAt: start,
      now: start.add(const Duration(days: 3)),
    );
    expect(capped, AppUsageTracker.maxSessionSlice);
  });

  test('usage tracker formats Polish durations for the profile tile', () {
    expect(
      AppUsageTracker.format(Duration.zero),
      'mniej niż minutę',
    );
    expect(
      AppUsageTracker.format(const Duration(minutes: 12)),
      '12 min',
    );
    expect(
      AppUsageTracker.format(const Duration(hours: 2, minutes: 5)),
      '2 godz. 5 min',
    );
  });

  test('usage tracker keeps sub-minute seconds and merges the larger source', () {
    expect(AppUsageTracker.secondsFromMs(45999), 45);
    expect(AppUsageTracker.msFromSeconds(45), 45000);
    expect(
      AppUsageTracker.mergeMs(localMs: 12000, extraSeconds: 40),
      40000,
    );
    expect(
      AppUsageTracker.mergeMs(localMs: 90000, extraSeconds: 40),
      90000,
    );
    expect(
      AppUsageTracker.unsyncedSeconds(committedMs: 90500, syncedSeconds: 40),
      50,
    );
    expect(
      AppUsageTracker.unsyncedSeconds(committedMs: 39000, syncedSeconds: 40),
      0,
    );
  });

  test('usage tracker writes seconds to SharedPreferences', () async {
    SharedPreferences.setMockInitialValues({});
    await AppUsageTracker.saveLocalSeconds(45);
    expect(await AppUsageTracker.loadLocalSeconds(), 45);
  });

  test('firestore timeSpentSeconds parser ignores junk and negatives', () {
    expect(UserSessionFirestore.parseTimeSpentSeconds(null), isNull);
    expect(
      UserSessionFirestore.parseTimeSpentSeconds({'timeSpentSeconds': 77}),
      77,
    );
    expect(
      UserSessionFirestore.parseTimeSpentSeconds({'timeSpentSeconds': -3}),
      0,
    );
    expect(
      UserSessionFirestore.parseTimeSpentSeconds({'timeSpentSeconds': 12.9}),
      12,
    );
  });

  test('appUsageMs survives a local snapshot roundtrip', () {
    final snapshot = AppSnapshot.initial().copyWith(appUsageMs: 12345);
    final restored = AppSnapshot.fromJson(snapshot.toJson());
    expect(restored.appUsageMs, 12345);
    expect(restored.timeBankHours, snapshot.timeBankHours);
  });

  test('neighborsOnBoard counts unique authors of current listings', () {
    final stats = const StatsService().fromAppState(
      announcements: [
        _post(title: 'A', author: 'Ania'),
        _post(title: 'B', author: 'Ania'),
        _post(
          title: 'C',
          author: 'Jan',
          status: AnnouncementStatus.resolved,
        ),
        _post(title: 'D', author: 'Kasia'),
      ],
    );
    expect(stats.neighborsOnBoard, 2);
  });

  testWidgets('community stats panel is compact and uses Autorzy na tablicy', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CommunityStatsPanel(
            stats: CommunityStats(
              activeNeighborsThisWeek: 2,
              resolvedReports: 3,
              neighborsOnBoard: 4,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Życie osiedla w liczbach'), findsOneWidget);
    expect(find.text('Uratowane przedmioty'), findsNothing);
    expect(find.text('Aktywni sąsiedzi w tym tygodniu'), findsOneWidget);
    expect(find.text('Rozwiązane zgłoszenia'), findsOneWidget);
    expect(find.text('Autorzy na tablicy'), findsOneWidget);
    expect(find.text('Sąsiedzi na tablicy'), findsNothing);
    expect(find.byKey(const ValueKey('stat-authors-on-board')), findsOneWidget);
    expect(find.byType(Card), findsNWidgets(3));
    expect(CommunityStatsPanel.tilePadding.vertical, lessThan(24));
    expect(CommunityStatsPanel.valueFontSize, lessThan(22));
    expect(CommunityStatsPanel.iconSize, lessThan(20));

    final cards = find.byType(Card);
    final first = tester.getSize(cards.at(0));
    final second = tester.getSize(cards.at(1));
    final third = tester.getSize(cards.at(2));
    expect(first.height, lessThan(120));
    expect(second.width, closeTo(first.width, 1));
    expect(third.width, closeTo(first.width, 1));
    expect(second.height, closeTo(first.height, 1));
    expect(third.height, closeTo(first.height, 1));
  });

  testWidgets('profile shows saved app usage instead of time-bank hours', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final store = MemoryAppStore(
      AppSnapshot.initial().copyWith(
        appUsageMs: const Duration(hours: 2, minutes: 5).inMilliseconds,
      ),
    );
    await tester.pumpWidget(
      LokalnieWidzewApp(
        store: store,
        networkGate: FakeNetworkGate(current: false),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    final usage = find.byKey(const ValueKey('app-usage-tile'));
    await tester.scrollUntilVisible(
      usage,
      280,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('profile-list')),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is Scrollable && widget.axisDirection == AxisDirection.down,
        ),
      ).first,
    );
    await tester.ensureVisible(usage);
    await tester.pumpAndSettle();

    expect(find.text('Czas w aplikacji'), findsOneWidget);
    expect(find.textContaining('2 godz. 5 min'), findsOneWidget);
    expect(find.text('Godziny Banku Czasu'), findsNothing);
    expect(find.textContaining('pomocy sąsiedzkiej'), findsNothing);
    expect(find.text('Autorzy na tablicy'), findsOneWidget);
  });

  testWidgets('activity summary tiles share equal width and row height', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(LokalnieWidzewApp(store: MemoryAppStore()));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    final grid = find.byKey(const ValueKey('activity-summary-grid'));
    await tester.scrollUntilVisible(
      grid,
      280,
      scrollable: find
          .descendant(
            of: find.byKey(const ValueKey('profile-list')),
            matching: find.byWidgetPredicate(
              (widget) =>
                  widget is Scrollable &&
                  widget.axisDirection == AxisDirection.down,
            ),
          )
          .first,
    );
    await tester.ensureVisible(grid);
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('activity-summary-header'), skipOffstage: false),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('activity-summary-row-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('activity-summary-row-2')), findsNothing);
    expect(find.byKey(const ValueKey('stat-posted')), findsOneWidget);
    expect(find.byKey(const ValueKey('stat-favorites')), findsOneWidget);
    expect(find.byKey(const ValueKey('stat-reports')), findsOneWidget);
    expect(find.byKey(const ValueKey('stat-my-posts')), findsOneWidget);
    expect(find.byKey(const ValueKey('stat-area')), findsNothing);
    expect(find.text('Dodane ogłoszenia'), findsOneWidget);
    expect(find.text('Ulubione'), findsOneWidget);
    expect(find.text('Aktywny obszar'), findsNothing);
    expect(find.text('Wysłane zgłoszenia'), findsOneWidget);
    expect(find.text('Moje wpisy'), findsWidgets);
    expect(find.text('Domyślne osiedle'), findsNothing);
    expect(find.byKey(const ValueKey('pick-home-neighborhood')), findsNothing);
    expect(find.text('Potwierdź lokalizację GPS'), findsNothing);
    expect(find.text('Jednorazowy check GPS, bez logowania'), findsNothing);
    expect(tester.takeException(), isNull);

    final posted = tester.getRect(find.byKey(const ValueKey('stat-posted')));
    final favorites = tester.getRect(
      find.byKey(const ValueKey('stat-favorites')),
    );
    final reports = tester.getRect(find.byKey(const ValueKey('stat-reports')));
    final myPosts = tester.getRect(find.byKey(const ValueKey('stat-my-posts')));
    final gridBox = tester.getRect(grid);

    expect(posted.width, greaterThan(50));
    expect(favorites.width, closeTo(posted.width, 1));
    expect(reports.width, closeTo(posted.width, 1));
    expect(myPosts.width, closeTo(posted.width, 1));

    expect(favorites.height, closeTo(posted.height, 1));
    expect(reports.height, closeTo(posted.height, 1));
    expect(myPosts.height, closeTo(posted.height, 1));

    expect(favorites.top, closeTo(posted.top, 1));
    expect(reports.top, closeTo(posted.top, 1));
    expect(myPosts.top, closeTo(posted.top, 1));
    expect(favorites.left, greaterThan(posted.right));
    expect(reports.left, greaterThan(favorites.right));
    expect(myPosts.left, greaterThan(reports.right));
    expect(myPosts.right, lessThanOrEqualTo(gridBox.right + 0.5));
    expect(posted.left, greaterThanOrEqualTo(gridBox.left - 0.5));
  });

  testWidgets('localized usage title stays on the profile tile', (tester) async {
    await tester.pumpWidget(
      AppLocalizations(
        locale: AppLocale.pl,
        child: MaterialApp(
          home: Scaffold(
            body: ListTile(
              title: Builder(
                builder: (context) => Text(context.tr('timeBankTitle')),
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.text('Czas w aplikacji'), findsOneWidget);
  });
}
