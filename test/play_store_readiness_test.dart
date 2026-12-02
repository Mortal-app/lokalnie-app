import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/app_info.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/main.dart';
import 'package:lokalnie_widzew/models/announcement.dart';
import 'package:lokalnie_widzew/models/app_remote_settings.dart';
import 'package:lokalnie_widzew/models/neighbor_conversation.dart';
import 'package:lokalnie_widzew/models/neighbor_message.dart';
import 'package:lokalnie_widzew/models/tradesperson_marketplace.dart';
import 'package:lokalnie_widzew/screens/announcement_detail_screen.dart';
import 'package:lokalnie_widzew/screens/conversations_list_screen.dart';
import 'package:lokalnie_widzew/screens/messages_screen.dart';
import 'package:lokalnie_widzew/screens/tradesperson_catalog_screen.dart';
import 'package:lokalnie_widzew/services/announcements_firestore.dart';
import 'package:lokalnie_widzew/services/app_store.dart';
import 'package:lokalnie_widzew/services/firebase_session.dart';
import 'package:lokalnie_widzew/services/network_gate.dart';
import 'package:lokalnie_widzew/services/user_session_firestore.dart';
import 'package:lokalnie_widzew/utils/play_demo_data.dart';
import 'package:lokalnie_widzew/widgets/announcement_card.dart';
import 'package:lokalnie_widzew/widgets/empty_announcements.dart';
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

NeighborMessage _peerMessage() {
  return NeighborMessage(
    id: 'm1',
    text: 'Cześć',
    isMine: false,
    status: NeighborMessageStatus.sent,
    sentAt: DateTime(2026, 10, 13, 12),
    conversationId: 'c-ania',
    peerName: 'Ania',
    listingTitle: 'Sprzedam rower',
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

  test('production snapshot and catalog hide seeded demo content', () {
    PlayDemoData.debugEnabled = false;
    expect(PlayDemoData.enabled, isFalse);
    final snapshot = AppSnapshot.initial();
    expect(snapshot.announcements, isEmpty);
    expect(snapshot.polls, isEmpty);
    expect(snapshot.events, isEmpty);
    expect(snapshot.messages, isEmpty);
    expect(snapshot.services, isEmpty);
    expect(snapshot.blockedAuthorKeys, isEmpty);
    expect(
      snapshot.announcements.map((item) => item.title),
      isNot(contains('Poszukiwany hydraulik - ul. Główna')),
    );

    expect(
      TradespersonCatalog.visible(const TradespersonAccount()),
      isEmpty,
    );
    expect(const MarketplaceState().boardPosts, isEmpty);
    expect(const MarketplaceState().activeHelpPosts(), isEmpty);

    final restored = MarketplaceState.fromJson({
      'helpPosts': [
        {
          'id': 'help-kran-olechow',
          'title': 'Cieknie kran',
          'description': 'Demo',
          'clientName': 'Sąsiad',
          'clientPhone': '+48 512 100 200',
          'subDistrict': 'Okolica',
          'createdAt': DateTime(2026, 10, 13).toIso8601String(),
        },
      ],
    });
    expect(restored.boardPosts, isEmpty);
    expect(restored.helpPosts, isEmpty);
  });

  test('debug keeps seeded catalog phones for local tests', () {
    PlayDemoData.debugEnabled = true;
    final listings = TradespersonCatalog.visible(const TradespersonAccount());
    expect(listings, isNotEmpty);
    expect(
      listings.map((item) => item.phone),
      contains('+48 600 111 222'),
    );
    expect(AppSnapshot.initial().announcements, isNotEmpty);
  });

  test('fromJson drops baked-in demo listing titles outside tests', () {
    PlayDemoData.debugEnabled = true;
    final json = AppSnapshot.initial().toJson();
    expect(
      (json['announcements'] as List).map((item) => item['title']),
      contains('Poszukiwany hydraulik - ul. Główna'),
    );

    PlayDemoData.debugEnabled = false;
    final restored = AppSnapshot.fromJson(json);
    expect(restored.announcements, isEmpty);
    for (final title in PlayDemoData.announcementTitles) {
      expect(
        restored.announcements.any((item) => item.title == title),
        isFalse,
      );
    }
  });

  test('author and peer block keys stay stable', () {
    expect(_foreignListing().authorBlockKey, 'uid:uid-ania');
    expect(
      Announcement(
        title: 'Alert',
        category: 'Sąsiedzi',
        subDistrict: 'Okolica',
        time: 'Teraz',
        icon: Icons.campaign,
        publishedAt: DateTime(2026, 10, 13),
        authorName: 'Pani Krysia',
      ).authorBlockKey,
      'name:pani krysia',
    );
    expect(_peerMessage().peerBlockKey, 'name:ania');
  });

  test('account deletion helpers no-op inside widget tests', () async {
    expect(await AnnouncementsFirestore.deleteByAuthor('uid-1'), 0);
    await UserSessionFirestore.deleteUser(uid: 'uid-1');
    await FirebaseSession.deleteAccountAndRestart();
    expect(FirebaseSession.uid, isEmpty);
  });

  test('copyWith keeps blocked authors', () {
    final snapshot = AppSnapshot.initial().copyWith(
      blockedAuthorKeys: const ['uid:ania'],
    );
    expect(snapshot.blockedAuthorKeys, ['uid:ania']);
    expect(snapshot.copyWith().blockedAuthorKeys, ['uid:ania']);
  });

  test('Play package, rules and free-PRO copy stay aligned', () {
    expect(AppInfo.applicationId, 'pl.patryk.lokalnie');
    expect(
      AppInfo.privacyPolicyUrl,
      'https://mortal-app.github.io/lokalnie-app/privacy-policy.html',
    );
    expect(AppInfo.adminEmail, 'sfgame1818@gmail.com');
    expect(AppInfo.version, '1.0.9');
    expect(AppInfo.buildNumber, '10');
    expect(File('pubspec.yaml').readAsStringSync(), contains('version: 1.0.9+10'));
    expect(File('pubspec.yaml').readAsStringSync(), isNot(contains('geolocator:')));
    expect(
      File('pubspec.yaml').readAsStringSync(),
      isNot(contains('firebase_storage:')),
    );
    final manifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();
    expect(manifest, contains('android:label="Lokalnie"'));
    expect(manifest, contains('com.android.vending.BILLING'));
    expect(manifest, isNot(contains('ACCESS_FINE_LOCATION')));
    expect(manifest, isNot(contains('ACCESS_COARSE_LOCATION')));
    expect(manifest, contains('xmlns:tools='));
    expect(manifest, contains('android.permission.READ_MEDIA_IMAGES'));
    expect(manifest, contains('android.permission.READ_MEDIA_VISUAL_USER_SELECTED'));
    expect(manifest, contains('android.permission.READ_EXTERNAL_STORAGE'));
    expect(manifest, contains('tools:node="remove"'));
    expect(
      File('lib/services/app_image_picker.dart').readAsStringSync(),
      contains('useAndroidPhotoPicker'),
    );
    expect(File('firebase.json').readAsStringSync(), isNot(contains('"storage"')));
    final gitignore = File('.gitignore').readAsStringSync();
    expect(gitignore, contains('key.properties'));
    expect(gitignore, contains('*.jks'));
    expect(gitignore, contains('*.keystore'));
    final rules = File('firestore.rules').readAsStringSync();
    expect(rules, contains('allow delete: if isOwner(resource.data.authorUid)'));
    expect(rules, contains('allow update: if isOwner(resource.data.authorUid)'));
    expect(rules, contains('match /users/{userId}'));
    expect(rules, contains('noRemoteLaunchFlag'));
    expect(rules, contains("allow write: if false"));
    expect(rules, contains('lokalnie_pro_monthly'));
    expect(AppRemoteSettings.missingOrOffline.freeProForEveryone, isTrue);
    expect(
      AppRemoteSettings.launchBanner,
      contains('odblokowane bezpłatnie dla wszystkich na start'),
    );
  });

  testWidgets('production catalog shows a readable empty state', (tester) async {
    PlayDemoData.debugEnabled = false;
    _enlarge(tester);
    await tester.pumpWidget(
      MaterialApp(
        home: TradespersonCatalogScreen(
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

    expect(
      find.textContaining('odblokowane bezpłatnie dla wszystkich na start'),
      findsOneWidget,
    );
    expect(
      find.text(
        'Nie ma jeszcze wizytówek fachowców. Gdy ktoś opublikuje ofertę, pojawi się tutaj.',
      ),
      findsOneWidget,
    );
    expect(find.text('+48 600 111 222'), findsNothing);
    expect(find.text('+48 512 100 200'), findsNothing);
    expect(find.byKey(const ValueKey('tradesperson-catalog-list')), findsNothing);

    await tester.tap(find.text('Szukam Fachowca'));
    await tester.pumpAndSettle();
    expect(find.text('Brak zapytań. Dodaj pierwsze zlecenie.'), findsOneWidget);
  });

  testWidgets('home board hides demo listings and shows empty copy', (
    tester,
  ) async {
    PlayDemoData.debugEnabled = false;
    _enlarge(tester);
    await tester.pumpWidget(
      LokalnieWidzewApp(
        store: MemoryAppStore(),
        networkGate: FakeNetworkGate(current: false),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Poszukiwany hydraulik - ul. Główna'), findsNothing);
    expect(find.text('Znaleziono klucze w parku osiedlowym'), findsNothing);
    expect(find.text('Awaria oświetlenia przy ul. Szkolnej'), findsNothing);
    expect(find.byType(EmptyAnnouncements), findsWidgets);
    expect(find.text('+48 600 111 222'), findsNothing);
  });

  testWidgets('listing card and details expose block next to report', (
    tester,
  ) async {
    _enlarge(tester);
    var blocked = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AnnouncementCard(
            announcement: _foreignListing(),
            onTap: () {},
            onFavoriteToggle: () {},
            onLike: () {},
            onReport: (_) {},
            onBlockAuthor: () => blocked += 1,
          ),
        ),
      ),
    );
    await tester.tap(find.byTooltip('Więcej opcji'));
    await tester.pumpAndSettle();
    expect(find.text('Zgłoś nadużycie'), findsOneWidget);
    expect(find.text('Zablokuj użytkownika'), findsOneWidget);
    await tester.tap(find.text('Zablokuj użytkownika'));
    await tester.pumpAndSettle();
    expect(blocked, 1);

    await tester.pumpWidget(
      MaterialApp(
        home: AnnouncementDetailScreen(
          announcement: _foreignListing(),
          onToggleFavorite: (_) {},
          onAddComment: (_) {},
          onStatusChanged: (_) {},
          onReport: (_) {},
          onBlockAuthor: () => blocked += 1,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('announcement-detail-safety')), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('block-author-button')),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Zgłoś treść'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('block-author-button')));
    await tester.pumpAndSettle();
    expect(blocked, 2);
  });

  testWidgets('messages hub and chat expose block peer', (tester) async {
    _enlarge(tester);
    var blocked = 0;
    final conversation = NeighborConversation(
      id: 'c-ania',
      peerName: 'Ania',
      listingTitle: 'Sprzedam rower',
      avatarIndex: 0,
      messages: [_peerMessage()],
    );

    await tester.pumpWidget(
      _localized(
        ConversationsListScreen(
          conversations: [conversation],
          onOpenConversation: (_) {},
          onBlockPeer: (_) => blocked += 1,
        ),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('block-conversation-c-ania')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Zablokuj użytkownika'));
    await tester.pumpAndSettle();
    expect(blocked, 1);

    await tester.pumpWidget(
      _localized(
        ChatScreen(
          messages: [_peerMessage()],
          peerName: 'Ania',
          listingTitle: 'Sprzedam rower',
          onSend: (_) {},
          onClearHistory: () {},
          onBlockPeer: () => blocked += 1,
        ),
      ),
    );
    expect(find.byKey(const ValueKey('block-chat-peer')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('block-chat-peer')));
    await tester.pumpAndSettle();
    expect(blocked, 2);
  });

  testWidgets('blocking an author hides their listing from the home board', (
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

    final title = find.text('Poszukiwany hydraulik - ul. Główna');
    expect(title, findsOneWidget);
    await tester.scrollUntilVisible(
      title,
      280,
      scrollable: find.byType(Scrollable).first,
    );
    final card = find.ancestor(
      of: title,
      matching: find.byType(AnnouncementCard),
    );
    final more = find.descendant(
      of: card,
      matching: find.byTooltip('Więcej opcji'),
    );
    await tester.scrollUntilVisible(
      more,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(
      tester.element(more),
      alignment: 0.4,
    );
    await tester.pumpAndSettle();
    await tester.tap(more);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Zablokuj użytkownika').last);
    await tester.pumpAndSettle();

    expect(find.text('Poszukiwany hydraulik - ul. Główna'), findsNothing);
    expect(
      find.text('Użytkownik zablokowany. Jego wpisy i wiadomości są ukryte.'),
      findsOneWidget,
    );
  });

  testWidgets('settings delete account clears the local session', (tester) async {
    PlayDemoData.debugEnabled = false;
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
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('settings-delete-account')),
      240,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('settings-list')),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('settings-delete-account')));
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const ValueKey('settings-delete-account-confirm')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Konto i dane zostały usunięte.'), findsOneWidget);
    expect(find.text('Poszukiwany hydraulik - ul. Główna'), findsNothing);
    expect(FirebaseSession.uid, isEmpty);
  });
}
