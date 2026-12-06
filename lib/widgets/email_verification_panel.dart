import 'dart:async';

import 'package:flutter/material.dart';

import '../services/email_verification.dart';
import '../theme/widzew_ui.dart';

class EmailVerificationPanel extends StatefulWidget {
  final VoidCallback? onVerified;

  const EmailVerificationPanel({super.key, this.onVerified});

  @override
  State<EmailVerificationPanel> createState() => _EmailVerificationPanelState();
}

class _EmailVerificationPanelState extends State<EmailVerificationPanel> {
  var _busy = false;
  String? _status;

  Future<void> _send() async {
    if (_busy) return;
    setState(() => _busy = true);
    final result = await EmailVerification.sendIfNeeded(force: true);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _status = result.message;
    });
  }

  Future<void> _refresh() async {
    if (_busy) return;
    setState(() => _busy = true);
    final verified = await EmailVerification.reload();
    if (!mounted) return;
    setState(() {
      _busy = false;
      _status = verified
          ? 'Adres e-mail potwierdzony. Możesz dodać ogłoszenie.'
          : 'Jeszcze nie potwierdzono. Kliknij link w mailu i spróbuj ponownie.';
    });
    if (verified) widget.onVerified?.call();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      key: const ValueKey('email-verification-panel'),
      color: scheme.secondaryContainer,
      borderRadius: WidzewUi.borderRadius,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              EmailVerification.blockedMessage,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Kliknij link wysłany na e-mail, a potem Odśwież po kliknięciu w maila.',
            ),
            if (_status != null) ...[
              const SizedBox(height: 8),
              Text(_status!),
            ],
            const SizedBox(height: 8),
            FilledButton.tonalIcon(
              key: const ValueKey('email-verification-resend'),
              onPressed: _busy ? null : () => unawaited(_send()),
              icon: const Icon(Icons.mark_email_unread_outlined),
              label: const Text('Wyślij link ponownie'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              key: const ValueKey('email-verification-refresh'),
              onPressed: _busy ? null : () => unawaited(_refresh()),
              icon: const Icon(Icons.refresh),
              label: const Text('Odśwież po kliknięciu w maila'),
            ),
          ],
        ),
      ),
    );
  }
}

Future<bool> showEmailVerificationDialog(BuildContext context) async {
  unawaited(EmailVerification.sendIfNeeded());
  final verified = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Potwierdź adres e-mail'),
        content: SingleChildScrollView(
          child: EmailVerificationPanel(
            onVerified: () => Navigator.of(dialogContext).pop(true),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Zamknij'),
          ),
        ],
      );
    },
  );
  return verified == true || EmailVerification.canPublishAnnouncement;
}
