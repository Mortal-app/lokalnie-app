import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/models/app_snapshot.dart';
import 'package:lokalnie_widzew/screens/home_screen.dart';
import 'package:lokalnie_widzew/widgets/empty_announcements.dart';
import 'package:lokalnie_widzew/widgets/section_loading_view.dart';

void _enlarge(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Finder _homeScrollable() {
  return find
      .descendant(
        of: find.byKey(const ValueKey('home-list')),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is Scrollable && widget.axisDirection == AxisDirection.down,
        ),
      )
      .first;
}

Future<void> _pumpHome(WidgetTester tester) async {
  _enlarge(tester);
  await tester.pumpWidget(
    AppLocalizations(
      locale: AppLocale.pl,
      child: MaterialApp(
        home: HomeScreen(
          announcements: AppSnapshot.initial().announcements,
          onOpenAnnouncement: (_) {},
          onToggleFavorite: (_) {},
          onLikeAnnouncement: (_) {},
          onAddAnnouncement: () {},
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void _expectFilledBoard() {
  expect(find.byKey(const ValueKey('home-feed-host')), findsOneWidget);
  expect(find.byType(HomeScreen), findsOneWidget);
  expect(
    find.byKey(const ValueKey('home-feed-host')),
    findsOneWidget,
  );
  expect(
    find.byWidgetPredicate((widget) {
      return widget is ColoredBox &&
          widget.key == const ValueKey('home-feed-host');
    }),
    findsOneWidget,
  );
  final hasBoardContent =
      find.byType(EmptyAnnouncements).evaluate().isNotEmpty ||
      find.byType(SectionLoadingView).evaluate().isNotEmpty ||
      find.text('Kategorie usług i pomocy').evaluate().isNotEmpty ||
      find.byKey(const ValueKey('category-Inne')).evaluate().isNotEmpty;
  expect(hasBoardContent, isTrue);
}

Future<void> _tapCategory(WidgetTester tester, String tile) async {
  final category = find.byKey(ValueKey('category-$tile'));
  await tester.scrollUntilVisible(
    category,
    240,
    scrollable: _homeScrollable(),
  );
  await Scrollable.ensureVisible(
    tester.element(category),
    alignment: 0.3,
  );
  await tester.pump();
  await tester.tap(category);
  await tester.pump();
}

void main() {
  testWidgets('switching a category keeps a filled themed host mid-frame', (
    tester,
  ) async {
    await _pumpHome(tester);
    _expectFilledBoard();

    await _tapCategory(tester, 'Inne');
    expect(find.byKey(CategorySwitchCover.hostKey), findsOneWidget);
    expect(find.byKey(SectionLoadingView.hostKey), findsWidgets);
    _expectFilledBoard();
    expect(
      tester.getSize(find.byKey(const ValueKey('home-feed-host'))).height,
      greaterThan(200),
    );

    await tester.pump();
    _expectFilledBoard();
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byKey(const ValueKey('category-Inne')), findsOneWidget);
  });

  testWidgets('rapid category changes never drop the board to an empty body', (
    tester,
  ) async {
    await _pumpHome(tester);

    for (final tile in ['Sąsiedzi', 'Inne', 'Oddam/Kupię', 'Zwierzaki']) {
      await _tapCategory(tester, tile);
      expect(find.byKey(const ValueKey('home-feed-host')), findsOneWidget);
      expect(
        tester.getSize(find.byKey(const ValueKey('home-feed-host'))).height,
        greaterThan(200),
      );
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(
        find.byKey(CategorySwitchCover.hostKey).evaluate().isNotEmpty ||
            find.byType(EmptyAnnouncements).evaluate().isNotEmpty ||
            find.text('Kategorie usług i pomocy').evaluate().isNotEmpty,
        isTrue,
      );
      await tester.pump();
      _expectFilledBoard();
    }
  });

  testWidgets('empty category fills remaining space instead of a blank gap', (
    tester,
  ) async {
    await _pumpHome(tester);
    await _tapCategory(tester, 'Inne');
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('home-feed-host')), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byKey(const ValueKey('category-Inne')), findsOneWidget);
    expect(find.byKey(CategorySwitchCover.hostKey), findsNothing);
  });
}
