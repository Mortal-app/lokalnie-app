import 'package:flutter/material.dart';

import '../models/neighborhood_club.dart';
import '../services/board_safety.dart';
import '../services/firestore_write_limits.dart';
import '../widgets/app_page_route.dart';

class NeighborhoodGroupsScreen extends StatelessWidget {
  final List<NeighborhoodClub> clubs;
  final String userName;
  final ValueChanged<String> onToggleJoin;
  final void Function(String clubId, String text) onSendMessage;
  final VoidCallback? onClose;

  const NeighborhoodGroupsScreen({
    super.key,
    required this.clubs,
    required this.userName,
    required this.onToggleJoin,
    required this.onSendMessage,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: onClose == null
            ? null
            : IconButton(
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                icon: const Icon(Icons.arrow_back),
                onPressed: onClose,
              ),
        title: const Text('Kluby i lokalne grupy'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 80),
        itemCount: clubs.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final club = clubs[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
              child: Text('${club.memberCount}'),
            ),
            title: Text(club.name),
            subtitle: Text('${club.subDistrict} · ${club.description}'),
            isThreeLine: true,
            trailing: FilledButton.tonal(
              onPressed: () => onToggleJoin(club.id),
              child: Text(club.isJoined ? 'Dołączono' : 'Dołącz'),
            ),
            onTap: () => Navigator.of(context).push(
              AppPageRoute<void>(
                builder: (_) => _ClubChatScreen(
                  club: club,
                  userName: userName,
                  onSend: (text) => onSendMessage(club.id, text),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ClubChatScreen extends StatefulWidget {
  final NeighborhoodClub club;
  final String userName;
  final ValueChanged<String> onSend;

  const _ClubChatScreen({
    required this.club,
    required this.userName,
    required this.onSend,
  });

  @override
  State<_ClubChatScreen> createState() => _ClubChatScreenState();
}

class _ClubChatScreenState extends State<_ClubChatScreen> {
  final _controller = TextEditingController();
  final _sendGuard = OnceSubmitGuard();
  late List<ClubMessage> _messages;

  @override
  void initState() {
    super.initState();
    _messages = List.of(widget.club.messages);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    if (!_sendGuard.tryStart()) return;
    try {
      final text = _controller.text.trim();
      if (text.isEmpty) return;
      if (text.length > FirestoreWriteLimits.chatMessage) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(content: Text(FirestoreWriteLimits.chatTooLong)),
          );
        return;
      }
      final filter = ContentFilter.inspect(text);
      if (filter.blocked) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(filter.message)));
        return;
      }
      widget.onSend(text);
      setState(() {
        _messages = [
          ..._messages,
          ClubMessage(
            authorName: widget.userName,
            text: text,
            sentAt: DateTime.now(),
            isMine: true,
          ),
        ];
      });
      _controller.clear();
    } finally {
      _sendGuard.finish();
    }
  }

  @override
  Widget build(BuildContext context) {
    final messages = _messages;
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(widget.club.name),
      ),
      body: Column(
        children: [
          if (!widget.club.isJoined)
            MaterialBanner(
              content: const Text(
                'Dołącz do grupy, aby pisać na czacie klatki.',
              ),
              actions: const [SizedBox.shrink()],
            ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final message = messages[index];
                final mine = message.isMine;
                return Align(
                  alignment: mine
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: mine
                          ? Theme.of(context).colorScheme.secondaryContainer
                          : Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: mine
                          ? CrossAxisAlignment.end
                          : CrossAxisAlignment.start,
                      children: [
                        Text(
                          message.authorName,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        Text(message.text),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      enabled: widget.club.isJoined,
                      maxLength: FirestoreWriteLimits.chatMessage,
                      decoration: const InputDecoration(
                        hintText: 'Napisz do grupy…',
                        border: OutlineInputBorder(),
                        isDense: true,
                        counterText: '',
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: widget.club.isJoined ? _send : null,
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
