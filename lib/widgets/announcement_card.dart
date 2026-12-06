import 'package:flutter/material.dart';

import '../models/announcement.dart';
import '../models/borrow_terms.dart';
import '../services/admin_access.dart';
import '../theme/widzew_colors.dart';
import '../theme/widzew_ui.dart';
import '../screens/photo_gallery_screen.dart';
import '../screens/report_announcement.dart';
import '../utils/relative_time.dart';
import 'confirm_delete_post_dialog.dart';
import 'app_page_route.dart';
import 'announcement_photo.dart';
import 'announcement_reactions.dart';
import 'verified_neighbor_badge.dart';

class AnnouncementCard extends StatelessWidget {
  final Announcement announcement;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onLike;
  final ValueChanged<String>? onReport;
  final VoidCallback? onBlockAuthor;
  final ValueChanged<String>? onReact;
  final VoidCallback? onWriteToAuthor;
  final VoidCallback? onAdminDelete;
  final bool useHero;
  final bool compact;

  const AnnouncementCard({
    super.key,
    required this.announcement,
    required this.onTap,
    required this.onFavoriteToggle,
    required this.onLike,
    this.onReport,
    this.onBlockAuthor,
    this.onReact,
    this.onWriteToAuthor,
    this.onAdminDelete,
    this.useHero = true,
    this.compact = false,
  });

  bool get _canAdminDelete =>
      onAdminDelete != null &&
      !announcement.isMine &&
      AdminAccess.canDeleteAnyAnnouncement;

  bool get _showOverflowMenu {
    if (_canAdminDelete) return true;
    if (announcement.isMine) return false;
    return onReport != null || onBlockAuthor != null;
  }

  bool get _isAlert {
    final category = announcement.category.toLowerCase();
    return category == Announcement.wildlifeCategory.toLowerCase() ||
        category == Announcement.alertCategory.toLowerCase() ||
        category.contains('uwaga') ||
        category.contains('ostrze');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final alertColor = isDark
        ? const Color(0xFF4E342E)
        : const Color(0xFFFFF3E0);

    final resolved = announcement.status == AnnouncementStatus.resolved;
    final accent = announcement.accentLabel;
    final outline = _isAlert
        ? const Color(0xFFEF6C00)
        : isDark
        ? theme.colorScheme.outline.withValues(alpha: 0.5)
        : const Color(0xFFD0D0D0);

    final surface = theme.colorScheme.surface;
    final cardColor = resolved
        ? Color.alphaBlend(
            theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.72),
            surface,
          )
        : _isAlert
        ? alertColor
        : surface;

    return RepaintBoundary(
      child: Card(
        margin: EdgeInsets.symmetric(
          horizontal: compact ? 0 : WidzewUi.padWide,
          vertical: compact ? 0 : 10,
        ),
        elevation: 0,
        color: cardColor,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: WidzewUi.borderRadius,
          side: BorderSide(color: outline, width: _isAlert ? 1.4 : 1),
        ),
        clipBehavior: Clip.hardEdge,
        child: InkWell(
          onTap: onTap,
          splashColor: theme.colorScheme.primary.withValues(alpha: 0.12),
          highlightColor: theme.colorScheme.primary.withValues(alpha: 0.06),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (announcement.hasImage)
                _maybeHero(
                  tag: '${announcement.heroTag}-photo',
                  child: Material(
                    type: MaterialType.transparency,
                    child: InkWell(
                      onTap: () => _openPhotoLightbox(context),
                      child: AnnouncementPhotoFrame(
                        compact: compact,
                        child: AnnouncementPhoto(
                          announcement: announcement,
                          fit: BoxFit.contain,
                          compact: compact,
                        ),
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  compact ? 8 : 12,
                  compact ? 8 : 12,
                  8,
                  4,
                ),
                child: compact
                    ? _headerMeta(theme, isDark, accent)
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _maybeHero(
                            tag: announcement.heroTag,
                            child: CircleAvatar(
                              backgroundColor: theme.colorScheme.primary
                                  .withValues(alpha: 0.12),
                              child: Icon(
                                announcement.icon,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _headerMeta(theme, isDark, accent),
                          ),
                        ],
                      ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 0, 4, 2),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: announcement.isLiked
                          ? 'Polubiono'
                          : 'Polub ogłoszenie',
                      onPressed: announcement.isLiked ? null : onLike,
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints.tightFor(
                        width: 36,
                        height: 32,
                      ),
                      icon: Icon(
                        announcement.isLiked
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: announcement.isLiked
                            ? theme.colorScheme.primary
                            : null,
                        size: 20,
                      ),
                    ),
                    Text(
                      '${announcement.likesCount}',
                      style: const TextStyle(fontSize: 11),
                    ),
                    const Spacer(),
                    IconButton(
                      tooltip: announcement.isFavorite
                          ? 'Usuń z ulubionych'
                          : 'Dodaj do ulubionych',
                      onPressed: onFavoriteToggle,
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints.tightFor(
                        width: 36,
                        height: 32,
                      ),
                      icon: Icon(
                        announcement.isFavorite
                            ? Icons.bookmark
                            : Icons.bookmark_border,
                        color: announcement.isFavorite
                            ? theme.colorScheme.primary
                            : null,
                        size: 20,
                      ),
                    ),
                    if (!compact && onReport != null && !announcement.isMine)
                      IconButton(
                        tooltip: 'Zgłoś nadużycie',
                        onPressed: () => _handleMenu(context, 'report'),
                        icon: const Icon(Icons.flag_outlined, size: 20),
                      ),
                    if (!compact &&
                        onBlockAuthor != null &&
                        !announcement.isMine)
                      IconButton(
                        tooltip: 'Zablokuj użytkownika',
                        onPressed: () => _handleMenu(context, 'block'),
                        icon: const Icon(Icons.block, size: 20),
                      ),
                    if (_showOverflowMenu)
                      PopupMenuButton<String>(
                        key: ValueKey('announcement-safety-${announcement.heroTag}'),
                        tooltip: 'Więcej opcji',
                        padding: EdgeInsets.zero,
                        onSelected: (value) => _handleMenu(context, value),
                        itemBuilder: (context) => [
                          if (onReport != null && !announcement.isMine)
                            const PopupMenuItem(
                              value: 'report',
                              child: Text('Zgłoś nadużycie'),
                            ),
                          if (onBlockAuthor != null && !announcement.isMine)
                            const PopupMenuItem(
                              value: 'block',
                              child: Text('Zablokuj użytkownika'),
                            ),
                          if (_canAdminDelete)
                            const PopupMenuItem(
                              value: 'admin-delete',
                              child: Text('Usuń post (Admin)'),
                            ),
                        ],
                        icon: const Icon(Icons.more_vert, size: 20),
                      ),
                  ],
                ),
              ),
              if (onWriteToAuthor != null && !announcement.isMine)
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FilledButton.tonalIcon(
                      key: ValueKey(
                        'card-write-to-author-${announcement.heroTag}',
                      ),
                      onPressed: onWriteToAuthor,
                      style: FilledButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      icon: const Icon(Icons.chat_bubble_outline, size: 18),
                      label: const Text('Napisz'),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 10),
                child: AnnouncementReactionsBar(
                  announcement: announcement,
                  onReact: onReact ?? (_) {},
                  compact: compact,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headerMeta(ThemeData theme, bool isDark, String? accent) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _maybeHero(
          tag: '${announcement.heroTag}-title',
          child: Material(
            type: MaterialType.transparency,
            child: Text(
              announcement.title,
              maxLines: compact ? 2 : 3,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: compact ? 13 : 15,
                height: 1.25,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        LayoutBuilder(
          builder: (context, constraints) {
            Widget boxed(Widget child) {
              return ConstrainedBox(
                constraints: BoxConstraints(maxWidth: constraints.maxWidth),
                child: child,
              );
            }

            return Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                if (announcement.pendingSync)
                  boxed(
                    _tagChip(
                      'Czeka na sieć',
                      backgroundColor: isDark
                          ? const Color(0xFF4E342E)
                          : const Color(0xFFFFE0B2),
                      foregroundColor: isDark
                          ? WidzewColors.inkOnDark
                          : const Color(0xFF5D4037),
                      bold: true,
                    ),
                  ),
                if (announcement.contentFlagged)
                  boxed(
                    _tagChip(
                      'Do sprawdzenia',
                      backgroundColor: isDark
                          ? const Color(0xFF4E342E)
                          : const Color(0xFFFFE0B2),
                      foregroundColor: isDark
                          ? const Color(0xFFFFE0B2)
                          : const Color(0xFFE65100),
                      bold: true,
                    ),
                  ),
                if (announcement.isFree)
                  boxed(
                    _tagChip(
                      'ZA DARMO',
                      backgroundColor: isDark
                          ? const Color(0xFF1B5E20)
                          : const Color(0xFFC8E6C9),
                      foregroundColor: isDark
                          ? const Color(0xFFC8E6C9)
                          : const Color(0xFF2E7D32),
                      bold: true,
                    ),
                  ),
                if (announcement.isLending && announcement.borrowTerms != null)
                  boxed(_tagChip(announcement.borrowTerms!.label)),
                if (accent != null)
                  boxed(
                    _tagChip(
                      accent,
                      backgroundColor: isDark
                          ? announcement.accentColor.withValues(alpha: 0.28)
                          : announcement.accentFill,
                      foregroundColor: isDark
                          ? theme.colorScheme.onSurface
                          : announcement.accentColor,
                      side: BorderSide(color: announcement.accentColor),
                      bold: true,
                    ),
                  ),
                boxed(_tagChip(announcement.status.label, bold: true)),
                boxed(_tagChip(announcement.category)),
              ],
            );
          },
        ),
        const SizedBox(height: 6),
        VerifiedNeighborBadge(
          authorName: announcement.authorName,
          likesCount: announcement.likesCount,
          compact: true,
          nameStyle: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            const Icon(Icons.location_on_outlined, size: 14),
            const SizedBox(width: 2),
            Expanded(
              child: Text(
                announcement.subDistrict,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11),
              ),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                RelativeTime.format(announcement.publishedAt),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
                style: theme.textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _tagChip(
    String text, {
    Color? backgroundColor,
    Color? foregroundColor,
    BorderSide? side,
    bool bold = false,
  }) {
    return Chip(
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: compact ? EdgeInsets.zero : const EdgeInsets.symmetric(horizontal: 4),
      labelPadding: EdgeInsets.symmetric(horizontal: compact ? 6 : 8),
      backgroundColor: backgroundColor,
      side: side,
      label: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        softWrap: false,
        style: TextStyle(
          color: foregroundColor,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          fontSize: compact ? 10 : 11,
        ),
      ),
    );
  }

  Widget _maybeHero({required String tag, required Widget child}) {
    if (!useHero) return child;
    return Hero(tag: tag, child: child);
  }

  Future<void> _handleMenu(BuildContext context, String value) async {
    if (value == 'admin-delete') {
      if (!_canAdminDelete) return;
      final confirmed = await confirmDeletePost(context);
      if (!confirmed || !context.mounted) return;
      onAdminDelete?.call();
      return;
    }
    if (value == 'block') {
      onBlockAuthor?.call();
      return;
    }
    if (value != 'report') return;
    final reason = await showAnnouncementReportDialog(context);
    if (reason == null || !context.mounted) return;
    onReport?.call(reason);
  }

  void _openPhotoLightbox(BuildContext context) {
    Navigator.of(context).push(
      AppPageRoute<void>(
        builder: (_) => PhotoGalleryScreen(announcement: announcement),
      ),
    );
  }
}
