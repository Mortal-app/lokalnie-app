import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:lokalnie_widzew/screens/add_announcement_screen.dart';
import 'package:lokalnie_widzew/services/app_image_picker.dart';
import 'package:lokalnie_widzew/services/photo_moderation.dart';

class _FakeImagePicker extends AppImagePicker {
  const _FakeImagePicker();

  @override
  Future<String?> pickFromGallery() async => 'preview.jpg';
}

Uint8List _png({
  required int r,
  required int g,
  required int b,
  int size = 48,
}) {
  final image = img.Image(width: size, height: size);
  img.fill(image, color: img.ColorRgb8(r, g, b));
  return Uint8List.fromList(img.encodePng(image));
}

Uint8List _vacationPng() {
  final image = img.Image(width: 48, height: 48);
  img.fillRect(
    image,
    x1: 0,
    y1: 0,
    x2: 47,
    y2: 18,
    color: img.ColorRgb8(70, 150, 230),
  );
  img.fillRect(
    image,
    x1: 0,
    y1: 19,
    x2: 47,
    y2: 47,
    color: img.ColorRgb8(40, 160, 55),
  );
  img.fillRect(
    image,
    x1: 16,
    y1: 22,
    x2: 28,
    y2: 34,
    color: img.ColorRgb8(210, 160, 125),
  );
  return Uint8List.fromList(img.encodePng(image));
}

void main() {
  tearDown(PhotoModeration.resetDebug);

  test('uniform skin-tone close-up suggests review, scenes stay clean', () {
    final closeUp = PhotoModeration.inspectBytes(
      _png(r: 210, g: 155, b: 125),
    );
    expect(closeUp.reviewSuggested, isTrue);
    expect(closeUp.skinShare, greaterThan(0.7));

    final park = PhotoModeration.inspectBytes(_png(r: 40, g: 170, b: 50));
    expect(park.reviewSuggested, isFalse);

    final vacation = PhotoModeration.inspectBytes(_vacationPng());
    expect(vacation.reviewSuggested, isFalse);

    expect(
      PhotoModeration.inspectBytes(Uint8List(0)).reviewSuggested,
      isFalse,
    );
  });

  testWidgets('adding a photo does not require a checkbox or confirm dialog', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AddAnnouncementScreen(imagePicker: _FakeImagePicker()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Checkbox), findsNothing);
    expect(find.byType(CheckboxListTile), findsNothing);

    await tester.scrollUntilVisible(
      find.text('Dodaj zdjęcie'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Dodaj zdjęcie'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(Checkbox), findsNothing);
    expect(find.byType(CheckboxListTile), findsNothing);
    expect(find.text('Podgląd zdjęcia'), findsOneWidget);
    expect(find.text('Zmień zdjęcie'), findsOneWidget);
  });

  testWidgets('skin-tone hint offers mark-for-review without blocking add', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    PhotoModeration.debugOverride = const PhotoModerationResult.review(
      skinShare: 0.92,
    );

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

    expect(find.byType(Checkbox), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byKey(const ValueKey('photo-moderation-hint')), findsOneWidget);
    expect(find.text('Oznacz do moderacji'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('photo-mark-review-button')));
    await tester.pump();
    expect(find.textContaining('Oznaczone do sprawdzenia'), findsOneWidget);
    expect(find.text('Opublikuj ogłoszenie'), findsOneWidget);
  });
}
