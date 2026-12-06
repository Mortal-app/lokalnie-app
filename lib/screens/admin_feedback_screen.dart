import 'package:flutter/material.dart';

import '../services/admin_access.dart';
import '../services/cloud_error_messages.dart';
import '../services/feedback_firestore.dart';

class AdminFeedbackScreen extends StatelessWidget {
  const AdminFeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!AdminAccess.isCurrentUser) {
      return const Scaffold(
        body: Center(child: Text('Brak dostępu')),
      );
    }
    return Scaffold(
        appBar: AppBar(title: const Text('Zgłoszenia / Pomysły')),
        body: StreamBuilder<List<FeedbackItem>>(
          stream: FeedbackFirestore.watch(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(CloudErrorMessages.from(snapshot.error!)),
                ),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final items = snapshot.data!;
            if (items.isEmpty) {
              return const Center(child: Text('Brak zgłoszeń.'));
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  child: ListTile(
                    isThreeLine: true,
                    title: Text(item.message),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        '${item.createdLabel}\n${item.authorLabel}'
                        '${item.platform.isEmpty ? '' : ' · ${item.platform}'}',
                      ),
                    ),
                    trailing: IconButton(
                      tooltip: 'Usuń przeczytane zgłoszenie',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => _confirmDelete(context, item),
                    ),
                  ),
                );
              },
            );
          },
        ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, FeedbackItem item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Usunąć zgłoszenie?'),
        content: Text(
          item.message,
          maxLines: 6,
          overflow: TextOverflow.ellipsis,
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
    if (confirmed != true || !context.mounted) return;
    try {
      await FeedbackFirestore.delete(item.id);
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(CloudErrorMessages.from(error))),
      );
    }
  }
}
