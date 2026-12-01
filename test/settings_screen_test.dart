import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/app_info.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/main.dart';
import 'package:lokalnie_widzew/models/widzew_skin.dart';
import 'package:lokalnie_widzew/screens/settings_screen.dart';
import 'package:lokalnie_widzew/services/app_store.dart';
import 'package:lokalnie_widzew/services/network_gate.dart';

Finder _settingsScrollable() {
  return find.descendant(
    of: find.byKey(const ValueKey('settings-list')),
    matching: find.byType(Scrollable),
  );
}

Widget _localizedSettings({
  bool notificationsEnabled = true,
  ValueChanged<bool>? onNotifications,
  VoidCallback? onRestoreDefaults,
  VoidCallback? onRestorePurchases,
  VoidCallback? onPrivacy,
  VoidCallback? onContact,
  VoidCallback? onSystemNotifications,
  ValueChanged<String>? onDeleteAccount,
  String accountEmail = '',
  bool accountUsesPassword = false,
  bool isProActive = false,
  String proStatus = 'Nieaktywny',
  String? proExpiry,
}) {
  return AppLocalizations(
    locale: AppLocale.pl,
    child: MaterialApp(
      home: SettingsScreen(
        isDarkMode: false,
        onThemeChanged: (_) {},
        widzewSkin: WidzewSkin.classic,
        onWidzewSkinChanged: (_) {},
        onRestoreDefaults: onRestoreDefaults ?? () {},
        onVersionTileTap: () {},
        neighborhoodNotificationsEnabled: notificationsEnabled,
        onNeighborhoodNotificationsChanged: onNotifications,
        proStatusLabel: proStatus,
        isProActive: isProActive,
        proExpiryLabel: proExpiry,
        onRestorePurchases: onRestorePurchases,
        onOpenPrivacyPolicy: onPrivacy,
        onOpenContact: onContact,
        onOpenSystemNotificationSettings: onSystemNotifications,
        onDeleteAccount: onDeleteAccount,
        accountEmail: accountEmail,
        accountUsesPassword: accountUsesPassword,
      ),
    ),
  );
}

void _largeSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  test('privacy policy URL stays on the public GitHub Pages page', () {
    expect(
      AppInfo.privacyPolicyUrl,
      'https://mortal-app.github.io/lokalnie-app/privacy-policy.html',
    );
  });

  testWidgets('settings groups play-ready sections without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_localizedSettings());
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('dark-mode-switch')), findsOneWidget);
    expect(find.text('Ciemny motyw'), findsOneWidget);
    expect(find.text('Paleta kolorów'), findsOneWidget);
    expect(find.text('Wygląd'), findsOneWidget);
    expect(find.text('Powiadomienia'), findsWidgets);

    for (var i = 0; i < 16; i++) {
      if (find.byKey(const ValueKey('settings-contact')).evaluate().isNotEmpty) {
        break;
      }
      await tester.drag(_settingsScrollable(), const Offset(0, -280));
      await tester.pump();
    }
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('settings-contact')), findsOneWidget);
    expect(find.text('Kontakt / Pomoc'), findsOneWidget);
    expect(find.text('Polityka prywatności'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('notification switch and system settings stay actionable', (
    tester,
  ) async {
    _largeSurface(tester);
    var enabled = true;
    var openedSystem = false;
    await tester.pumpWidget(
      _localizedSettings(
        notificationsEnabled: enabled,
        onNotifications: (value) => enabled = value,
        onSystemNotifications: () => openedSystem = true,
      ),
    );
    await tester.pumpAndSettle();

    final toggle = find.byKey(const ValueKey('settings-notifications-switch'));
    expect(toggle, findsOneWidget);
    await tester.tap(toggle);
    await tester.pump();
    expect(enabled, isFalse);

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('settings-system-notifications')),
      240,
      scrollable: _settingsScrollable(),
    );
    await tester.tap(find.byKey(const ValueKey('settings-system-notifications')));
    await tester.pump();
    expect(openedSystem, isTrue);
  });

  testWidgets('PRO restore purchases and status are visible', (tester) async {
    _largeSurface(tester);
    var restored = 0;
    await tester.pumpWidget(
      _localizedSettings(
        isProActive: true,
        proStatus: 'Aktywny',
        proExpiry: '22.12.2026',
        onRestorePurchases: () => restored += 1,
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('restore-pro-purchases')),
      240,
      scrollable: _settingsScrollable(),
    );
    expect(find.text('Status: Aktywny'), findsOneWidget);
    expect(find.textContaining('22.12.2026'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('restore-pro-purchases')));
    await tester.pump();
    expect(restored, 1);
    expect(find.text('Przywróć zakupy'), findsOneWidget);
  });

  testWidgets('privacy and contact actions fire without leaving settings', (
    tester,
  ) async {
    _largeSurface(tester);
    var privacy = 0;
    var contact = 0;
    await tester.pumpWidget(
      _localizedSettings(
        onPrivacy: () => privacy += 1,
        onContact: () => contact += 1,
      ),
    );

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('settings-privacy-web')),
      240,
      scrollable: _settingsScrollable(),
    );
    await tester.tap(find.byKey(const ValueKey('settings-privacy-web')));
    await tester.pump();
    expect(privacy, 1);

    await tester.tap(find.byKey(const ValueKey('settings-contact')));
    await tester.pump();
    expect(contact, 1);
    expect(find.text('Ustawienia'), findsOneWidget);
  });

  testWidgets('clearing local data requires confirmation', (tester) async {
    _largeSurface(tester);
    var restored = 0;
    await tester.pumpWidget(
      _localizedSettings(onRestoreDefaults: () => restored += 1),
    );

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('settings-clear-local-data')),
      240,
      scrollable: _settingsScrollable(),
    );
    await tester.tap(find.byKey(const ValueKey('settings-clear-local-data')));
    await tester.pumpAndSettle();
    expect(find.text('Wyczyścić dane lokalne?'), findsOneWidget);

    await tester.tap(find.text('Anuluj'));
    await tester.pumpAndSettle();
    expect(restored, 0);
    expect(find.text('Wyczyścić dane lokalne?'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('settings-clear-local-data')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('settings-clear-confirm')));
    await tester.pumpAndSettle();
    expect(restored, 1);
  });

  testWidgets('delete account requires confirmation then fires callback', (
    tester,
  ) async {
    _largeSurface(tester);
    var deleted = 0;
    await tester.pumpWidget(
      _localizedSettings(onDeleteAccount: (_) => deleted += 1),
    );

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('settings-delete-account')),
      240,
      scrollable: _settingsScrollable(),
    );
    expect(find.text('Usuń moje konto i dane'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('settings-delete-account')));
    await tester.pumpAndSettle();
    expect(find.text('Usunąć konto i dane?'), findsOneWidget);

    await tester.tap(find.text('Anuluj'));
    await tester.pumpAndSettle();
    expect(deleted, 0);

    await tester.tap(find.byKey(const ValueKey('settings-delete-account')));
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const ValueKey('settings-delete-account-confirm')),
    );
    await tester.pumpAndSettle();
    expect(deleted, 1);
  });

  testWidgets('Google account deletes without a password field', (tester) async {
    _largeSurface(tester);
    var passwordArg = 'unset';
    await tester.pumpWidget(
      _localizedSettings(
        onDeleteAccount: (value) => passwordArg = value,
        accountEmail: 'google-test@example.com',
        accountUsesPassword: false,
      ),
    );

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('settings-delete-account')),
      240,
      scrollable: _settingsScrollable(),
    );
    await tester.tap(find.byKey(const ValueKey('settings-delete-account')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('settings-delete-password')), findsNothing);
    await tester.tap(
      find.byKey(const ValueKey('settings-delete-account-confirm')),
    );
    await tester.pumpAndSettle();
    expect(passwordArg, '');
  });

  testWidgets('email account still asks for password before delete', (
    tester,
  ) async {
    _largeSurface(tester);
    await tester.pumpWidget(
      _localizedSettings(
        onDeleteAccount: (_) {},
        accountEmail: 'ania@example.com',
        accountUsesPassword: true,
      ),
    );

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('settings-delete-account')),
      240,
      scrollable: _settingsScrollable(),
    );
    await tester.tap(find.byKey(const ValueKey('settings-delete-account')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('settings-delete-password')), findsOneWidget);
  });

  testWidgets('full app settings expose the new play-ready actions', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      LokalnieWidzewApp(
        store: MemoryAppStore(),
        networkGate: FakeNetworkGate(current: false),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('profile-settings')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('dark-mode-switch')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('settings-notifications-switch')),
      findsOneWidget,
    );

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('restore-pro-purchases')),
      240,
      scrollable: _settingsScrollable(),
    );
    await tester.tap(find.byKey(const ValueKey('restore-pro-purchases')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.text('Przywracanie zakupów wymaga Google Play na urządzeniu z kontem sklepu.'),
      findsOneWidget,
    );

    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('settings-clear-local-data')),
      240,
      scrollable: _settingsScrollable(),
    );
    expect(find.text('Wyczyść dane na tym urządzeniu'), findsOneWidget);
  });
}
