import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/development_notice_store.dart';
import '../theme/widzew_colors.dart';
import '../utils/flutter_runtime.dart';

class DevelopmentNoticeDialog extends StatelessWidget {
  const DevelopmentNoticeDialog({super.key});

  static const titleText = 'Ogłoszenia i usługi blisko Ciebie';
  static const bodyText =
      'Sprawdzaj, co dzieje się w Twojej okolicy, przeglądaj lokalne ogłoszenia i usługi albo dodaj własny wpis za darmo. Tablica dopiero startuje w Twoim rejonie — dodaj pierwsze ogłoszenie i daj się zauważyć.';
  static const continueText = 'Przeglądaj okolicę';

  /// Gdy true, zamknięcie okna zapisuje się w SharedPreferences i kolejne
  /// starty je pomijają. Na czas wdrożenia zostawiamy false — okno raz
  /// na sesję, ponownie po restarcie aplikacji.
  static const persistDismissal = false;

  static var _presenting = false;
  static var _shownThisSession = false;

  static Future<void> maybeShow(BuildContext context) async {
    if (isFlutterWidgetTest || _presenting || _shownThisSession) return;
    if (!context.mounted) return;
    _presenting = true;
    _shownThisSession = true;
    if (persistDismissal) {
      final seen = await DevelopmentNoticeStore.hasSeen();
      if (seen || !context.mounted) {
        _presenting = false;
        return;
      }
    } else {
      unawaited(DevelopmentNoticeStore.reset());
    }
    if (!context.mounted) {
      _presenting = false;
      return;
    }
    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      useRootNavigator: true,
      builder: (dialogContext) => const DevelopmentNoticeDialog(),
    );
    _presenting = false;
  }

  Future<void> _continue(BuildContext context) async {
    if (persistDismissal) {
      await DevelopmentNoticeStore.markSeen();
    }
    if (!context.mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop && persistDismissal) {
          unawaited(DevelopmentNoticeStore.markSeen());
        }
      },
      child: Dialog(
        key: const ValueKey('development-notice'),
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 400,
            maxHeight: MediaQuery.sizeOf(context).height * 0.72,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: WidzewColors.red.withValues(alpha: 0.12),
                  child: const Text('🏠', style: TextStyle(fontSize: 28)),
                ),
                const SizedBox(height: 16),
                Text(
                  context.tr('devNoticeTitle'),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  context.tr('devNoticeBody'),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    height: 1.4,
                    color: scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  key: const ValueKey('development-notice-continue'),
                  onPressed: () => unawaited(_continue(context)),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                    backgroundColor: WidzewColors.red,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    context.tr('devNoticeContinue'),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
