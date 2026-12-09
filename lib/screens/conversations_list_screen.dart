import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/neighbor_avatar.dart';
import '../models/neighbor_conversation.dart';
import '../models/neighbor_message.dart';
import '../theme/widzew_ui.dart';
import '../utils/relative_time.dart';
import '../widgets/app_pull_refresh.dart';
import '../widgets/empty_announcements.dart';
import '../widgets/main_chrome_actions.dart';

class MessagesHub extends StatelessWidget {
  final List<NeighborConversation> conversations;
  final NeighborConversation? activeConversation;
  final ValueChanged<NeighborConversation> onOpenConversation;
  final VoidCallback onCloseConversation;
  final Widget Function(NeighborConversation conversation) chatBuilder;
  final ValueChanged<NeighborConversation>? onBlockPeer;
  final Future<void> Function()? onRefresh;
  final VoidCallback? onBrowseBoard;
  final List<Widget>? appBarActions;

  const MessagesHub({
    super.key,
    required this.conversations,
    required this.activeConversation,
    required this.onOpenConversation,
    required this.onCloseConversation,
    required this.chatBuilder,
    this.onBlockPeer,
    this.onRefresh,
    this.onBrowseBoard,
    this.appBarActions,
  });

  @override
  Widget build(BuildContext context) {
    final active = activeConversation;
    return Navigator(
      pages: [
        MaterialPage<void>(
          key: const ValueKey('conversations-page'),
          child: ConversationsListScreen(
            conversations: conversations,
            onOpenConversation: onOpenConversation,
            onBlockPeer: onBlockPeer,
            onRefresh: onRefresh,
            onBrowseBoard: onBrowseBoard,
            appBarActions: appBarActions,
          ),
        ),
        if (active != null)
          MaterialPage<void>(
            key: ValueKey('chat-${active.id}'),
            child: chatBuilder(active),
          ),
      ],
      onDidRemovePage: (page) {
        final key = page.key;
        if (key is ValueKey<String> && key.value.startsWith('chat-')) {
          onCloseConversation();
        }
      },
    );
  }
}

class ConversationsListScreen extends StatelessWidget {
  final List<NeighborConversation> conversations;
  final ValueChanged<NeighborConversation> onOpenConversation;
  final ValueChanged<NeighborConversation>? onBlockPeer;
  final Future<void> Function()? onRefresh;
  final VoidCallback? onBrowseBoard;
  final List<Widget>? appBarActions;

  const ConversationsListScreen({
    super.key,
    required this.conversations,
    required this.onOpenConversation,
    this.onBlockPeer,
    this.onRefresh,
    this.onBrowseBoard,
    this.appBarActions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: kChromeTitleSpacing,
        title: ChromeAppBarTitle(context.tr('messagesTitle')),
        actionsPadding: kChromeActionsPadding,
        actions: appBarActions,
      ),
      body: AppPullRefresh(
        indicatorKey: const ValueKey('conversations-refresh'),
        onRefresh: onRefresh ?? AppPullRefresh.settle,
        child: conversations.isEmpty
            ? ListView(
                key: const ValueKey('conversations-list'),
                physics: AppPullRefresh.physics,
                padding: const EdgeInsets.only(bottom: 80, top: 24),
                children: [
                  EmptyAnnouncements(
                    message: context.tr('conversationsEmpty'),
                    hint: context.tr('conversationsEmptyHint'),
                    icon: Icons.forum_outlined,
                    onAddAnnouncement: onBrowseBoard,
                    actionLabel: context.tr('browseBoard'),
                    actionIcon: Icons.campaign_outlined,
                  ),
                ],
              )
            : ListView.separated(
              key: const ValueKey('conversations-list'),
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 80),
              scrollCacheExtent: WidzewUi.listCacheExtent,
              shrinkWrap: false,
              physics: AppPullRefresh.physics,
              itemCount: conversations.length,
              addAutomaticKeepAlives: false,
              addRepaintBoundaries: true,
              findItemIndexCallback: (key) {
                if (key is! ValueKey<String>) return null;
                final id = key.value.replaceFirst('conversation-', '');
                for (var i = 0; i < conversations.length; i++) {
                  if (conversations[i].id == id) return i;
                }
                return null;
              },
              separatorBuilder: (_, _) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final conversation = conversations[index];
                return _ConversationTile(
                  key: ValueKey('conversation-${conversation.id}'),
                  conversation: conversation,
                  onTap: () => onOpenConversation(conversation),
                  onBlock: onBlockPeer == null
                      ? null
                      : () => onBlockPeer!(conversation),
                );
              },
            ),
      ),
    );
  }
}

class _ConversationTile extends StatelessWidget {
  final NeighborConversation conversation;
  final VoidCallback onTap;
  final VoidCallback? onBlock;

  const _ConversationTile({
    super.key,
    required this.conversation,
    required this.onTap,
    this.onBlock,
  });

  @override
  Widget build(BuildContext context) {
    final last = conversation.lastMessage;
    final unread = conversation.unreadCount;
    final preview = _previewText(context, last);
    return RepaintBoundary(
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        child: ListTile(
          isThreeLine: conversation.listingTitle.isNotEmpty,
          onTap: onTap,
          trailing: onBlock == null
              ? null
              : PopupMenuButton<String>(
                  key: ValueKey('block-conversation-${conversation.id}'),
                  tooltip: 'Więcej opcji',
                  onSelected: (value) {
                    if (value == 'block') onBlock?.call();
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: 'block',
                      child: Text('Zablokuj użytkownika'),
                    ),
                  ],
                ),
          leading: CircleAvatar(
            backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
            child: Icon(
              NeighborAvatar.at(conversation.avatarIndex),
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          title: Row(
            children: [
              Expanded(
                child: Text(
                  conversation.peerName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: unread > 0 ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                last == null ? '' : _formatTime(last.sentAt),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: unread > 0
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                  fontWeight: unread > 0 ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (conversation.listingTitle.isNotEmpty)
                Text(
                  conversation.listingTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      preview,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: unread > 0
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                  if (unread > 0) ...[
                    const SizedBox(width: 8),
                    CircleAvatar(
                      radius: 11,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: Text(
                        unread > 9 ? '9+' : '$unread',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimary,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _previewText(BuildContext context, NeighborMessage? message) {
    if (message == null) return '';
    if (message.isVoice) return context.tr('audioNote');
    if (message.isImage) {
      return message.text.isEmpty ? context.tr('photoMessage') : message.text;
    }
    return message.text;
  }

  String _formatTime(DateTime sentAt) {
    final now = DateTime.now();
    final local = sentAt.toLocal();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(local.year, local.month, local.day);
    if (day == today) {
      final hour = local.hour.toString().padLeft(2, '0');
      final minute = local.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    }
    return RelativeTime.format(local);
  }
}
