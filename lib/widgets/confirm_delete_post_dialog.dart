import 'package:flutter/material.dart';

Future<bool> confirmDeletePost(BuildContext context) async {
  final shouldDelete = await showDialog<bool>(
    context: context,
    barrierDismissible: true,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Usuń ogłoszenie'),
      content: const Text(
        'Czy na pewno chcesz usunąć ten post? Tej operacji nie można cofnąć.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('Anuluj'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: const Text('Usuń'),
        ),
      ],
    ),
  );
  return shouldDelete == true;
}
