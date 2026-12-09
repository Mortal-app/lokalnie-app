import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/main.dart';
import 'package:lokalnie_widzew/screens/announcements_map_screen.dart';
import 'package:lokalnie_widzew/screens/home_screen.dart';
import 'package:lokalnie_widzew/screens/profile_screen.dart';
import 'package:lokalnie_widzew/screens/saved_announcements_screen.dart';
import 'package:lokalnie_widzew/screens/conversations_list_screen.dart';
import 'package:lokalnie_widzew/services/app_store.dart';
import 'package:lokalnie_widzew/widgets/main_chrome_actions.dart';
import 'package:lokalnie_widzew/widgets/main_tab_switcher.dart';
import 'package:lokalnie_widzew/widgets/section_loading_view.dart';

void _enlarge(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _pumpApp(WidgetTester tester) async {
  _enlarge(tester);
  await tester.pumpWidget(LokalnieWidzewApp(store: MemoryAppStore()));
  await tester.pumpAndSettle();
}

Future<void> _openTab(WidgetTester tester, String label) async {
  await tester.tap(find.text(label).last);
  await tester.pumpAndSettle();
}

void _expectVisibleChrome() {
  expect(find.byKey(MainChromeActions.proposeKey), findsOneWidget);
  expect(find.byKey(MainChromeActions.notificationsKey), findsOneWidget);
  expect(find.byKey(MainChromeActions.settingsKey), findsOneWidget);
}

void main() {
  testWidgets('tab switcher fades, slides and keeps visited children', (
    tester,
  ) async {
    var index = 0;
    final homeField = TextEditingController(text: 'osiedle');
    addTearDown(homeField.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            return Scaffold(
              body: MainTabSwitcher(
                key: MainTabSwitcher.hostKey,
                index: index,
                duration: MainTabSwitcher.switchDuration,
                children: [
                  TextField(key: const ValueKey('cached-home'), controller: homeField),
                  const Text('cached-saved', key: ValueKey('cached-saved')),
                  const Text('cached-messages', key: ValueKey('cached-messages')),
                  const Text('cached-profile', key: ValueKey('cached-profile')),
                ],
              ),
              bottomNavigationBar: NavigationBar(
                selectedIndex: index,
                onDestinationSelected: (next) => setState(() => index = next),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    label: 'Główna',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.bookmark_border),
                    label: 'Zapisane',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.chat_bubble_outline),
                    label: 'Wiadomości',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    label: 'Profil',
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );

    expect(find.byType(IndexedStack), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(MainTabSwitcher.hostKey),
        matching: find.byType(FadeTransition),
      ),
      findsWidgets,
    );
    expect(
      find.descendant(
        of: find.byKey(MainTabSwitcher.hostKey),
        matching: find.byType(SlideTransition),
      ),
      findsWidgets,
    );
    expect(find.byType(TextField), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zostaje');
    await tester.tap(find.text('Zapisane'));
    await tester.pump();
    final incoming = tester.widget<FadeTransition>(
      find.byKey(const ValueKey('tab-fade-1')),
    );
    final outgoing = tester.widget<FadeTransition>(
      find.byKey(const ValueKey('tab-fade-0')),
    );
    expect(incoming.opacity.value, lessThan(1));
    expect(outgoing.opacity.value, greaterThan(0));
    expect(find.text('zostaje'), findsOneWidget);
    expect(find.text('cached-saved'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(find.text('Profil'));
    await tester.pump(const Duration(milliseconds: 40));
    await tester.pumpAndSettle();
    expect(find.text('cached-profile'), findsOneWidget);

    await tester.tap(find.text('Wiadomości'));
    await tester.pumpAndSettle();
    expect(find.text('cached-messages'), findsOneWidget);

    await tester.tap(find.text('Główna'));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('zostaje'), findsOneWidget);
  });

  testWidgets('bottom bar switches Home, Saved, Map, Messages and Profile', (
    tester,
  ) async {
    await _pumpApp(tester);

    expect(find.byKey(MainTabSwitcher.hostKey), findsOneWidget);
    expect(find.byType(IndexedStack), findsWidgets);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(SavedAnnouncementsScreen), findsNothing);
    _expectVisibleChrome();

    final homeState = tester.state(find.byType(HomeScreen));

    await _openTab(tester, 'Zapisane');
    expect(find.byType(SavedAnnouncementsScreen), findsOneWidget);
    expect(find.text('Zapisane ogłoszenia'), findsOneWidget);
    expect(find.byType(HomeScreen, skipOffstage: false), findsOneWidget);
    _expectVisibleChrome();

    await _openTab(tester, 'Mapa');
    expect(find.byType(AnnouncementsMapScreen), findsOneWidget);
    expect(find.text('Mapa'), findsWidgets);
    expect(find.text('Wszystkie'), findsOneWidget);
    _expectVisibleChrome();

    await _openTab(tester, 'Wiadomości');
    expect(find.byType(MessagesHub), findsOneWidget);
    expect(
      find.widgetWithText(ChromeAppBarTitle, 'Wiadomości'),
      findsOneWidget,
    );
    _expectVisibleChrome();

    await _openTab(tester, 'Profil');
    expect(find.byType(ProfileScreen), findsOneWidget);
    expect(find.text('Profil'), findsWidgets);
    expect(find.text('Zapisane ogłoszenia'), findsNothing);
    _expectVisibleChrome();

    await _openTab(tester, 'Główna');
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(tester.state(find.byType(HomeScreen)), same(homeState));
    expect(find.byType(SavedAnnouncementsScreen, skipOffstage: false), findsOneWidget);
    expect(find.byType(AnnouncementsMapScreen, skipOffstage: false), findsOneWidget);
    expect(find.byType(MessagesHub, skipOffstage: false), findsOneWidget);
    expect(find.byType(ProfileScreen, skipOffstage: false), findsOneWidget);
    _expectVisibleChrome();

    await tester.tap(find.byKey(MainChromeActions.settingsKey));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('dark-mode-switch')), findsOneWidget);
  });

  testWidgets('tab switch keeps the shell filled and never blanks the body', (
    tester,
  ) async {
    await _pumpApp(tester);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    for (final label in ['Zapisane', 'Mapa', 'Wiadomości', 'Profil', 'Główna']) {
      await tester.tap(find.text(label).last);
      await tester.pump();
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byKey(MainTabSwitcher.hostKey), findsOneWidget);
      expect(
        tester.getSize(find.byKey(MainTabSwitcher.hostKey)).height,
        greaterThan(200),
      );
      await tester.pumpAndSettle();
    }
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Kategorie usług i pomocy'), findsOneWidget);
  });

  testWidgets('changing a category keeps home content on screen', (
    tester,
  ) async {
    await _pumpApp(tester);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('category-Inne')),
      240,
      scrollable: find
          .descendant(
            of: find.byKey(const ValueKey('home-list')),
            matching: find.byWidgetPredicate(
              (widget) =>
                  widget is Scrollable &&
                  widget.axisDirection == AxisDirection.down,
            ),
          )
          .first,
    );
    await tester.tap(find.byKey(const ValueKey('category-Inne')));
    await tester.pump();
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byKey(const ValueKey('home-feed-host')), findsOneWidget);
    expect(
      tester.getSize(find.byKey(const ValueKey('home-feed-host'))).height,
      greaterThan(200),
    );
    expect(find.byKey(const ValueKey('category-Inne')), findsOneWidget);
    expect(find.byKey(MainTabSwitcher.hostKey), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byKey(const ValueKey('home-feed-host')), findsOneWidget);
  });

  testWidgets('section loading shows a centered themed Ładowanie... mark', (
    tester,
  ) async {
    await tester.pumpWidget(
      AppLocalizations(
        locale: AppLocale.pl,
        child: const MaterialApp(
          home: Scaffold(body: SectionLoadingView()),
        ),
      ),
    );
    expect(find.byKey(SectionLoadingView.hostKey), findsOneWidget);
    expect(find.text('Ładowanie...'), findsOneWidget);
    expect(find.byIcon(Icons.location_on_rounded), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });
}
