import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/app_info.dart';
import 'package:lokalnie_widzew/theme/widzew_theme.dart';
import 'package:lokalnie_widzew/widgets/lokalnie_pin_mark.dart';
import 'package:lokalnie_widzew/widgets/splash_view.dart';

void main() {
  testWidgets('splash view paints a centered vector pin on the theme color', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: WidzewTheme.light(), home: const SplashView()),
    );

    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    expect(
      scaffold.backgroundColor,
      WidzewTheme.light().colorScheme.primary,
    );
    expect(find.byType(LokalniePinMark), findsOneWidget);
    expect(find.byType(CustomPaint), findsWidgets);
    expect(find.text(AppInfo.name), findsOneWidget);
    expect(find.byType(Image), findsNothing);

    final pin = tester.widget<LokalniePinMark>(find.byType(LokalniePinMark));
    expect(pin.size, 144);
    final pinBox = tester.getRect(find.byType(LokalniePinMark));
    final screen = tester.getRect(find.byType(Scaffold));
    expect(pinBox.center.dx, closeTo(screen.center.dx, 1));
    expect(pinBox.left, greaterThan(screen.left));
    expect(pinBox.right, lessThan(screen.right));
    expect(pinBox.top, greaterThan(screen.top));
    expect(pinBox.bottom, lessThan(screen.bottom));
  });

  test('pin geometry stays inside its square so edges are not clipped', () {
    const size = Size.square(144);
    final bounds = LokalniePinGeometry.pinPath(size)
        .getBounds()
        .expandToInclude(LokalniePinGeometry.housePath(size).getBounds())
        .expandToInclude(LokalniePinGeometry.doorPath(size).getBounds());
    expect(bounds.left, greaterThanOrEqualTo(0));
    expect(bounds.top, greaterThanOrEqualTo(0));
    expect(bounds.right, lessThanOrEqualTo(size.width));
    expect(bounds.bottom, lessThanOrEqualTo(size.height));
    expect(bounds.width, greaterThan(size.width * 0.35));
    expect(bounds.height, greaterThan(size.height * 0.45));
  });

  test('android launch splash uses vector drawables instead of PNG buckets', () {
    final launch = File(
      'android/app/src/main/res/drawable/launch_background.xml',
    ).readAsStringSync();
    final v21 = File(
      'android/app/src/main/res/drawable-v21/launch_background.xml',
    ).readAsStringSync();
    final pin = File(
      'android/app/src/main/res/drawable/splash_pin.xml',
    ).readAsStringSync();
    final android12 = File(
      'android/app/src/main/res/drawable/android12splash.xml',
    ).readAsStringSync();
    final v31 = File(
      'android/app/src/main/res/values-v31/styles.xml',
    ).readAsStringSync();

    expect(launch, contains('@color/splash_background'));
    expect(launch, contains('@drawable/splash_pin'));
    expect(launch, isNot(contains('<bitmap')));
    expect(v21, contains('@drawable/splash_pin'));
    expect(pin, contains('<vector'));
    expect(pin, contains('#FFFFFF'));
    expect(pin, contains('#1A365D'));
    expect(android12, contains('@drawable/splash_pin'));
    expect(android12, contains('48dp'));
    expect(android12, isNot(contains('%')));
    expect(v31, contains('@drawable/android12splash'));
    expect(v31, contains('splash_background'));

    expect(
      File('android/app/src/main/res/drawable-xxxhdpi/splash.png').existsSync(),
      isFalse,
    );
    expect(
      File(
        'android/app/src/main/res/drawable-xxxhdpi/android12splash.png',
      ).existsSync(),
      isFalse,
    );
  });
}
