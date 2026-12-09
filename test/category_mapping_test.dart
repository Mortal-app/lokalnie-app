import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/models/announcement.dart';
import 'package:lokalnie_widzew/models/home_feed_category.dart';
import 'package:lokalnie_widzew/screens/add_announcement_screen.dart';

Announcement _item({
  required String title,
  required String category,
}) {
  return Announcement(
    title: title,
    category: category,
    subDistrict: 'Twoja okolica',
    time: 'Teraz',
    icon: Icons.campaign,
    publishedAt: DateTime(2026, 10, 13),
    description: title,
  );
}

void main() {
  test('form categories include Inne and a single Zwierzaki entry', () {
    expect(Announcement.formCategories, contains(Announcement.otherCategory));
    expect(Announcement.otherCategory, 'Inne');
    expect(Announcement.formCategories.first, 'Złota Rączka');
    expect(
      Announcement.formCategories,
      [
        'Złota Rączka',
        'Remont',
        'Jednorazowe zlecenia',
        'Fachowcy',
        Announcement.petsCareCategory,
        'Zgubione / znalezione',
        'Oddam/Kupię',
        Announcement.alertCategory,
        'Jedzenie',
        Announcement.localListingsCategory,
        'Wydarzenia',
        Announcement.otherCategory,
      ],
    );
    expect(Announcement.formCategories, isNot(contains('Sąsiedzi')));
    expect(Announcement.formCategories, isNot(contains(Announcement.helpCategory)));
    expect(Announcement.formCategories, isNot(contains(Announcement.petCategory)));
    expect(Announcement.formCategories.toSet(), hasLength(Announcement.formCategories.length));
    expect(
      Announcement.formCategories,
      isNot(contains(Announcement.lendingCategory)),
    );
    expect(
      Announcement.formCategories,
      isNot(contains('Wypożyczalnia / Dzielenie się')),
    );
  });

  test('canonicalizeCategory maps unknown and alert aliases', () {
    expect(Announcement.canonicalizeCategory('Inne'), Announcement.otherCategory);
    expect(Announcement.canonicalizeCategory(''), Announcement.otherCategory);
    expect(Announcement.canonicalizeCategory('Coś nowego'), Announcement.otherCategory);
    expect(
      Announcement.canonicalizeCategory('Uwaga/Ostrzeżenie'),
      Announcement.alertCategory,
    );
    expect(
      Announcement.canonicalizeCategory('Sąsiedzi'),
      Announcement.localListingsCategory,
    );
    expect(
      Announcement.canonicalizeCategory(Announcement.petCategory),
      Announcement.petsCareCategory,
    );
    expect(
      Announcement.canonicalizeCategory(Announcement.helpCategory),
      Announcement.otherCategory,
    );
    expect(
      Announcement.canonicalizeCategory(Announcement.lendingCategory),
      Announcement.otherCategory,
    );
    expect(
      Announcement.canonicalizeCategory('Wypożyczalnia'),
      Announcement.otherCategory,
    );
  });

  test('legacy lending listings from Firestore stay readable as Inne', () {
    final item = Announcement.fromJson({
      'title': 'Wypożyczę wiertarkę',
      'category': Announcement.lendingCategory,
      'subDistrict': 'Twoja okolica',
      'time': 'Teraz',
      'publishedAt': DateTime(2026, 10, 13).toIso8601String(),
    });
    expect(item.category, Announcement.lendingCategory);
    expect(item.isLending, isTrue);
    expect(item.displayCategory, Announcement.otherCategory);
    expect(HomeFeedCategory.wiecej.matchesAnnouncement(item), isTrue);
    expect(HomeFeedCategory.resolve(Announcement.lendingCategory)?.id, 'wiecej');
  });

  test('home tile Inne is the catch-all category', () {
    expect(HomeFeedCategory.wiecej.tileId, 'Inne');
    expect(HomeFeedCategory.wiecej.title, 'Inne');
    expect(HomeFeedCategory.resolve('Inne')?.id, 'wiecej');
    expect(HomeFeedCategory.resolve('Więcej')?.id, 'wiecej');

    final other = _item(title: 'Oddam doniczkę', category: 'Inne');
    expect(HomeFeedCategory.wiecej.matchesAnnouncement(other), isTrue);
    expect(HomeFeedCategory.fachowcy.matchesAnnouncement(other), isFalse);

    final plumber = _item(title: 'Hydraulik', category: 'Fachowcy');
    expect(HomeFeedCategory.fachowcy.matchesAnnouncement(plumber), isTrue);
    expect(HomeFeedCategory.wiecej.matchesAnnouncement(plumber), isFalse);
  });

  testWidgets('add form category picker omits Wypożyczalnia / Dzielenie się', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      AppLocalizations(
        locale: AppLocale.pl,
        child: const MaterialApp(home: AddAnnouncementScreen()),
      ),
    );
    await tester.pumpAndSettle();
    final dropdown = find.byType(DropdownButtonFormField<String>);
    await tester.ensureVisible(dropdown);
    await tester.tap(dropdown);
    await tester.pumpAndSettle();

    expect(find.text('Wypożyczalnia / Dzielenie się'), findsNothing);
    expect(find.text('Warunki wypożyczenia'), findsNothing);
    final values = tester
        .widgetList<DropdownMenuItem<String>>(
          find.byType(DropdownMenuItem<String>),
        )
        .map((item) => item.value)
        .toSet();
    expect(values, Announcement.formCategories.toSet());
    expect(values, isNot(contains(Announcement.lendingCategory)));
    expect(find.text('Inne'), findsWidgets);
    expect(
      find.text('Wskaż lokalizację na mapie (opcjonalnie)'),
      findsOneWidget,
    );
  });

  test('announcement json stores optional lat/lng without dropping seconds', () {
    final item = _item(title: 'Pinezka', category: 'Sąsiedzi').copyWith(
      latitude: 51.7592,
      longitude: 19.4560,
    );
    expect(item.hasMapPoint, isTrue);
    final json = item.toJson();
    expect(json['lat'], 51.7592);
    expect(json['lng'], 19.4560);
    final restored = Announcement.fromJson({
      ...json,
      'lat': 51.76,
      'lng': 19.46,
      'latitude': 1,
      'longitude': 2,
    });
    expect(restored.latitude, 51.76);
    expect(restored.longitude, 19.46);
    expect(
      item.copyWith(clearMapLocation: true).hasMapPoint,
      isFalse,
    );
  });
}
