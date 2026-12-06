import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/models/announcement.dart';
import 'package:lokalnie_widzew/widgets/announcement_card.dart';

Announcement _tile({
  required String title,
  String? imageUrl,
}) {
  return Announcement(
    title: title,
    category: 'Fachowcy',
    subDistrict: 'Twoja okolica',
    time: 'Teraz',
    icon: Icons.handyman_outlined,
    publishedAt: DateTime(2026, 10, 13, 12),
    description: 'Oddam za darmo po uzgodnieniu.',
    authorName: 'Sąsiad',
    price: '0',
    imageUrl: imageUrl,
  );
}

void main() {
  testWidgets('compact grid tiles fit a phone width without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: AnnouncementCard(
                    announcement: _tile(
                      title: 'Remonty I naprawy',
                      imageUrl: 'https://example.com/remont.jpg',
                    ),
                    compact: true,
                    onTap: () {},
                    onFavoriteToggle: () {},
                    onLike: () {},
                    onReact: (_) {},
                    onReport: (_) {},
                    onBlockAuthor: () {},
                    onWriteToAuthor: () {},
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: AnnouncementCard(
                    announcement: _tile(title: 'Test'),
                    compact: true,
                    onTap: () {},
                    onFavoriteToggle: () {},
                    onLike: () {},
                    onReact: (_) {},
                    onReport: (_) {},
                    onBlockAuthor: () {},
                    onWriteToAuthor: () {},
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.text('Remonty I naprawy'), findsOneWidget);
    expect(find.text('Test'), findsOneWidget);
    expect(find.textContaining('Oddam za darmo'), findsWidgets);
    expect(find.text('Aktualne'), findsWidgets);
    expect(find.text('Fachowcy'), findsWidgets);
  });
}
