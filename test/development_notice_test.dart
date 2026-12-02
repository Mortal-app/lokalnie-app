import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lokalnie_widzew/l10n/app_locale.dart';
import 'package:lokalnie_widzew/l10n/app_localizations.dart';
import 'package:lokalnie_widzew/l10n/app_strings.dart';
import 'package:lokalnie_widzew/widgets/development_notice_dialog.dart';

Widget _localized({required Size size, required Widget home}) {
  return AppLocalizations(
    locale: AppLocale.pl,
    child: MediaQuery(
      data: MediaQueryData(size: size),
      child: MaterialApp(home: home),
    ),
  );
}

void main() {
  test('welcome copy invites browsing instead of calling the app unfinished', () {
    expect(DevelopmentNoticeDialog.persistDismissal, isFalse);
    expect(DevelopmentNoticeDialog.titleText, 'Ogłoszenia i usługi blisko Ciebie');
    expect(
      DevelopmentNoticeDialog.bodyText,
      'Sprawdzaj, co dzieje się w Twojej okolicy, przeglądaj lokalne ogłoszenia i usługi albo dodaj własny wpis za darmo. Tablica dopiero startuje w Twoim rejonie — dodaj pierwsze ogłoszenie i daj się zauważyć.',
    );
    expect(DevelopmentNoticeDialog.continueText, 'Przeglądaj okolicę');

    final pl = AppStrings(AppLocale.pl);
    expect(pl.t('devNoticeTitle'), DevelopmentNoticeDialog.titleText);
    expect(pl.t('devNoticeBody'), DevelopmentNoticeDialog.bodyText);
    expect(pl.t('devNoticeContinue'), DevelopmentNoticeDialog.continueText);

    for (final locale in AppLocale.values) {
      final strings = AppStrings(locale);
      for (final key in ['devNoticeTitle', 'devNoticeBody', 'devNoticeContinue']) {
        final value = strings.t(key);
        expect(value.toLowerCase(), isNot(contains('fazie rozwoju')));
        expect(value.toLowerCase(), isNot(contains('in development')));
        expect(value.toLowerCase(), isNot(contains('у розробці')));
        expect(value, isNot(contains('nie ma jeszcze zbyt wielu')));
        expect(value, isNot(contains('not many listings yet')));
        expect(value, isNot(contains('оголошень поки небагато')));
      }
    }
  });

  testWidgets('welcome dialog fits a compact phone without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _localized(
        size: const Size(360, 640),
        home: const Scaffold(body: DevelopmentNoticeDialog()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('development-notice')), findsOneWidget);
    expect(find.text('Ogłoszenia i usługi blisko Ciebie'), findsOneWidget);
    expect(find.text('Przeglądaj okolicę'), findsOneWidget);
    expect(find.textContaining('lokalne ogłoszenia i usługi'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
