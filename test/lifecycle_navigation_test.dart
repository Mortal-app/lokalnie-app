import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/main.dart';
import 'package:lokalnie_widzew/services/app_store.dart';
import 'package:lokalnie_widzew/services/network_gate.dart';

void _enlarge(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('tab switch, details pop and lifecycle do not leak inherited dependents', (
    tester,
  ) async {
    _enlarge(tester);
    final errors = <Object>[];
    final previous = FlutterError.onError;
    FlutterError.onError = (details) {
      errors.add(details.exception);
      previous?.call(details);
    };
    addTearDown(() => FlutterError.onError = previous);

    await tester.pumpWidget(
      LokalnieWidzewApp(
        store: MemoryAppStore(),
        networkGate: FakeNetworkGate(current: false),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pump();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();

    await tester.tap(find.text('Główna'));
    await tester.pumpAndSettle();

    final listing = find.text('Poszukiwany hydraulik - ul. Główna');
    final nested = find.descendant(
      of: find.byKey(const ValueKey('home-list')),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      listing,
      280,
      scrollable: nested.evaluate().isNotEmpty
          ? nested.first
          : find.byType(Scrollable).first,
    );
    await tester.tap(listing);
    await tester.pumpAndSettle();
    expect(find.text('Szczegóły ogłoszenia'), findsOneWidget);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pump();
    final popped = await tester.binding.handlePopRoute();
    expect(popped, isTrue);
    await tester.pumpAndSettle();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();

    expect(find.text('Szczegóły ogłoszenia'), findsNothing);
    expect(errors.whereType<AssertionError>(), isEmpty);
    expect(tester.takeException(), isNull);
  });
}
