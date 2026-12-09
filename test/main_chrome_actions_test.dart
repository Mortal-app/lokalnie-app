import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/main.dart';
import 'package:lokalnie_widzew/services/app_store.dart';
import 'package:lokalnie_widzew/widgets/main_chrome_actions.dart';

Finder _messagesAppBarTitle() =>
    find.widgetWithText(ChromeAppBarTitle, 'Wiadomości');

void _expectMessagesTitleFits(WidgetTester tester) {
  expect(_messagesAppBarTitle(), findsOneWidget);
  final title = tester.getRect(_messagesAppBarTitle());
  final bulb = tester.getRect(find.byKey(MainChromeActions.proposeKey));
  expect(title.right, lessThanOrEqualTo(bulb.left + 1));
  final paragraph = tester.renderObject<RenderParagraph>(
    find.descendant(
      of: _messagesAppBarTitle(),
      matching: find.byType(RichText),
    ),
  );
  expect(paragraph.text.toPlainText(), 'Wiadomości');
  expect(paragraph.didExceedMaxLines, isFalse);
}

void _setSurface(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _pumpApp(WidgetTester tester, {Size? size}) async {
  _setSurface(tester, size ?? const Size(800, 1600));
  await tester.pumpWidget(LokalnieWidzewApp(store: MemoryAppStore()));
  await tester.pumpAndSettle();
}

Future<void> _openTab(WidgetTester tester, String label) async {
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
}

void _expectChromeIcons() {
  expect(find.byKey(MainChromeActions.proposeKey), findsOneWidget);
  expect(find.byKey(MainChromeActions.notificationsKey), findsOneWidget);
  expect(find.byKey(MainChromeActions.settingsKey), findsOneWidget);
  expect(find.byTooltip('Zaproponuj zmianę'), findsOneWidget);
  expect(find.byTooltip('Centrum powiadomień'), findsOneWidget);
  expect(find.byTooltip('Ustawienia'), findsOneWidget);
}

void main() {
  testWidgets('main tabs show ideas, notifications and settings icons', (
    tester,
  ) async {
    await _pumpApp(tester);
    _expectChromeIcons();

    await _openTab(tester, 'Zapisane');
    expect(find.text('Zapisane'), findsWidgets);
    _expectChromeIcons();

    await _openTab(tester, 'Mapa');
    expect(find.text('Mapa'), findsWidgets);
    _expectChromeIcons();

    await _openTab(tester, 'Wiadomości');
    _expectMessagesTitleFits(tester);
    _expectChromeIcons();

    await _openTab(tester, 'Profil');
    expect(find.text('Profil'), findsWidgets);
    _expectChromeIcons();

    await _openTab(tester, 'Główna');
    _expectChromeIcons();
  });

  testWidgets('chrome icons open propose, notifications and settings', (
    tester,
  ) async {
    await _pumpApp(tester);

    await tester.tap(find.byKey(MainChromeActions.proposeKey));
    await tester.pumpAndSettle();
    expect(find.text('Masz pomysł na ulepszenie?'), findsOneWidget);
    await tester.tap(find.text('Anuluj'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(MainChromeActions.notificationsKey));
    await tester.pumpAndSettle();
    expect(find.text('Powiadomienia'), findsOneWidget);
    expect(find.text('Prace serwisowe na osiedlu'), findsNothing);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(MainChromeActions.settingsKey));
    await tester.pumpAndSettle();
    expect(find.text('Ustawienia'), findsOneWidget);
    expect(find.byKey(const ValueKey('dark-mode-switch')), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await _openTab(tester, 'Wiadomości');
    await tester.tap(find.byKey(MainChromeActions.proposeKey));
    await tester.pumpAndSettle();
    expect(find.text('Masz pomysł na ulepszenie?'), findsOneWidget);
    await tester.tap(find.text('Anuluj'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(MainChromeActions.notificationsKey));
    await tester.pumpAndSettle();
    expect(find.text('Powiadomienia'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await _openTab(tester, 'Zapisane');
    await tester.tap(find.byKey(MainChromeActions.settingsKey));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('dark-mode-switch')), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await _openTab(tester, 'Profil');
    await tester.tap(find.byKey(MainChromeActions.proposeKey));
    await tester.pumpAndSettle();
    expect(find.text('Masz pomysł na ulepszenie?'), findsOneWidget);
    await tester.tap(find.text('Anuluj'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(MainChromeActions.notificationsKey));
    await tester.pumpAndSettle();
    expect(find.text('Powiadomienia'), findsOneWidget);
  });

  testWidgets('messages title fits beside chrome icons on a narrow screen', (
    tester,
  ) async {
    await _pumpApp(tester, size: const Size(360, 800));
    _expectChromeIcons();
    await _openTab(tester, 'Zapisane');
    _expectChromeIcons();
    await _openTab(tester, 'Wiadomości');
    _expectMessagesTitleFits(tester);
    _expectChromeIcons();
    await _openTab(tester, 'Profil');
    _expectChromeIcons();
    expect(tester.takeException(), isNull);
  });

  testWidgets('chrome icons keep even gaps and a right inset', (tester) async {
    _setSurface(tester, const Size(800, 1600));
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            titleSpacing: kChromeTitleSpacing,
            actionsPadding: kChromeActionsPadding,
            title: const ChromeAppBarTitle('Lokalnie'),
            actions: [
              MainChromeActions(
                userName: 'Sąsiad',
                unreadCount: 7,
                onOpenNotifications: () {},
                onOpenSettings: () {},
              ),
            ],
          ),
        ),
      ),
    );

    final bulb = tester.getRect(find.byKey(MainChromeActions.proposeKey));
    final bell = tester.getRect(find.byKey(MainChromeActions.notificationsKey));
    final gear = tester.getRect(find.byKey(MainChromeActions.settingsKey));
    final firstGap = bell.left - bulb.right;
    final secondGap = gear.left - bell.right;
    expect(firstGap, closeTo(MainChromeActions.iconGap, 0.5));
    expect(secondGap, closeTo(firstGap, 0.5));
    expect(firstGap, greaterThanOrEqualTo(4));
    expect(tester.getSize(find.byType(AppBar)).width - gear.right, greaterThanOrEqualTo(6));

    final badge = tester.getRect(find.text('7'));
    expect(badge.overlaps(gear), isFalse);
    expect(badge.overlaps(bulb), isFalse);
  });

  testWidgets('narrow chrome keeps the section title beside spaced icons', (
    tester,
  ) async {
    await _pumpApp(tester, size: const Size(360, 800));
    await _openTab(tester, 'Wiadomości');
    final title = tester.getRect(_messagesAppBarTitle());
    expect(title.width, greaterThan(80));
    _expectMessagesTitleFits(tester);
    _expectChromeIcons();
  });
}
