import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/app_info.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/main.dart';
import 'package:lokalnie_widzew/models/announcement.dart';
import 'package:lokalnie_widzew/models/tradesperson_marketplace.dart';
import 'package:lokalnie_widzew/screens/conversations_list_screen.dart';
import 'package:lokalnie_widzew/screens/home_screen.dart';
import 'package:lokalnie_widzew/screens/my_announcements_screen.dart';
import 'package:lokalnie_widzew/screens/saved_announcements_screen.dart';
import 'package:lokalnie_widzew/screens/tradesperson_catalog_screen.dart';
import 'package:lokalnie_widzew/services/app_store.dart';
import 'package:lokalnie_widzew/services/network_gate.dart';
import 'package:lokalnie_widzew/utils/play_demo_data.dart';
import 'package:lokalnie_widzew/widgets/announcement_card.dart';
import 'package:lokalnie_widzew/widgets/tradesperson_listing_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

void _enlarge(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Widget _localized(Widget home) {
  return AppLocalizations(
    locale: AppLocale.pl,
    child: MaterialApp(home: home),
  );
}

Announcement _foreignListing() {
  return Announcement(
    title: 'Sprzedam rower',
    category: 'Sąsiedzi',
    subDistrict: 'Osiedle Słoneczne',
    time: 'Teraz',
    icon: Icons.pedal_bike,
    publishedAt: DateTime(2026, 10, 13, 11),
    description: 'Sprawny, odbiór na osiedlu.',
    isMine: false,
    authorName: 'Ania',
    authorUid: 'uid-ania',
  );
}

TradespersonListing _proListing() {
  return const TradespersonListing(
    id: 'tp-ania',
    displayName: 'Ania Hydraulik',
    trade: 'Hydraulika',
    description: 'Cieknące krany i kaloryfery.',
    rateLabel: 'od 80 zł',
    phone: '+48 600 111 222',
    subDistrict: 'Okolica',
    isPro: true,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    PlayDemoData.debugEnabled = null;
  });

  tearDown(() {
    PlayDemoData.debugEnabled = null;
  });

  test('privacy policy URL is a public https page', () {
    expect(
      AppInfo.privacyPolicyUrl,
      'https://mortal-app.github.io/lokalnie-app/privacy-policy.html',
    );
    expect(AppInfo.adminEmail, 'sfgame1818@gmail.com');
    expect(AppInfo.applicationId, 'pl.patryk.lokalnie');
  });

  testWidgets('empty home board offers a first listing button', (tester) async {
    _enlarge(tester);
    var added = 0;
    await tester.pumpWidget(
      _localized(
        HomeScreen(
          announcements: const [],
          onOpenAnnouncement: (_) {},
          onToggleFavorite: (_) {},
          onLikeAnnouncement: (_) {},
          onAddAnnouncement: () => added += 1,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('home-refresh')), findsOneWidget);
    expect(
      find.text('W tej okolicy nie ma jeszcze ogłoszeń.'),
      findsOneWidget,
    );
    expect(
      find.text('Dodaj pierwsze ogłoszenie albo zmień filtr okolicy.'),
      findsOneWidget,
    );
    final action = find.byKey(const ValueKey('empty-list-action'));
    await tester.scrollUntilVisible(
      action,
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(action);
    await tester.pump();
    expect(added, 1);
  });

  testWidgets('empty saved and messages lists keep a board action', (
    tester,
  ) async {
    _enlarge(tester);
    var browse = 0;
    await tester.pumpWidget(
      _localized(
        SavedAnnouncementsScreen(
          announcements: const [],
          onOpenAnnouncement: (_) {},
          onToggleFavorite: (_) {},
          onLikeAnnouncement: (_) {},
          onReportAnnouncement: (_, _) {},
          onBrowseBoard: () => browse += 1,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('saved-refresh')), findsOneWidget);
    expect(find.text('Nie masz jeszcze zapisanych ogłoszeń.'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('empty-list-action')));
    await tester.pump();
    expect(browse, 1);

    await tester.pumpWidget(
      _localized(
        ConversationsListScreen(
          conversations: const [],
          onOpenConversation: (_) {},
          onBrowseBoard: () => browse += 1,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('conversations-refresh')), findsOneWidget);
    expect(find.text('Przeglądaj tablicę'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('empty-list-action')));
    await tester.pump();
    expect(browse, 2);
  });

  testWidgets('empty my posts list offers add listing', (tester) async {
    _enlarge(tester);
    var added = 0;
    await tester.pumpWidget(
      _localized(
        MyAnnouncementsScreen(
          announcements: const [],
          onOpen: (_) {},
          onEdit: (item) async => item,
          onComplete: (_) {},
          onReopen: (_) {},
          onDelete: (_) {},
          onAddAnnouncement: () => added += 1,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('my-announcements-refresh')),
      findsOneWidget,
    );
    expect(find.text('Nie masz jeszcze aktywnych ogłoszeń.'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('empty-list-action')));
    await tester.pump();
    expect(added, 1);
  });

  testWidgets('empty tradesperson catalog keeps pull-to-refresh and copy', (
    tester,
  ) async {
    PlayDemoData.debugEnabled = false;
    _enlarge(tester);
    await tester.pumpWidget(
      _localized(
        TradespersonCatalogScreen(
          account: const TradespersonAccount(freeProForEveryone: true),
          clientName: 'Sąsiad',
          helpPosts: const [],
          onSubmitJob: (_) {},
          onOpenSubscription: () {},
          onPublishMine: () {},
          onAddHelpPost: (_) {},
          onAcceptHelpPost: (_) {},
          onToggleFavorite: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('catalog-refresh')), findsOneWidget);
    expect(
      find.text(
        'Nie ma jeszcze wizytówek fachowców. Gdy ktoś opublikuje ofertę, pojawi się tutaj.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('listing card exposes a write-to-author action', (tester) async {
    _enlarge(tester);
    var wrote = 0;
    final listing = _foreignListing();
    await tester.pumpWidget(
      _localized(
        Scaffold(
          body: AnnouncementCard(
            announcement: listing,
            onTap: () {},
            onFavoriteToggle: () {},
            onLike: () {},
            onWriteToAuthor: () => wrote += 1,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final button = find.byKey(
      ValueKey('card-write-to-author-${listing.heroTag}'),
    );
    expect(button, findsOneWidget);
    expect(find.text('Napisz'), findsOneWidget);
    await tester.tap(button);
    await tester.pump();
    expect(wrote, 1);
  });

  testWidgets('tradesperson card keeps a visible message action', (
    tester,
  ) async {
    _enlarge(tester);
    await tester.pumpWidget(
      _localized(
        Scaffold(
          body: TradespersonListingCard(
            listing: _proListing(),
            isFavorite: false,
            onOpen: () {},
            onToggleFavorite: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('tradesperson-message-tp-ania')),
      findsOneWidget,
    );
    expect(find.text('Napisz'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tradesperson-message-tp-ania')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
  });

  testWidgets('profile has no GPS check and guest can still browse', (
    tester,
  ) async {
    _enlarge(tester);
    await tester.pumpWidget(
      LokalnieWidzewApp(
        store: MemoryAppStore(),
        networkGate: FakeNetworkGate(current: false),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Poszukiwany hydraulik - ul. Główna'), findsOneWidget);
    expect(find.byTooltip('Dodaj ogłoszenie'), findsWidgets);

    await tester.tap(find.text('Profil').last);
    await tester.pumpAndSettle();
    expect(find.text('Potwierdź lokalizację GPS'), findsNothing);
    expect(find.text('Jednorazowy check GPS, bez logowania'), findsNothing);
    expect(find.text('Domyślne osiedle'), findsNothing);
    expect(find.text('Aktywny obszar'), findsNothing);
    expect(find.byKey(const ValueKey('pick-home-neighborhood')), findsNothing);
    expect(find.text('Tryb Kierowcy / Szybki Widok'), findsNothing);
    expect(find.textContaining('Wielkie przyciski'), findsNothing);
    expect(find.text('Alert drogowy'), findsNothing);

    await tester.tap(find.text('Główna').last);
    await tester.pumpAndSettle();
    expect(find.text('Poszukiwany hydraulik - ul. Główna'), findsOneWidget);
  });

  testWidgets('guest can open the public privacy policy tile', (tester) async {
    _enlarge(tester);
    await tester.pumpWidget(
      LokalnieWidzewApp(
        store: MemoryAppStore(),
        networkGate: FakeNetworkGate(current: false),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('profile-settings')));
    await tester.pumpAndSettle();
    final privacy = find.byKey(const ValueKey('settings-privacy-web'));
    await tester.scrollUntilVisible(
      privacy,
      240,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('settings-list')),
        matching: find.byType(Scrollable),
      ),
    );
    expect(privacy, findsOneWidget);
    await tester.tap(privacy);
    await tester.pump();
    expect(find.text('Ustawienia'), findsOneWidget);
  });
}
