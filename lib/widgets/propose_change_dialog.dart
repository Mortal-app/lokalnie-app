import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_info.dart';
import '../l10n/app_localizations.dart';
import '../services/change_proposal_store.dart';
import 'dialog_text_owner.dart';

class ProposeChangeDialog {
  const ProposeChangeDialog._();

  static Future<void> show(
    BuildContext context, {
    required String userName,
  }) async {
    final sent = await showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => DialogTextOwner(
        builder: (dialogContext, controllers, focusNodes) {
          final controller = controllers.first;
          return AlertDialog(
            title: Text(dialogContext.tr('proposeChangeTitle')),
            content: TextField(
              controller: controller,
              focusNode: focusNodes.first,
              maxLines: 5,
              minLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: dialogContext.tr('proposeChangeField'),
                border: const OutlineInputBorder(),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => popDialogSafely(dialogContext),
                child: Text(dialogContext.tr('cancel')),
              ),
              FilledButton(
                onPressed: () {
                  final text = controller.text.trim();
                  if (text.isEmpty) return;
                  popDialogSafely(dialogContext, text);
                },
                child: Text(dialogContext.tr('send')),
              ),
            ],
          );
        },
      ),
    );
    if (!context.mounted) return;
    if (sent == null) return;
    final text = sent.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('proposalEmpty'))),
      );
      return;
    }
    await ChangeProposalStore.add(text, userName: userName);
    final uri = Uri(
      scheme: 'mailto',
      path: AppInfo.adminEmail,
      queryParameters: {
        'subject': 'Propozycja zmiany — Lokalnie',
        'body': '$userName:\n$text',
      },
    );
    try {
      await launchUrl(uri);
    } catch (_) {}
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.tr('proposalSent'))),
    );
  }
}
