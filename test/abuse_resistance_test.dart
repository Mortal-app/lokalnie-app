import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/models/announcement.dart';
import 'package:lokalnie_widzew/models/neighbor_message.dart';
import 'package:lokalnie_widzew/screens/add_announcement_screen.dart';
import 'package:lokalnie_widzew/screens/messages_screen.dart';
import 'package:lokalnie_widzew/services/announcements_firestore.dart';
import 'package:lokalnie_widzew/services/board_safety.dart';
import 'package:lokalnie_widzew/services/cloud_error_messages.dart';
import 'package:lokalnie_widzew/services/firebase_session.dart';
import 'package:lokalnie_widzew/services/firestore_write_limits.dart';

Widget _localized(Widget home) {
  return AppLocalizations(
    locale: AppLocale.pl,
    child: MaterialApp(home: home),
  );
}

void _enlarge(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  test('firestore.rules keep owner writes, sizes and remote PRO flag locked', () {
    final rules = File('firestore.rules').readAsStringSync();
    expect(rules, contains('allow update: if isOwner(resource.data.authorUid)'));
    expect(rules, contains('allow delete: if isOwner(resource.data.authorUid)'));
    expect(rules, contains('imageBase64.size() <= 220000'));
    expect(rules, contains('data.title.size() <= 200'));
    expect(rules, contains('data.description.size() <= 4000'));
    expect(rules, contains('data.price is string && data.price.size() <= 80'));
    expect(rules, contains('noRemoteLaunchFlag'));
    expect(rules, contains('freeProForEveryone'));
    expect(rules, contains('allow write: if false'));
    expect(rules, contains('match /config/app_settings'));
    expect(rules, isNot(contains('allow write: if true')));
    expect(rules, isNot(contains('allow create: if true')));
    expect(
      File('lib/services/app_settings_firestore.dart').readAsStringSync(),
      isNot(contains('.set(')),
    );
    final watch = File(
      'lib/services/announcements_firestore.dart',
    ).readAsStringSync();
    expect(watch, contains('static const pageSize = 30'));
    expect(watch, contains('.limit(pageSize)'));
    expect(watch, contains("orderBy('publishedAt', descending: true)"));
    expect(watch, contains('asBroadcastStream()'));
    expect(AnnouncementsFirestore.pageSize, 30);
    final cache = File(
      'lib/services/firestore_local_cache.dart',
    ).readAsStringSync();
    expect(cache, contains('persistenceEnabled: true'));
    expect(
      File('lib/main.dart').readAsStringSync(),
      contains('FirestoreLocalCache.apply()'),
    );
  });

  test('Dart sources do not embed keystore files or store passwords', () {
    final dartFiles = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));
    for (final file in dartFiles) {
      final text = file.readAsStringSync();
      expect(text, isNot(contains('storePassword')), reason: file.path);
      expect(text, isNot(contains('keyPassword')), reason: file.path);
      expect(text, isNot(contains('.jks')), reason: file.path);
      expect(text, isNot(contains('key.properties')), reason: file.path);
    }
    final gitignore = File('.gitignore').readAsStringSync();
    expect(gitignore, contains('key.properties'));
    expect(gitignore, contains('*.jks'));
  });

  test('OnceSubmitGuard ignores a second start until finished', () {
    final guard = OnceSubmitGuard();
    expect(guard.tryStart(), isTrue);
    expect(guard.tryStart(), isFalse);
    expect(guard.isBusy, isTrue);
    guard.finish();
    expect(guard.tryStart(), isTrue);
  });

  test('write mapper clips text, drops huge photos and admin flags', () {
    expect(FirestoreWriteLimits.clip('  abcd  ', 3), 'abc');
    expect(FirestoreWriteLimits.clipOrNull('   ', 10), isNull);

    final mapped = AnnouncementsFirestore.toMap(
      Announcement(
        title: 'T' * 300,
        category: 'Sąsiedzi',
        subDistrict: 'S' * 200,
        time: 'Teraz',
        icon: Icons.campaign,
        publishedAt: DateTime(2026, 10, 13),
        description: 'D' * 5000,
        price: 'P' * 120,
        imageBase64: 'a' * (FirestoreWriteLimits.imageBase64 + 8),
        authorName: 'N' * 120,
      ),
    );
    expect((mapped['title'] as String).length, FirestoreWriteLimits.title);
    expect(
      (mapped['description'] as String).length,
      FirestoreWriteLimits.description,
    );
    expect(
      (mapped['subDistrict'] as String).length,
      FirestoreWriteLimits.subDistrict,
    );
    expect((mapped['price'] as String).length, FirestoreWriteLimits.price);
    expect(
      (mapped['authorName'] as String).length,
      FirestoreWriteLimits.authorName,
    );
    expect(mapped['imageBase64'], isNull);
    expect(mapped.containsKey('freeProForEveryone'), isFalse);
    expect(mapped.containsKey('isAdmin'), isFalse);
  });

  test('CloudErrorMessages maps permission-denied and offline errors', () {
    expect(
      CloudErrorMessages.from('[cloud_firestore/permission-denied] Missing'),
      CloudErrorMessages.permissionDenied,
    );
    expect(
      CloudErrorMessages.from('SocketException: Failed host lookup'),
      CloudErrorMessages.offline,
    );
    expect(CloudErrorMessages.from('boom'), CloudErrorMessages.dataFailed);
  });

  test('cloud writes stay on the owner document; likes of others stay local', () {
    FirebaseSession.applyLocalSession(uid: 'me', anonymous: true);
    addTearDown(FirebaseSession.clearLocal);

    Announcement listing({required String authorUid}) {
      return Announcement(
        title: 'Lampa',
        category: 'Sąsiedzi',
        subDistrict: 'Twoja okolica',
        time: 'Teraz',
        icon: Icons.campaign,
        publishedAt: DateTime(2026, 10, 13),
        authorUid: authorUid,
        isLiked: true,
        isFavorite: true,
      );
    }

    expect(
      AnnouncementsFirestore.isWritableByCurrentUser(listing(authorUid: 'me')),
      isTrue,
    );
    expect(
      AnnouncementsFirestore.isWritableByCurrentUser(listing(authorUid: 'ania')),
      isFalse,
    );
    expect(
      AnnouncementsFirestore.toMap(listing(authorUid: 'ania')).containsKey('isLiked'),
      isFalse,
    );
    expect(
      AnnouncementsFirestore.toMap(listing(authorUid: 'ania')).containsKey('isFavorite'),
      isFalse,
    );
  });

  test('content filter still blocks spam and banned words', () {
    expect(ContentFilter.inspect('Sprzedam kurwa rower').blocked, isTrue);
    expect(
      ContentFilter.inspect('Kliknij tutaj po darmowe pieniądze').blocked,
      isTrue,
    );
    expect(ContentFilter.inspect('Oddam lampę na klatce').blocked, isFalse);
  });

  testWidgets('empty title is rejected and a double publish pops once', (
    tester,
  ) async {
    _enlarge(tester);
    final posted = <Announcement>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              final result = await Navigator.of(context).push<Announcement>(
                MaterialPageRoute(
                  builder: (_) => const AddAnnouncementScreen(),
                ),
              );
              if (result != null) posted.add(result);
            },
            child: const Text('open-form'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open-form'));
    await tester.pumpAndSettle();

    final submit = find.byKey(const ValueKey('add-announcement-submit'));
    await tester.tap(submit);
    await tester.pumpAndSettle();
    expect(find.text('Wpisz tytuł ogłoszenia'), findsOneWidget);
    expect(posted, isEmpty);

    await tester.enterText(find.byType(TextFormField).first, 'Lampa stołowa');
    final button = tester.widget<FilledButton>(submit);
    expect(button.onPressed, isNotNull);
    button.onPressed!();
    button.onPressed!();
    await tester.pumpAndSettle();
    expect(posted, hasLength(1));
    expect(posted.single.title, 'Lampa stołowa');
  });

  testWidgets('chat ignores empty and duplicate send and blocks banned words', (
    tester,
  ) async {
    _enlarge(tester);
    final sent = <String>[];
    await tester.pumpWidget(
      _localized(
        ChatScreen(
          messages: const <NeighborMessage>[],
          onSend: sent.add,
          onClearHistory: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    final send = tester.widget<IconButton>(
      find.byKey(const ValueKey('chat-send-button')),
    );
    send.onPressed!();
    send.onPressed!();
    await tester.pump();
    expect(sent, isEmpty);

    await tester.enterText(
      find.byKey(const ValueKey('chat-composer')),
      'Sprzedam kurwa rower',
    );
    tester
        .widget<IconButton>(find.byKey(const ValueKey('chat-send-button')))
        .onPressed!();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('chat-banned-word-message')), findsOneWidget);
    expect(sent, isEmpty);

    await tester.enterText(
      find.byKey(const ValueKey('chat-composer')),
      'Cześć, lampa jeszcze dostępna?',
    );
    final ready = tester.widget<IconButton>(
      find.byKey(const ValueKey('chat-send-button')),
    );
    ready.onPressed!();
    ready.onPressed!();
    await tester.pump();
    expect(sent, ['Cześć, lampa jeszcze dostępna?']);
  });
}
