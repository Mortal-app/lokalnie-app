import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/main.dart';
import 'package:lokalnie_widzew/models/app_remote_settings.dart';
import 'package:lokalnie_widzew/models/pro_subscription.dart';
import 'package:lokalnie_widzew/models/tradesperson_marketplace.dart';
import 'package:lokalnie_widzew/screens/tradesperson_subscription_screen.dart';
import 'package:lokalnie_widzew/services/app_settings_firestore.dart';
import 'package:lokalnie_widzew/services/app_store.dart';
import 'package:lokalnie_widzew/services/pro_subscription_service.dart';
import 'package:lokalnie_widzew/widgets/subscription_status_panel.dart';

void _enlarge(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void _setFreePro(bool enabled) {
  AppSettingsFirestore.debugFreeProForEveryone = enabled;
  ProSubscriptionService.instance.freeProForEveryone = enabled;
}

const _completeCard = TradespersonCard(
  displayName: 'Jan Kowalski',
  trade: 'Hydraulika',
  description: 'Awarie w okolicy',
  rateLabel: 'od 120 zł',
  phone: '500100200',
);

void main() {
  setUp(() {
    _setFreePro(true);
  });

  tearDown(() {
    AppSettingsFirestore.debugFreeProForEveryone = null;
    ProSubscriptionService.instance.freeProForEveryone = true;
  });

  test('missing or offline app_settings keep free PRO on', () {
    expect(AppRemoteSettings.fromJson(null).freeProForEveryone, isTrue);
    expect(AppRemoteSettings.fromJson({}).freeProForEveryone, isTrue);
    expect(
      AppRemoteSettings.fromJson({'freeProForEveryone': true}).freeProForEveryone,
      isTrue,
    );
    expect(
      AppRemoteSettings.fromJson({'proFreeForAll': true}).proFreeForAll,
      isTrue,
    );
    expect(
      AppRemoteSettings.fromJson({'proFreeForAll': false}).proFreeForAll,
      isFalse,
    );
    expect(
      AppRemoteSettings.fromJson({
        'freeProForEveryone': false,
      }).freeProForEveryone,
      isFalse,
    );
  });

  test('service combines purchase with freeProForEveryone', () {
    expect(
      ProSubscriptionService.hasProAccess(
        freeProForEveryone: true,
        paidActive: false,
      ),
      isTrue,
    );
    expect(
      ProSubscriptionService.hasProAccess(
        freeProForEveryone: false,
        paidActive: false,
      ),
      isFalse,
    );
    expect(
      ProSubscriptionService.hasProAccess(
        freeProForEveryone: false,
        paidActive: true,
      ),
      isTrue,
    );
    expect(
      ProSubscriptionService.instance.isEffectivelyPro(paidActive: false),
      isTrue,
    );
    ProSubscriptionService.instance.freeProForEveryone = false;
    expect(
      ProSubscriptionService.instance.isEffectivelyPro(paidActive: false),
      isFalse,
    );
  });

  test('account without purchase is PRO when launch flag is on', () {
    const locked = TradespersonAccount(
      isTradesperson: true,
      freeProForEveryone: false,
      card: _completeCard,
    );
    expect(locked.isProActive, isFalse);
    expect(locked.canPublishListing, isFalse);
    expect(locked.paidProActive, isFalse);

    const open = TradespersonAccount(
      isTradesperson: true,
      freeProForEveryone: true,
      card: _completeCard,
    );
    expect(open.isProActive, isTrue);
    expect(open.paidProActive, isFalse);
    expect(open.canPublishListing, isTrue);
    expect(open.showsDirectPhone, isFalse);
    expect(open.subscriptionStatusLabel, 'Darmowy dostęp PRO');
    expect(open.expiryDateLabel, 'bezpłatnie na start');

    const listed = TradespersonAccount(
      isTradesperson: true,
      freeProForEveryone: true,
      listingPublished: true,
      card: TradespersonCard(
        displayName: 'Jan Kowalski',
        trade: 'Hydraulika',
        description: 'Awarie w okolicy',
        rateLabel: 'od 120 zł',
        phone: '500100200',
        phonePublic: true,
      ),
    );
    expect(listed.showsDirectPhone, isTrue);
    expect(
      listed.copyWith(card: listed.card.copyWith(phonePublic: false)).showsDirectPhone,
      isFalse,
    );
  });

  test('paid subscription still wins after the launch flag is turned off', () {
    final paid = TradespersonAccount(
      isTradesperson: true,
      isPro: true,
      freeProForEveryone: false,
      card: _completeCard,
      subscriptionExpiryDate: DateTime.now().add(const Duration(days: 12)),
    );
    expect(paid.isProActive, isTrue);
    expect(paid.paidProActive, isTrue);
    expect(paid.canPublishListing, isTrue);
  });

  test('loadFreeProForEveryone uses injected docs and the fail-open default', () async {
    expect(
      await AppSettingsFirestore.loadFreeProForEveryone(
        fetchDoc: () async => null,
      ),
      isTrue,
    );
    expect(
      await AppSettingsFirestore.loadFreeProForEveryone(
        fetchDoc: () async => <String, dynamic>{},
      ),
      isTrue,
    );
    expect(
      await AppSettingsFirestore.loadFreeProForEveryone(
        fetchDoc: () async => {'freeProForEveryone': false},
      ),
      isFalse,
    );
    expect(
      await AppSettingsFirestore.loadFreeProForEveryone(
        fetchDoc: () async => {'freeProForEveryone': true},
      ),
      isTrue,
    );
    AppSettingsFirestore.debugFreeProForEveryone = false;
    expect(await AppSettingsFirestore.loadFreeProForEveryone(), isFalse);
  });

  testWidgets('PRO screen announces free launch access for everyone', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: TradespersonSubscriptionScreen(
          account: TradespersonAccount(
            isTradesperson: true,
            freeProForEveryone: true,
            card: _completeCard,
          ),
          onRenew: _noop,
          offer: ProOffer.fallback,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Status: darmowy dostęp'), findsOneWidget);
    expect(find.byKey(const ValueKey('free-pro-launch-banner')), findsOneWidget);
    expect(find.text(AppRemoteSettings.launchBanner), findsOneWidget);
    expect(find.text(ProProduct.freePriceLabel), findsOneWidget);
    expect(find.textContaining(ProProduct.id), findsOneWidget);
    expect(find.text('Przywróć zakupy'), findsOneWidget);
    expect(find.text('Aktywuj abonament PRO'), findsNothing);
    expect(find.byKey(const ValueKey('activate-pro-subscription')), findsNothing);
    expect(find.text('Przedłuż subskrypcję'), findsNothing);
  });

  testWidgets('PRO screen keeps paid locks when the launch flag is off', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: TradespersonSubscriptionScreen(
          account: TradespersonAccount(
            isTradesperson: true,
            freeProForEveryone: false,
            card: _completeCard,
          ),
          onRenew: _noop,
          offer: ProOffer.fallback,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Status: nieaktywne'), findsOneWidget);
    expect(find.byKey(const ValueKey('free-pro-launch-banner')), findsNothing);
    expect(find.text('Aktywuj abonament PRO'), findsOneWidget);
    expect(find.text(ProProduct.fallbackPriceLabel), findsOneWidget);
    expect(find.textContaining(ProProduct.id), findsOneWidget);
    expect(
      find.textContaining('Abonament PRO nieaktywny'),
      findsOneWidget,
    );
  });

  testWidgets('full app unlocks PRO for everyone when the flag is on', (
    tester,
  ) async {
    _enlarge(tester);
    _setFreePro(true);
    await tester.pumpWidget(LokalnieWidzewApp(store: MemoryAppStore()));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('profile-settings')));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('settings-pro-status')),
      240,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('settings-list')),
        matching: find.byType(Scrollable),
      ),
    );
    expect(find.text('Status: Darmowy dostęp PRO'), findsOneWidget);
    expect(
      find.textContaining('za darmo dla wszystkich'),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const ValueKey('settings-pro-status')));
    await tester.pumpAndSettle();
    expect(find.byType(TradespersonSubscriptionScreen), findsOneWidget);
    expect(find.byType(SubscriptionStatusPanel), findsOneWidget);
    expect(find.text(AppRemoteSettings.launchBanner), findsOneWidget);
    expect(find.textContaining(ProProduct.id), findsOneWidget);
  });

  testWidgets('full app restores paid PRO limits when the flag is off', (
    tester,
  ) async {
    _enlarge(tester);
    _setFreePro(false);
    await tester.pumpWidget(LokalnieWidzewApp(store: MemoryAppStore()));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('profile-settings')));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('settings-pro-status')),
      240,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('settings-list')),
        matching: find.byType(Scrollable),
      ),
    );
    expect(find.text('Status: Nieaktywny'), findsOneWidget);
    expect(find.text('Brak aktywnej subskrypcji Lokalnie PRO'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('settings-pro-status')));
    await tester.pumpAndSettle();
    expect(find.text('Status: nieaktywne'), findsOneWidget);
    expect(find.text('Aktywuj abonament PRO'), findsOneWidget);
    expect(find.text(ProProduct.fallbackPriceLabel), findsOneWidget);
    expect(find.textContaining(ProProduct.id), findsOneWidget);
    expect(find.byKey(const ValueKey('free-pro-launch-banner')), findsNothing);
  });
}

void _noop() {}
