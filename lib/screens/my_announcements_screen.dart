import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/announcement.dart';
import '../theme/widzew_ui.dart';
import '../widgets/announcement_photo.dart';
import '../widgets/app_pull_refresh.dart';
import '../widgets/empty_announcements.dart';
import '../widgets/route_pop_scope.dart';

class MyAnnouncementsScreen extends StatefulWidget {
  final List<Announcement> announcements;
  final ValueChanged<Announcement> onOpen;
  final Future<Announcement?> Function(Announcement announcement) onEdit;
  final ValueChanged<Announcement> onComplete;
  final ValueChanged<Announcement> onReopen;
  final ValueChanged<Announcement> onDelete;
  final VoidCallback? onAddAnnouncement;
  final Future<void> Function()? onRefresh;

  const MyAnnouncementsScreen({
    super.key,
    required this.announcements,
    required this.onOpen,
    required this.onEdit,
    required this.onComplete,
    required this.onReopen,
    required this.onDelete,
    this.onAddAnnouncement,
    this.onRefresh,
  });

  @override
  State<MyAnnouncementsScreen> createState() => _MyAnnouncementsScreenState();
}

class _MyAnnouncementsScreenState extends State<MyAnnouncementsScreen> {
  late List<Announcement> _items;

  @override
  void initState() {
    super.initState();
    _items = List.of(widget.announcements);
  }

  void _replace(Announcement previous, Announcement next) {
    setState(() {
      _items = [
        for (final item in _items)
          if (item.publishedAt == previous.publishedAt) next else item,
      ];
    });
  }

  Future<void> _edit(Announcement announcement) async {
    final updated = await widget.onEdit(announcement);
    if (!mounted || updated == null) return;
    _replace(announcement, updated);
  }

  void _complete(Announcement announcement) {
    widget.onComplete(announcement);
    _replace(
      announcement,
      announcement.copyWith(
        status: AnnouncementStatus.resolved,
        resolvedAt: DateTime.now(),
      ),
    );
  }

  void _reopen(Announcement announcement) {
    widget.onReopen(announcement);
    _replace(
      announcement,
      announcement.copyWith(
        status: AnnouncementStatus.current,
        clearResolvedAt: true,
      ),
    );
  }

  void _delete(Announcement announcement) {
    widget.onDelete(announcement);
    setState(() {
      _items = [
        for (final item in _items)
          if (item.publishedAt != announcement.publishedAt) item,
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: Text(context.tr('myAnnouncements')),
      ),
      body: AppPullRefresh(
        indicatorKey: const ValueKey('my-announcements-refresh'),
        onRefresh: widget.onRefresh ?? AppPullRefresh.settle,
        child: _items.isEmpty
            ? ListView(
                key: const ValueKey('my-announcements-list'),
                physics: AppPullRefresh.physics,
                padding: WidzewUi.listInsets,
                children: [
                  EmptyAnnouncements(
                    message: context.tr('noOwnAnnouncements'),
                    hint: context.tr('noOwnAnnouncementsHint'),
                    icon: Icons.campaign_outlined,
                    onAddAnnouncement: widget.onAddAnnouncement,
                  ),
                ],
              )
            : ListView.builder(
              key: const ValueKey('my-announcements-list'),
              padding: WidzewUi.listInsets,
              scrollCacheExtent: WidzewUi.listCacheExtent,
              shrinkWrap: false,
              physics: AppPullRefresh.physics,
              itemCount: _items.length,
              addAutomaticKeepAlives: false,
              addRepaintBoundaries: true,
              findChildIndexCallback: (key) {
                if (key is! ValueKey<String>) return null;
                final tag = key.value;
                for (var i = 0; i < _items.length; i++) {
                  if (_items[i].heroTag == tag) return i;
                }
                return null;
              },
              itemBuilder: (context, index) {
                final announcement = _items[index];
                return _OwnAnnouncementTile(
                  key: ValueKey(announcement.heroTag),
                  announcement: announcement,
                  onOpen: () => widget.onOpen(announcement),
                  onEdit: () => _edit(announcement),
                  onComplete: announcement.status == AnnouncementStatus.current
                      ? () => _complete(announcement)
                      : null,
                  onReopen: announcement.status == AnnouncementStatus.resolved
                      ? () => _reopen(announcement)
                      : null,
                  onDelete: () => _delete(announcement),
                );
              },
            ),
      ),
    );
  }
}

class _OwnAnnouncementTile extends StatelessWidget {
  final Announcement announcement;
  final VoidCallback onOpen;
  final VoidCallback onEdit;
  final VoidCallback? onComplete;
  final VoidCallback? onReopen;
  final VoidCallback onDelete;

  const _OwnAnnouncementTile({
    super.key,
    required this.announcement,
    required this.onOpen,
    required this.onEdit,
    required this.onComplete,
    required this.onReopen,
    required this.onDelete,
  });

  Future<void> _confirmDelete(BuildContext context) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.tr('confirmDeleteTitle')),
        content: Text(
          dialogContext.tr('confirmDeleteBody', {'title': announcement.title}),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(dialogContext.tr('cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(dialogContext.tr('delete')),
          ),
        ],
      ),
    );
    if (!context.mounted || shouldDelete != true) return;
    onDelete();
  }

  @override
  Widget build(BuildContext context) {
    final resolved = announcement.status == AnnouncementStatus.resolved;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final outline = scheme.outline.withValues(alpha: resolved ? 0.55 : 0.7);
    final cardColor = resolved
        ? Color.alphaBlend(
            scheme.surfaceContainerHighest.withValues(alpha: 0.72),
            scheme.surface,
          )
        : scheme.surface;
    final price = announcement.price?.trim();
    final typePrice = (price != null && price.isNotEmpty)
        ? price
        : (announcement.accentLabel ?? context.tr('listingNoPrice'));
    final showPhoto = announcement.hasImage;
    final compactButtonStyle = OutlinedButton.styleFrom(
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      tapTargetSize: MaterialTapTargetSize.padded,
    );

    return Card(
      key: ValueKey('my-announcement-card-${announcement.heroTag}'),
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: cardColor,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: WidzewUi.borderRadius,
        side: BorderSide(color: outline, width: 1.2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InkWell(
              onTap: onOpen,
              borderRadius: BorderRadius.circular(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showPhoto) ...[
                    SizedBox(
                      width: 96,
                      child: AnnouncementPhotoFrame(
                        key: const ValueKey('my-announcement-photo'),
                        compact: true,
                        child: AnnouncementPhoto(
                          announcement: announcement,
                          fit: BoxFit.contain,
                          memCacheWidth: 96,
                          memCacheHeight: 72,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          announcement.title,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Chip(
                            key: const ValueKey('my-announcement-status'),
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            avatar: Icon(
                              resolved
                                  ? Icons.check_circle_outline
                                  : Icons.campaign_outlined,
                              size: 16,
                              color: resolved
                                  ? scheme.onSurfaceVariant
                                  : scheme.onPrimaryContainer,
                            ),
                            backgroundColor: resolved
                                ? scheme.surfaceContainerHighest
                                : scheme.primaryContainer,
                            side: BorderSide.none,
                            label: Text(
                              announcement.status.label,
                              style: theme.textTheme.labelMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: resolved
                                    ? scheme.onSurfaceVariant
                                    : scheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ),
                        _MetaRow(
                          icon: Icons.category_outlined,
                          label: context.tr('listingCategory'),
                          value: announcement.displayCategory,
                        ),
                        _MetaRow(
                          icon: Icons.payments_outlined,
                          label: context.tr('listingTypePrice'),
                          value: typePrice,
                        ),
                        _MetaRow(
                          icon: Icons.person_outline,
                          label: context.tr('listingAuthor'),
                          value: announcement.authorName,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  key: const ValueKey('edit-own-announcement'),
                  style: compactButtonStyle,
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: Text(context.tr('edit')),
                ),
                if (onComplete != null)
                  Tooltip(
                    message: context.tr('markDone'),
                    child: OutlinedButton.icon(
                      key: const ValueKey('complete-own-announcement'),
                      style: compactButtonStyle,
                      onPressed: onComplete,
                      icon: const Icon(Icons.task_alt_outlined, size: 18),
                      label: Text(context.tr('markDoneCompact')),
                    ),
                  ),
                if (onReopen != null)
                  Tooltip(
                    message: context.tr('restoreCurrent'),
                    child: OutlinedButton.icon(
                      key: const ValueKey('restore-own-announcement'),
                      style: compactButtonStyle,
                      onPressed: onReopen,
                      icon: const Icon(Icons.replay_outlined, size: 18),
                      label: Text(context.tr('restoreCurrentCompact')),
                    ),
                  ),
                FilledButton.icon(
                  key: const ValueKey('delete-own-announcement'),
                  style: FilledButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    backgroundColor: scheme.error,
                    foregroundColor: scheme.onError,
                    tapTargetSize: MaterialTapTargetSize.padded,
                  ),
                  onPressed: () => _confirmDelete(context),
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: Text(context.tr('delete')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _MetaRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  '$label: ',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(value, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
