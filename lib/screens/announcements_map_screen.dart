import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../l10n/app_localizations.dart';
import '../models/announcement.dart';
import '../models/board_category_style.dart';
import '../models/home_feed_category.dart';
import '../models/neighborhood_geo.dart';
import '../services/announcements_firestore.dart';
import '../theme/widzew_ui.dart';
import '../utils/flutter_runtime.dart';
import '../utils/privacy_log.dart';
import '../utils/relative_time.dart';
import '../widgets/main_chrome_actions.dart';
import '../widgets/osm_map_tiles.dart';

class AnnouncementsMapScreen extends StatefulWidget {
  final List<Announcement> announcements;
  final ValueChanged<Announcement> onOpenAnnouncement;
  final List<Widget>? appBarActions;

  const AnnouncementsMapScreen({
    super.key,
    required this.announcements,
    required this.onOpenAnnouncement,
    this.appBarActions,
  });

  @override
  State<AnnouncementsMapScreen> createState() => _AnnouncementsMapScreenState();
}

class _AnnouncementsMapScreenState extends State<AnnouncementsMapScreen> {
  static const _allId = '';
  String _filterId = _allId;
  Announcement? _selected;
  var _remote = const <Announcement>[];
  StreamSubscription<List<Announcement>>? _remoteSub;

  bool get _isWidgetTest => isFlutterWidgetTest;

  @override
  void initState() {
    super.initState();
    if (!_isWidgetTest) {
      _remoteSub = AnnouncementsFirestore.watchForMap().listen(
        (items) {
          if (!mounted) return;
          setState(() => _remote = items);
        },
        onError: (Object error) {
          PrivacyLog.debug('Firestore map FAILED', error);
        },
      );
    }
  }

  @override
  void dispose() {
    _remoteSub?.cancel();
    super.dispose();
  }

  List<Announcement> get _merged {
    final byKey = <String, Announcement>{};
    for (final item in [..._remote, ...widget.announcements]) {
      byKey[item.id.isNotEmpty ? item.id : item.heroTag] = item;
    }
    return byKey.values.toList();
  }

  List<Announcement> get _pins {
    final filtered = _merged.where((item) {
      if (item.status != AnnouncementStatus.current) return false;
      if (!item.hasMapPoint) return false;
      if (_filterId.isEmpty) return true;
      final category = HomeFeedCategory.resolve(_filterId);
      if (category == null) return true;
      return category.matchesAnnouncement(item);
    }).toList();
    filtered.sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
    if (filtered.length <= AnnouncementsFirestore.mapPageSize) return filtered;
    return filtered.take(AnnouncementsFirestore.mapPageSize).toList();
  }

  LatLng get _center {
    final selected = _selected;
    if (selected != null && selected.hasMapPoint) {
      return LatLng(selected.latitude!, selected.longitude!);
    }
    final pins = _pins;
    if (pins.isNotEmpty) {
      return LatLng(pins.first.latitude!, pins.first.longitude!);
    }
    return NeighborhoodGeo.lodzCenter;
  }

  @override
  Widget build(BuildContext context) {
    final pins = _pins;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: kChromeTitleSpacing,
        title: ChromeAppBarTitle(context.tr('mapTitle')),
        actionsPadding: kChromeActionsPadding,
        actions: widget.appBarActions,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView(
              key: const ValueKey('map-category-filters'),
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              children: [
                _chip(
                  id: _allId,
                  label: context.tr('mapAll'),
                  icon: Icons.layers_outlined,
                  color: Theme.of(context).colorScheme.primary,
                ),
                for (final category in HomeFeedCategory.all)
                  _chip(
                    id: category.id,
                    label: category.title,
                    icon: BoardCategoryStyle.forTile(category.tileId).icon,
                    color: BoardCategoryStyle.forTile(category.tileId).color,
                  ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  options: MapOptions(
                    initialCenter: _center,
                    initialZoom: 12,
                    interactionOptions: InteractionOptions(
                      flags: _isWidgetTest
                          ? InteractiveFlag.none
                          : InteractiveFlag.all,
                    ),
                    onTap: (_, _) {
                      if (_selected == null) return;
                      setState(() => _selected = null);
                    },
                  ),
                  children: [
                    OsmMapTiles.layer(),
                    MarkerLayer(
                      markers: [
                        for (final item in pins)
                          Marker(
                            point: LatLng(item.latitude!, item.longitude!),
                            width: 40,
                            height: 40,
                            child: GestureDetector(
                              key: ValueKey('map-pin-${item.id.isEmpty ? item.title : item.id}'),
                              onTap: () => setState(() => _selected = item),
                              child: Icon(
                                Icons.location_on,
                                color: BoardCategoryStyle.forAnnouncement(item).color,
                                size: 36,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
                if (pins.isEmpty)
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Material(
                        elevation: 2,
                        borderRadius: WidzewUi.borderRadius,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(context.tr('mapEmpty')),
                        ),
                      ),
                    ),
                  ),
                if (_selected != null)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: _MapPreviewCard(
                      announcement: _selected!,
                      onOpen: () => widget.onOpenAnnouncement(_selected!),
                      onClose: () => setState(() => _selected = null),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip({
    required String id,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    final selected = _filterId == id;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        key: ValueKey('map-filter-$id'),
        selected: selected,
        avatar: Icon(icon, size: 16, color: selected ? Colors.white : color),
        label: Text(label),
        visualDensity: VisualDensity.compact,
        onSelected: (_) {
          setState(() {
            _filterId = id;
            final selectedItem = _selected;
            if (selectedItem != null && id.isNotEmpty) {
              final category = HomeFeedCategory.resolve(id);
              if (category != null &&
                  !category.matchesAnnouncement(selectedItem)) {
                _selected = null;
              }
            }
          });
        },
      ),
    );
  }
}

class _MapPreviewCard extends StatelessWidget {
  final Announcement announcement;
  final VoidCallback onOpen;
  final VoidCallback onClose;

  const _MapPreviewCard({
    required this.announcement,
    required this.onOpen,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final style = BoardCategoryStyle.forAnnouncement(announcement);
    final category = BoardCategoryStyle.categoryFor(announcement);
    final price = (announcement.price ?? '').trim();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: Material(
          key: const ValueKey('map-preview-card'),
          elevation: 6,
          borderRadius: WidzewUi.borderRadius,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 8, 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(style.icon, color: style.color),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        announcement.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    IconButton(
                      onPressed: onClose,
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                Text(category.title),
                const SizedBox(height: 4),
                Text(
                  [
                    announcement.status.label,
                    if (price.isNotEmpty) price,
                    announcement.subDistrict,
                    RelativeTime.format(announcement.publishedAt),
                  ].join(' · '),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.tonal(
                    key: const ValueKey('map-open-details'),
                    onPressed: onOpen,
                    child: Text(context.tr('mapOpenDetails')),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
