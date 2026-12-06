import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/announcement.dart';
import '../services/admin_access.dart';
import '../theme/widzew_ui.dart';
import '../widgets/announcement_card.dart';
import '../widgets/app_pull_refresh.dart';
import '../widgets/empty_announcements.dart';
import '../widgets/main_chrome_actions.dart';

class SavedAnnouncementsScreen extends StatelessWidget {
  final List<Announcement> announcements;
  final ValueChanged<Announcement> onOpenAnnouncement;
  final ValueChanged<Announcement> onToggleFavorite;
  final ValueChanged<Announcement> onLikeAnnouncement;
  final void Function(Announcement announcement, String reason)
  onReportAnnouncement;
  final ValueChanged<Announcement>? onBlockAuthor;
  final void Function(Announcement announcement, String emoji)? onReact;
  final ValueChanged<Announcement>? onWriteToAuthor;
  final ValueChanged<Announcement>? onDeleteAnnouncement;
  final Future<void> Function()? onRefresh;
  final VoidCallback? onBrowseBoard;
  final List<Widget>? appBarActions;

  const SavedAnnouncementsScreen({
    super.key,
    required this.announcements,
    required this.onOpenAnnouncement,
    required this.onToggleFavorite,
    required this.onLikeAnnouncement,
    required this.onReportAnnouncement,
    this.onBlockAuthor,
    this.onReact,
    this.onWriteToAuthor,
    this.onDeleteAnnouncement,
    this.onRefresh,
    this.onBrowseBoard,
    this.appBarActions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: kChromeTitleSpacing,
        title: ChromeAppBarTitle(context.tr('savedTitle')),
        actionsPadding: kChromeActionsPadding,
        actions: appBarActions,
      ),
      body: AppPullRefresh(
        indicatorKey: const ValueKey('saved-refresh'),
        onRefresh: onRefresh ?? AppPullRefresh.settle,
        child: announcements.isEmpty
            ? ListView(
                key: const ValueKey('saved-list'),
                physics: AppPullRefresh.physics,
                padding: const EdgeInsets.only(bottom: 80, top: 24),
                children: [
                  EmptyAnnouncements(
                    message: context.tr('savedEmpty'),
                    hint: context.tr('savedEmptyHint'),
                    icon: Icons.bookmark_border,
                    onAddAnnouncement: onBrowseBoard,
                    actionLabel: context.tr('browseBoard'),
                    actionIcon: Icons.campaign_outlined,
                  ),
                ],
              )
            : ListView.builder(
                key: const ValueKey('saved-list'),
                padding: const EdgeInsets.only(bottom: 80, top: 8),
                scrollCacheExtent: WidzewUi.listCacheExtent,
                shrinkWrap: false,
                physics: AppPullRefresh.physics,
                itemCount: announcements.length,
                addAutomaticKeepAlives: false,
                addRepaintBoundaries: true,
                findChildIndexCallback: (key) {
                  if (key is! ValueKey<String>) return null;
                  final tag = key.value;
                  for (var i = 0; i < announcements.length; i++) {
                    if (announcements[i].heroTag == tag) return i;
                  }
                  return null;
                },
                itemBuilder: (context, index) {
                  final announcement = announcements[index];
                  return AnnouncementCard(
                    key: ValueKey(announcement.heroTag),
                    announcement: announcement,
                    onTap: () => onOpenAnnouncement(announcement),
                    onFavoriteToggle: () => onToggleFavorite(announcement),
                    onLike: () => onLikeAnnouncement(announcement),
                    onReact: onReact == null
                        ? null
                        : (emoji) => onReact!(announcement, emoji),
                    onReport: (reason) =>
                        onReportAnnouncement(announcement, reason),
                    onBlockAuthor: onBlockAuthor == null
                        ? null
                        : () => onBlockAuthor!(announcement),
                    onWriteToAuthor:
                        onWriteToAuthor == null || announcement.isMine
                        ? null
                        : () => onWriteToAuthor!(announcement),
                    onAdminDelete:
                        onDeleteAnnouncement == null ||
                            announcement.isMine ||
                            !AdminAccess.canDeleteAnyAnnouncement
                        ? null
                        : () => onDeleteAnnouncement!(announcement),
                  );
                },
              ),
      ),
    );
  }
}
