import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/models/app_snapshot.dart';
import 'package:lokalnie_widzew/screens/home_screen.dart';

void _enlarge(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 2200);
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

ScrollController _homeController(WidgetTester tester) {
  return tester
      .widget<CustomScrollView>(find.byKey(const ValueKey('home-list')))
      .controller!;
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

void main() {
  testWidgets('system back on home scrolls the feed to the top', (tester) async {
    await _pumpHome(tester);
    final controller = _homeController(tester);
    controller.jumpTo(480);
    await tester.pump();
    expect(controller.offset, greaterThan(100));

    final popped = await tester.binding.handlePopRoute();
    expect(popped, isTrue);
    await tester.pumpAndSettle();

    expect(_homeController(tester).offset, closeTo(0, 1));
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('system back clears a category filter and returns to the top', (
    tester,
  ) async {
    await _pumpHome(tester);
    final category = find.byKey(const ValueKey('category-Oddam/Kupię'));
    await tester.scrollUntilVisible(category, 240, scrollable: _homeScrollable());
    await tester.tap(category);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('home-subview-back')), findsOneWidget);

    final filtered = _homeController(tester);
    if (filtered.position.maxScrollExtent > 40) {
      filtered.jumpTo(filtered.position.maxScrollExtent);
      await tester.pump();
    }

    final popped = await tester.binding.handlePopRoute();
    expect(popped, isTrue);
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('home-subview-back')), findsNothing);
    expect(_homeController(tester).offset, closeTo(0, 1));
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('system back at the top of home does not detach the list', (
    tester,
  ) async {
    await _pumpHome(tester);
    expect(_homeController(tester).offset, 0);

    final popped = await tester.binding.handlePopRoute();
    expect(popped, isTrue);
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('home-list')), findsOneWidget);
    expect(_homeController(tester).hasClients, isTrue);
    expect(tester.takeException(), isNull);
  });
}
