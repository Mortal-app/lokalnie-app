import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/models/announcement.dart';
import 'package:lokalnie_widzew/screens/my_announcements_screen.dart';
import 'package:lokalnie_widzew/theme/widzew_ui.dart';
import 'package:lokalnie_widzew/widgets/announcement_photo.dart';

const _tinyPngBase64 =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==';

Announcement _listing({
  AnnouncementStatus status = AnnouncementStatus.current,
  String? imageBase64,
  String? price = '20 zł',
}) {
  return Announcement(
    title: 'Oddam deskę do prasowania',
    category: Announcement.otherCategory,
    subDistrict: 'Twoja okolica',
    time: 'Teraz',
    icon: Icons.campaign,
    publishedAt: DateTime(2026, 10, 13, 12),
    description: 'Odbiór po 17:00.',
    isMine: true,
    authorName: 'Sąsiad',
    authorUid: 'uid-1',
    price: price,
    imageBase64: imageBase64,
    status: status,
  );
}

Widget _localized(Widget home) {
  return AppLocalizations(
    locale: AppLocale.pl,
    child: MaterialApp(home: home),
  );
}

void _enlarge(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _pumpMine(
  WidgetTester tester, {
  required List<Announcement> items,
}) async {
  _enlarge(tester);
  await tester.pumpWidget(
    _localized(
      MyAnnouncementsScreen(
        announcements: items,
        onOpen: (_) {},
        onEdit: (item) async => item,
        onComplete: (_) {},
        onReopen: (_) {},
        onDelete: (_) {},
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'Moje ogłoszenia shows a bordered card, status chip and action buttons',
    (tester) async {
      await _pumpMine(tester, items: [_listing()]);

      expect(find.text('Moje ogłoszenia'), findsOneWidget);
      expect(find.text('Oddam deskę do prasowania'), findsOneWidget);

      final card = tester.widget<Card>(find.byType(Card));
      expect(card.elevation, 0);
      final shape = card.shape as RoundedRectangleBorder;
      expect(shape.borderRadius, WidzewUi.borderRadius);
      expect(shape.side.width, greaterThan(0));

      expect(find.byKey(const ValueKey('my-announcement-status')), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('my-announcement-status')),
          matching: find.text('Aktualne'),
        ),
        findsOneWidget,
      );
      expect(find.textContaining('Kategoria:'), findsOneWidget);
      expect(find.textContaining('Inne'), findsOneWidget);
      expect(find.textContaining('Typ / cena:'), findsOneWidget);
      expect(find.textContaining('20 zł'), findsOneWidget);
      expect(find.textContaining('Autor:'), findsOneWidget);
      expect(find.textContaining('Sąsiad'), findsOneWidget);

      expect(find.byType(OutlinedButton), findsNWidgets(2));
      expect(find.byType(FilledButton), findsOneWidget);
      expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
      expect(find.byIcon(Icons.task_alt_outlined), findsOneWidget);
      expect(find.byIcon(Icons.delete_outline), findsOneWidget);
      expect(find.text('Edytuj'), findsOneWidget);
      expect(find.text('Zakończ'), findsOneWidget);
      expect(find.text('Usuń'), findsOneWidget);
      expect(find.byType(AnnouncementPhotoFrame), findsNothing);
    },
  );

  testWidgets(
    'Moje ogłoszenia shows a 4:3 Spark thumbnail when imageBase64 is set',
    (tester) async {
      await _pumpMine(
        tester,
        items: [_listing(imageBase64: _tinyPngBase64)],
      );

      expect(find.byKey(const ValueKey('my-announcement-photo')), findsOneWidget);
      expect(find.byType(AnnouncementPhotoFrame), findsOneWidget);
      final photo = tester.widget<AnnouncementPhoto>(
        find.byType(AnnouncementPhoto),
      );
      expect(photo.fit, BoxFit.contain);
      expect(photo.announcement.imageBase64, isNotEmpty);

      final size = tester.getSize(
        find.byKey(const ValueKey('my-announcement-photo')),
      );
      expect(size.width, closeTo(96, 0.5));
      expect(size.height / size.width, closeTo(3 / 4, 0.08));
    },
  );

  testWidgets('completing a listing swaps the status chip and actions', (
    tester,
  ) async {
    await _pumpMine(tester, items: [_listing()]);

    await tester.tap(find.byKey(const ValueKey('complete-own-announcement')));
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byKey(const ValueKey('my-announcement-status')),
        matching: find.text('Zakończone'),
      ),
      findsOneWidget,
    );
    expect(find.text('Zakończ'), findsNothing);
    expect(find.text('Przywróć'), findsOneWidget);
    expect(find.byIcon(Icons.replay_outlined), findsOneWidget);
  });
}
