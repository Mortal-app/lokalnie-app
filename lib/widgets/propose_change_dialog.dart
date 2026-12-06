import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/change_proposal_store.dart';
import '../services/cloud_error_messages.dart';
import '../services/feedback_firestore.dart';
import 'dialog_text_owner.dart';

class ProposeChangeDialog {
  const ProposeChangeDialog._();

  static Future<void> show(
    BuildContext context, {
    required String userName,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    final sent = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => DialogTextOwner(
        builder: (dialogContext, controllers, focusNodes) {
          return _ProposeChangeAlert(
            controller: controllers.first,
            focusNode: focusNodes.first,
            userName: userName,
            messenger: messenger,
          );
        },
      ),
    );
    if (!context.mounted) return;
    if (sent != true) return;
    messenger.showSnackBar(
      SnackBar(content: Text(context.tr('proposalSent'))),
    );
  }
}

class _ProposeChangeAlert extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String userName;
  final ScaffoldMessengerState messenger;

  const _ProposeChangeAlert({
    required this.controller,
    required this.focusNode,
    required this.userName,
    required this.messenger,
  });

  @override
  State<_ProposeChangeAlert> createState() => _ProposeChangeAlertState();
}

class _ProposeChangeAlertState extends State<_ProposeChangeAlert> {
  var _sending = false;

  Future<void> _send() async {
    if (_sending) return;
    final text = widget.controller.text.trim();
    if (text.isEmpty) {
      widget.messenger.showSnackBar(
        SnackBar(content: Text(context.tr('proposalEmpty'))),
      );
      return;
    }
    setState(() => _sending = true);
    try {
      final saved = await FeedbackFirestore.submit(text);
      if (!saved) {
        if (!mounted) return;
        setState(() => _sending = false);
        widget.messenger.showSnackBar(
          SnackBar(content: Text(context.tr('proposalEmpty'))),
        );
        return;
      }
      await ChangeProposalStore.add(text, userName: widget.userName);
      if (!mounted) return;
      popDialogSafely(context, true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _sending = false);
      widget.messenger.showSnackBar(
        SnackBar(content: Text(CloudErrorMessages.from(error))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.tr('proposeChangeTitle')),
      content: TextField(
        controller: widget.controller,
        focusNode: widget.focusNode,
        enabled: !_sending,
        maxLines: 5,
        minLines: 3,
        textCapitalization: TextCapitalization.sentences,
        decoration: InputDecoration(
          hintText: context.tr('proposeChangeField'),
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _sending ? null : () => popDialogSafely(context),
          child: Text(context.tr('cancel')),
        ),
        FilledButton(
          onPressed: _sending ? null : _send,
          child: _sending
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(context.tr('send')),
        ),
      ],
    );
  }
}
