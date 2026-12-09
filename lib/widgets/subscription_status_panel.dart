import 'package:flutter/material.dart';

import '../models/app_remote_settings.dart';
import '../models/tradesperson_marketplace.dart';
import '../theme/widzew_ui.dart';

class SubscriptionStatusPanel extends StatelessWidget {
  final TradespersonAccount account;
  final VoidCallback onRenew;
  final VoidCallback? onRestore;
  final VoidCallback? onOpenDetails;

  const SubscriptionStatusPanel({
    super.key,
    required this.account,
    required this.onRenew,
    this.onRestore,
    this.onOpenDetails,
  });

  @override
  Widget build(BuildContext context) {
    final paid = account.paidProActive;
    final freeLaunch = account.proFreeForAll && !paid;
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: WidzewUi.insetsWide,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Status Abonamentu',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  paid
                      ? Icons.verified_outlined
                      : freeLaunch
                      ? Icons.card_giftcard_outlined
                      : Icons.timer_off_outlined,
                  color: paid || freeLaunch ? scheme.primary : scheme.error,
                ),
                const SizedBox(width: 8),
                Chip(label: Text(account.subscriptionStatusLabel)),
              ],
            ),
            const SizedBox(height: 8),
            if (account.proFreeForAll)
              Material(
                key: const ValueKey('free-pro-launch-banner'),
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.celebration_outlined,
                        color: scheme.onPrimaryContainer,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          AppRemoteSettings.launchBanner,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: scheme.onPrimaryContainer,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else ...[
              Text(
                paid
                    ? 'Pakiet ważny do ${account.expiryDateLabel}'
                    : account.subscriptionExpiryDate == null
                    ? 'Abonament PRO nieaktywny — wykup dostęp, żeby publikować oferty i numer.'
                    : 'Pakiet wygasł — odnów, żeby publikować oferty i numer.',
              ),
              Text(
                paid
                    ? 'Pozostało ${account.remainingDays} dni'
                    : 'Pozostało 0 dni',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ],
            const SizedBox(height: 12),
            if (freeLaunch)
              Text(
                'Zakup w Google Play będzie potrzebny dopiero po zakończeniu darmowego okresu. Przywróć zakupy, jeśli masz już opłaconą subskrypcję.',
                style: Theme.of(context).textTheme.bodySmall,
              )
            else
              FilledButton.icon(
                key: const ValueKey('activate-pro-subscription'),
                onPressed: onRenew,
                icon: const Icon(Icons.payments_outlined),
                label: Text(
                  paid ? 'Przedłuż subskrypcję' : 'Aktywuj abonament PRO',
                ),
              ),
            if (onRestore != null) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                key: const ValueKey('restore-pro-purchases'),
                onPressed: onRestore,
                icon: const Icon(Icons.restore),
                label: const Text('Przywróć zakupy'),
              ),
            ],
            if (onOpenDetails != null)
              TextButton(
                onPressed: onOpenDetails,
                child: const Text('Szczegóły pakietu PRO'),
              ),
          ],
        ),
      ),
    );
  }
}
