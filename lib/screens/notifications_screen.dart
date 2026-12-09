import 'package:flutter/material.dart';

import '../models/neighborhood_notification.dart';
import '../theme/widzew_colors.dart';
import '../theme/widzew_ui.dart';
import '../widgets/empty_announcements.dart';
import '../widgets/route_pop_scope.dart';

class NotificationCenterScreen extends StatefulWidget {
  final List<NeighborhoodNotification> notifications;
  final Future<bool> Function(NeighborhoodNotification) onOpenNotification;
  final ValueChanged<NeighborhoodNotification>? onDismiss;
  final VoidCallback? onClearAll;

  const NotificationCenterScreen({
    super.key,
    required this.notifications,
    required this.onOpenNotification,
    this.onDismiss,
    this.onClearAll,
  });

  @override
  State<NotificationCenterScreen> createState() =>
      _NotificationCenterScreenState();
}

class _NotificationCenterScreenState extends State<NotificationCenterScreen> {
  late List<NeighborhoodNotification> _notifications;

  @override
  void initState() {
    super.initState();
    _notifications = List.of(widget.notifications);
  }

  @override
  void didUpdateWidget(covariant NotificationCenterScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.notifications, widget.notifications)) {
      _notifications = List.of(widget.notifications);
    }
  }

  Future<void> _open(NeighborhoodNotification notification) async {
    final opened = await widget.onOpenNotification(
      notification.copyWith(isRead: true),
    );
    if (!mounted) return;
    setState(() {
      if (!opened) {
        _notifications = [
          for (final item in _notifications)
            if (item.readKey != notification.readKey) item,
        ];
        return;
      }
      _notifications = [
        for (final item in _notifications)
          if (item.readKey == notification.readKey)
            item.copyWith(isRead: true)
          else
            item,
      ];
    });
  }

  void _dismiss(NeighborhoodNotification notification) {
    setState(() {
      _notifications = [
        for (final item in _notifications)
          if (item.readKey != notification.readKey) item,
      ];
    });
    widget.onDismiss?.call(notification);
  }

  void _clearAll() {
    setState(() => _notifications = []);
    widget.onClearAll?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: const Text('Powiadomienia'),
        actions: [
          if (_notifications.isNotEmpty)
            TextButton(
              onPressed: _clearAll,
              child: const Text('Wyczyść'),
            ),
        ],
      ),
      body: _notifications.isEmpty
          ? const EmptyAnnouncements(
              message: 'Brak nowych powiadomień.',
              hint: 'Gdy pojawi się alert z okolicy, zobaczysz go tutaj.',
              icon: Icons.notifications_none,
              fill: true,
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              scrollCacheExtent: WidzewUi.listCacheExtent,
              shrinkWrap: false,
              itemCount: _notifications.length,
              addAutomaticKeepAlives: false,
              addRepaintBoundaries: true,
              itemBuilder: (context, index) {
                final notification = _notifications[index];
                final isRead = notification.isRead;
                return Dismissible(
                  key: ValueKey('notice-${notification.readKey}'),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) => _dismiss(notification),
                  background: ColoredBox(
                    color: Theme.of(context).colorScheme.error,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: Icon(
                          Icons.delete_outline,
                          color: Theme.of(context).colorScheme.onError,
                        ),
                      ),
                    ),
                  ),
                  child: Card(
                    elevation: 0,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 5,
                    ),
                    color: isRead
                        ? Colors.grey.shade100
                        : const Color(0xFFFFF3E0),
                    child: ListTile(
                      leading: Icon(
                        notification.icon,
                        color: isRead ? Colors.grey : const Color(0xFFE65100),
                      ),
                      title: Text(
                        notification.title,
                        style: TextStyle(
                          color: isRead
                              ? WidzewColors.inkMuted
                              : WidzewColors.ink,
                          fontWeight:
                              isRead ? FontWeight.w400 : FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        notification.body,
                        style: TextStyle(
                          color: isRead
                              ? WidzewColors.inkMuted
                              : WidzewColors.ink,
                        ),
                      ),
                      onTap: () => _open(notification),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
