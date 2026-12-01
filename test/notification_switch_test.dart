import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/main.dart';
import 'package:lokalnie_widzew/screens/settings_screen.dart';
import 'package:lokalnie_widzew/models/widzew_skin.dart';
import 'package:lokalnie_widzew/services/app_store.dart';
import 'package:lokalnie_widzew/services/app_system_settings.dart';
import 'package:lokalnie_widzew/services/local_push_service.dart';

Finder _scrollableIn(String listKey) {
  return find.descendant(
    of: find.byKey(ValueKey(listKey)),
    matching: find.byWidgetPredicate(
      (widget) =>
          widget is Scrollable && widget.axisDirection == AxisDirection.down,
    ),
  ).first;
}

void _enlarge(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _pumpApp(WidgetTester tester) async {
  _enlarge(tester);
  await tester.pumpWidget(LokalnieWidzewApp(store: MemoryAppStore()));
  await tester.pumpAndSettle();
}

Future<void> _openProfileSwitch(WidgetTester tester) async {
  await tester.tap(find.text('Profil').last);
  await tester.pumpAndSettle();
  final toggle = find.byKey(const ValueKey('notifications-switch'));
  await tester.scrollUntilVisible(
    toggle,
    250,
    scrollable: _scrollableIn('profile-list'),
  );
  await Scrollable.ensureVisible(
    tester.element(toggle),
    alignment: 0.4,
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    AppSystemSettings.debugReset();
    LocalPushService.debugReset();
  });

  tearDown(() {
    AppSystemSettings.debugReset();
    LocalPushService.debugReset();
  });

  test('disabled LocalPushService does not emit system notifications', () async {
    LocalPushService.debugReset(enabled: false);
    await LocalPushService.show(title: 'Alert', body: 'Test');
    expect(LocalPushService.debugShowAttempts, 1);
    expect(LocalPushService.debugShown, 0);
    expect(LocalPushService.enabled, isFalse);

    await LocalPushService.setEnabled(true);
    await LocalPushService.show(title: 'Alert', body: 'Test');
    expect(LocalPushService.debugShown, 1);
    expect(LocalPushService.enabled, isTrue);
  });

  test('enableForUser requests permission and stays off when denied', () async {
    var requested = 0;
    AppSystemSettings.debugPermissionStatus = () async {
      return NotificationPermissionStatus.denied;
    };
    AppSystemSettings.debugRequestPermission = () async {
      requested += 1;
      return false;
    };

    final result = await LocalPushService.enableForUser();
    expect(result, NotificationEnableResult.denied);
    expect(requested, 1);
    expect(LocalPushService.enabled, isFalse);
  });

  test('enableForUser opens the permanently-denied path without re-asking',
      () async {
    var requested = 0;
    AppSystemSettings.debugPermissionStatus = () async {
      return NotificationPermissionStatus.permanentlyDenied;
    };
    AppSystemSettings.debugRequestPermission = () async {
      requested += 1;
      return false;
    };

    final result = await LocalPushService.enableForUser();
    expect(result, NotificationEnableResult.permanentlyDenied);
    expect(requested, 0);
    expect(LocalPushService.enabled, isFalse);
  });

  testWidgets('profile notifications switch mutes in-app and system alerts', (
    tester,
  ) async {
    await _pumpApp(tester);
    expect(LocalPushService.enabled, isTrue);

    await _openProfileSwitch(tester);
    expect(find.text('Powiadomienia'), findsOneWidget);
    expect(find.text('Alerty i wiadomości z osiedla'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('notifications-switch')));
    await tester.pumpAndSettle();

    expect(LocalPushService.enabled, isFalse);
    expect(find.text('Wyłączone — bez powiadomień push'), findsOneWidget);
    expect(find.text('Alerty i wiadomości z osiedla'), findsNothing);

    LocalPushService.debugShowAttempts = 0;
    LocalPushService.debugShown = 0;
    await LocalPushService.show(title: 'Nowa wiadomość', body: 'Cześć');
    expect(LocalPushService.debugShowAttempts, 1);
    expect(LocalPushService.debugShown, 0);

    await tester.tap(find.text('Główna').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Centrum powiadomień'));
    await tester.pumpAndSettle();
    expect(find.text('Brak nowych powiadomień.'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await _openProfileSwitch(tester);
    await tester.tap(find.byKey(const ValueKey('notifications-switch')));
    await tester.pumpAndSettle();

    expect(LocalPushService.enabled, isTrue);
    expect(find.text('Alerty i wiadomości z osiedla'), findsOneWidget);
  });

  testWidgets('enabling asks for permission and stays off when denied', (
    tester,
  ) async {
    var requested = 0;
    AppSystemSettings.debugPermissionStatus = () async {
      return NotificationPermissionStatus.denied;
    };
    AppSystemSettings.debugRequestPermission = () async {
      requested += 1;
      return false;
    };

    await _pumpApp(tester);
    await _openProfileSwitch(tester);
    expect(LocalPushService.enabled, isFalse);
    expect(find.text('Wyłączone — bez powiadomień push'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('notifications-switch')));
    await tester.pumpAndSettle();

    expect(requested, 1);
    expect(LocalPushService.enabled, isFalse);
    expect(
      find.text('Bez zgody systemu Lokalnie nie pokaże alertów i wiadomości.'),
      findsOneWidget,
    );
    expect(find.text('Wyłączone — bez powiadomień push'), findsOneWidget);
  });

  testWidgets(
    'permanently denied enable opens Android app notification settings',
    (tester) async {
      var openedSettings = 0;
      AppSystemSettings.debugPermissionStatus = () async {
        return NotificationPermissionStatus.permanentlyDenied;
      };
      AppSystemSettings.debugOpenNotificationSettings = () async {
        openedSettings += 1;
        return true;
      };

      await _pumpApp(tester);
      await _openProfileSwitch(tester);
      await tester.tap(find.byKey(const ValueKey('notifications-switch')));
      await tester.pumpAndSettle();

      expect(openedSettings, 1);
      expect(LocalPushService.enabled, isFalse);
      expect(
        find.text(
          'Włącz powiadomienia dla Lokalnie w ustawieniach Androida.',
        ),
        findsOneWidget,
      );
      expect(find.text('Wyłączone — bez powiadomień push'), findsOneWidget);
    },
  );

  testWidgets('settings notifications switch uses the same permission flow', (
    tester,
  ) async {
    _enlarge(tester);
    var enabled = true;
    var opened = 0;
    await tester.pumpWidget(
      AppLocalizations(
        locale: AppLocale.pl,
        child: MaterialApp(
          home: SettingsScreen(
            isDarkMode: false,
            onThemeChanged: (_) {},
            widzewSkin: WidzewSkin.classic,
            onWidzewSkinChanged: (_) {},
            onRestoreDefaults: () {},
            onVersionTileTap: () {},
            neighborhoodNotificationsEnabled: enabled,
            onNeighborhoodNotificationsChanged: (value) => enabled = value,
            onOpenSystemNotificationSettings: () => opened += 1,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final toggle = find.byKey(const ValueKey('settings-notifications-switch'));
    expect(toggle, findsOneWidget);
    expect(find.text('Alerty i wiadomości z osiedla'), findsOneWidget);
    await tester.tap(toggle);
    await tester.pump();
    expect(enabled, isFalse);

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('settings-system-notifications')),
      240,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('settings-list')),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('settings-system-notifications')));
    await tester.pump();
    expect(opened, 1);
  });
}
