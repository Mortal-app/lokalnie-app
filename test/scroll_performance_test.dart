import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/models/announcement.dart';
import 'package:lokalnie_widzew/models/app_snapshot.dart';
import 'package:lokalnie_widzew/models/home_module_visibility.dart';
import 'package:lokalnie_widzew/models/neighbor_conversation.dart';
import 'package:lokalnie_widzew/models/neighbor_message.dart';
import 'package:lokalnie_widzew/models/tradesperson_marketplace.dart';
import 'package:lokalnie_widzew/screens/conversations_list_screen.dart';
import 'package:lokalnie_widzew/screens/home_screen.dart';
import 'package:lokalnie_widzew/screens/saved_announcements_screen.dart';
import 'package:lokalnie_widzew/screens/tradesperson_catalog_screen.dart';
import 'package:lokalnie_widzew/services/local_image_compressor.dart';
import 'package:lokalnie_widzew/services/nominatim_places.dart';
import 'package:lokalnie_widzew/theme/widzew_ui.dart';
import 'package:lokalnie_widzew/utils/base64_image_cache.dart';
import 'package:lokalnie_widzew/widgets/announcement_card.dart';
import 'package:lokalnie_widzew/widgets/announcement_photo.dart';
import 'package:image/image.dart' as img;

const _tinyPngBase64 =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==';

void _enlarge(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Announcement _item(int index, {bool photo = false}) {
  return Announcement(
    title: 'Ogłoszenie $index',
    category: Announcement.otherCategory,
    subDistrict: 'Twoja okolica',
    time: 'Teraz',
    icon: Icons.campaign,
    publishedAt: DateTime(2026, 10, 13, 12, index),
    description: 'Opis $index',
    imageBase64: photo ? _tinyPngBase64 : null,
    isFavorite: true,
  );
}

Widget _localized(Widget home) {
  return AppLocalizations(
    locale: AppLocale.pl,
    child: MaterialApp(home: home),
  );
}

void main() {
  setUp(Base64ImageCache.clear);
  tearDown(Base64ImageCache.clear);

  test('base64 cache reuses the same bytes and evicts old entries', () {
    final first = Base64ImageCache.decode(_tinyPngBase64);
    final second = Base64ImageCache.decode(_tinyPngBase64);
    expect(first, isNotNull);
    expect(identical(first, second), isTrue);
    expect(
      identical(
        Base64ImageCache.imageOf(_tinyPngBase64),
        Base64ImageCache.imageOf(_tinyPngBase64),
      ),
      isTrue,
    );

    final viaPhoto = AnnouncementPhoto.decodeBytes(
      _item(0, photo: true),
    );
    expect(identical(first, viaPhoto), isTrue);

    for (var i = 0; i < Base64ImageCache.maxEntries + 4; i++) {
      final raw = base64Encode(Uint8List.fromList([i, 2, 3, 4, 5]));
      expect(Base64ImageCache.decode(raw), isNotNull);
    }
    expect(Base64ImageCache.length, Base64ImageCache.maxEntries);
    expect(Base64ImageCache.decode(_tinyPngBase64), isNot(same(first)));
  });

  test('base64 cache remembers compressed listing bytes and respects byte budget',
      () {
    final source = img.Image(width: 80, height: 60);
    img.fill(source, color: img.ColorRgb8(12, 80, 200));
    final jpeg = Uint8List.fromList(img.encodeJpg(source, quality: 70));
    final encoded = LocalImageCompressor.encodeListingBase64FromBytes(jpeg);
    expect(encoded, isNotNull);
    final cached = Base64ImageCache.decode(encoded!);
    expect(cached, isNotNull);
    expect(identical(cached, Base64ImageCache.decode(encoded)), isTrue);

    for (var i = 0; i < 6; i++) {
      final chunk = Uint8List(Base64ImageCache.maxBytes ~/ 3);
      chunk[0] = i;
      Base64ImageCache.remember('chunk-$i', chunk);
    }
    expect(Base64ImageCache.length, lessThanOrEqualTo(Base64ImageCache.maxEntries));
    expect(Base64ImageCache.byteLength, lessThanOrEqualTo(Base64ImageCache.maxBytes));
    expect(Base64ImageCache.length, greaterThan(0));
  });

  test('search debounce is 350 ms for live typing', () {
    expect(WidzewUi.searchDebounce, const Duration(milliseconds: 350));
  });

  test('Nominatim suggestions stay off the widget-test path', () async {
    expect(await NominatimPlaces.lookup('Piotrkowska Łódź'), isEmpty);
  });

  testWidgets('saved list lazily builds keyed cards with photos', (
    tester,
  ) async {
    _enlarge(tester);
    final items = [for (var i = 0; i < 10; i++) _item(i, photo: i.isEven)];
    await tester.pumpWidget(
      _localized(
        SavedAnnouncementsScreen(
          announcements: items,
          onOpenAnnouncement: (_) {},
          onToggleFavorite: (_) {},
          onLikeAnnouncement: (_) {},
          onReportAnnouncement: (_, _) {},
        ),
      ),
    );
    await tester.pump();

    final list = tester.widget<ListView>(
      find.byKey(const ValueKey('saved-list')),
    );
    final delegate = list.childrenDelegate as SliverChildBuilderDelegate;
    expect(delegate.addAutomaticKeepAlives, isFalse);
    expect(delegate.addRepaintBoundaries, isTrue);
    expect(find.byType(AnnouncementCard), findsWidgets);
    expect(find.byType(AnnouncementPhoto), findsWidgets);

    await tester.fling(
      find.byKey(const ValueKey('saved-list')),
      const Offset(0, -500),
      1200,
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('home feed uses a builder sliver for announcements', (
    tester,
  ) async {
    _enlarge(tester);
    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          announcements: [
            ...AppSnapshot.initial().announcements,
            for (var i = 0; i < 6; i++) _item(i, photo: true),
          ],
          onOpenAnnouncement: (_) {},
          onToggleFavorite: (_) {},
          onLikeAnnouncement: (_) {},
          onAddAnnouncement: () {},
        ),
      ),
    );
    await tester.pump();

    final scroll = tester.widget<CustomScrollView>(
      find.byKey(const ValueKey('home-list')),
    );
    expect(
      scroll.slivers.whereType<SliverList>().any(
        (sliver) => sliver.delegate is SliverChildBuilderDelegate,
      ),
      isTrue,
    );
    await tester.fling(
      find.byKey(const ValueKey('home-list')),
      const Offset(0, -600),
      1200,
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('catalog listings use a builder sliver with stable keys', (
    tester,
  ) async {
    _enlarge(tester);
    await tester.pumpWidget(
      MaterialApp(
        home: TradespersonCatalogScreen(
          account: const TradespersonAccount(),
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
      find.byKey(const ValueKey('tradesperson-catalog-list')),
      findsOneWidget,
    );
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is SliverList &&
            widget.delegate is SliverChildBuilderDelegate,
      ),
      findsWidgets,
    );
    expect(
      find.byKey(const ValueKey('listing-pro-hydraulik-olechow')),
      findsOneWidget,
    );
    await tester.fling(find.byType(CustomScrollView).first, const Offset(0, -400), 800);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('conversation list lazily builds keyed tiles', (tester) async {
    _enlarge(tester);
    final conversations = [
      for (var i = 0; i < 8; i++)
        NeighborConversation(
          id: 'c-$i',
          peerName: 'Sąsiad $i',
          listingTitle: 'Ogłoszenie $i',
          avatarIndex: 0,
          messages: [
            NeighborMessage(
              id: 'm-$i',
              text: 'Cześć $i',
              isMine: false,
              status: NeighborMessageStatus.sent,
              sentAt: DateTime(2026, 10, 13, 12, i),
              conversationId: 'c-$i',
              peerName: 'Sąsiad $i',
              listingTitle: 'Ogłoszenie $i',
            ),
          ],
        ),
    ];
    await tester.pumpWidget(
      _localized(
        ConversationsListScreen(
          conversations: conversations,
          onOpenConversation: (_) {},
        ),
      ),
    );
    await tester.pump();

    final list = tester.widget<ListView>(
      find.byKey(const ValueKey('conversations-list')),
    );
    expect(list.childrenDelegate, isA<SliverChildBuilderDelegate>());
    expect(find.byKey(const ValueKey('conversation-c-0')), findsOneWidget);
    await tester.fling(
      find.byKey(const ValueKey('conversations-list')),
      const Offset(0, -300),
      800,
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('listing thumbs cap decode cache and keep gapless playback', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _localized(
        Builder(
          builder: (context) {
            expect(WidzewUi.listingThumbCachePixels(context), 800);
            expect(
              WidzewUi.listingThumbCachePixels(context, compact: true),
              640,
            );
            return Center(
              child: SizedBox(
                width: 320,
                height: 240,
                child: AnnouncementPhoto(
                  announcement: _item(1, photo: true),
                  compact: true,
                ),
              ),
            );
          },
        ),
      ),
    );
    await tester.pump();

    final image = tester.widget<Image>(find.byType(Image));
    expect(image.gaplessPlayback, isTrue);
    expect(image.image, isA<ResizeImage>());
  });

  testWidgets('home search filters without an intermediate choice sheet', (
    tester,
  ) async {
    _enlarge(tester);
    await tester.pumpWidget(
      _localized(
        HomeScreen(
          announcements: [
            _item(1).copyWith(title: 'Oddam lampę', description: 'Klatka'),
            _item(2).copyWith(title: 'Sprzedam rower', description: 'Sprawny'),
          ],
          onOpenAnnouncement: (_) {},
          onToggleFavorite: (_) {},
          onLikeAnnouncement: (_) {},
          onAddAnnouncement: () {},
          homeModuleVisibility: const HomeModuleVisibility(
            fachowcy: false,
            zwierzaki: false,
            oddamKupie: false,
            dzikieZwierzeta: false,
            jedzenie: false,
            sasiedzi: false,
            wydarzenia: false,
            wiecej: false,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('announcement-search')),
      'Oddam',
    );
    await tester.pump();
    await tester.scrollUntilVisible(
      find.text('Oddam lampę'),
      300,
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
    expect(find.text('Oddam lampę'), findsOneWidget);
    expect(find.text('Sprzedam rower'), findsNothing);
    expect(find.text('Zgłoś sprawę'), findsNothing);
  });
}
