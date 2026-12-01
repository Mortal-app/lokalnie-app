import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/models/announcement.dart';
import 'package:lokalnie_widzew/screens/add_announcement_screen.dart';
import 'package:lokalnie_widzew/screens/announcement_detail_screen.dart';
import 'package:lokalnie_widzew/services/app_image_picker.dart';
import 'package:lokalnie_widzew/widgets/announcement_card.dart';
import 'package:lokalnie_widzew/widgets/announcement_photo.dart';

class _FakeImagePicker extends AppImagePicker {
  const _FakeImagePicker();

  @override
  Future<String?> pickFromGallery() async => 'preview.jpg';
}

Announcement _photoItem() {
  return Announcement(
    title: 'Oddam lampę',
    category: 'Oddam/Kupię',
    subDistrict: 'Twoja okolica',
    time: 'Teraz',
    icon: Icons.campaign,
    publishedAt: DateTime(2026, 10, 13),
    description: 'Sprawna, odbiór na klatce.',
    imageUrl: 'https://example.com/lampa.jpg',
  );
}

void _enlarge(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  test('listing photo frame keeps a 4:3 proportion', () {
    expect(AnnouncementPhotoFrame.aspectRatio, closeTo(4 / 3, 0.001));
    expect(
      AnnouncementPhoto(announcement: _photoItem()).fit,
      BoxFit.contain,
    );
  });

  testWidgets('home card photo is a 4:3 contain frame, not a flattened strip', (
    tester,
  ) async {
    _enlarge(tester);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: AnnouncementCard(
              announcement: _photoItem(),
              onTap: () {},
              onFavoriteToggle: () {},
              onLike: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(AnnouncementPhotoFrame), findsOneWidget);
    final photo = tester.widget<AnnouncementPhoto>(
      find.byType(AnnouncementPhoto),
    );
    expect(photo.fit, BoxFit.contain);

    final size = tester.getSize(find.byType(AnnouncementPhotoFrame));
    expect(size.height, greaterThan(180));
    expect(size.height / size.width, closeTo(3 / 4, 0.08));
  });

  testWidgets('details photo uses the same 4:3 contain frame', (tester) async {
    _enlarge(tester);
    await tester.pumpWidget(
      MaterialApp(
        home: AnnouncementDetailScreen(
          announcement: _photoItem(),
          onToggleFavorite: (_) {},
          onAddComment: (_) {},
          onStatusChanged: (_) {},
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(AnnouncementPhotoFrame), findsOneWidget);
    final photo = tester.widget<AnnouncementPhoto>(
      find.byType(AnnouncementPhoto),
    );
    expect(photo.fit, BoxFit.contain);
    final size = tester.getSize(find.byType(AnnouncementPhotoFrame));
    expect(size.height / size.width, closeTo(3 / 4, 0.08));
  });

  testWidgets('add form preview keeps 4:3 contain proportions', (tester) async {
    _enlarge(tester);
    await tester.pumpWidget(
      const MaterialApp(
        home: AddAnnouncementScreen(imagePicker: _FakeImagePicker()),
      ),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Dodaj zdjęcie'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Dodaj zdjęcie'));
    await tester.pumpAndSettle();

    expect(find.text('Podgląd zdjęcia'), findsOneWidget);
    expect(find.byType(AnnouncementPhotoFrame), findsOneWidget);
    final size = tester.getSize(find.byType(AnnouncementPhotoFrame));
    expect(size.height / size.width, closeTo(3 / 4, 0.08));
    for (final image in tester.widgetList<Image>(find.byType(Image))) {
      expect(image.fit, BoxFit.contain);
    }
  });
}
