import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/screens/add_announcement_screen.dart';
import 'package:lokalnie_widzew/services/banned_words_filter.dart';
import 'package:lokalnie_widzew/services/board_safety.dart';

void main() {
  test('names the banned Polish word after case and diacritic normalization', () {
    final hit = BannedWordsFilter.findHit('Sprzedam kUrWą rower');
    expect(hit, isNotNull);
    expect(hit!.word, 'kurwa');
    expect(hit.message, contains('„kurwa”'));
    expect(ContentFilter.inspect('Sprzedam kUrWą rower').blocked, isTrue);
    expect(
      ContentFilter.inspect('Sprzedam kUrWą rower').message,
      contains('kurwa'),
    );
  });

  test('catches obfuscation with repeats and separators', () {
    expect(BannedWordsFilter.findHit('kuuurrwa')?.word, 'kurwa');
    expect(BannedWordsFilter.findHit('k.u.r.w.a')?.word, 'kurwa');
    expect(BannedWordsFilter.findHit('k u r w a')?.word, 'kurwa');
    expect(BannedWordsFilter.findHit('Jesteś suką')?.word, 'suka');
  });

  test('does not block ordinary neighborhood copy', () {
    const clean = [
      'Oddam pralkę na Janowie',
      'Sprzedam kurczak z rożna',
      'Oddam sukienkę, rozmiar 38',
      'Szukam hydraulika na klatce',
      'Pierścionek znaleziony przy ławce',
      'Ćwiczenia na boisku osiedlowym',
      'Poszukam sąsiada do wnoszenia mebli',
    ];
    for (final text in clean) {
      expect(BannedWordsFilter.findHit(text), isNull, reason: text);
      expect(ContentFilter.inspect(text).blocked, isFalse, reason: text);
    }
  });

  testWidgets('add form blocks publish and shows the offending word', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AddAnnouncementScreen()));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).first,
      'Sprzedam kurwa rower',
    );
    await tester.tap(find.text('Opublikuj ogłoszenie'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('banned-word-message')), findsOneWidget);
    expect(find.textContaining('„kurwa”'), findsOneWidget);
    expect(find.text('Opublikuj ogłoszenie'), findsOneWidget);
  });
}
