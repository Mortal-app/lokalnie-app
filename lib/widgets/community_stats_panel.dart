import 'package:flutter/material.dart';

import '../models/community_stats.dart';

class CommunityStatsPanel extends StatelessWidget {
  final CommunityStats stats;

  static const tilePadding = EdgeInsets.fromLTRB(8, 6, 8, 6);
  static const tileGap = 6.0;
  static const valueFontSize = 16.0;
  static const iconSize = 16.0;

  const CommunityStatsPanel({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Życie osiedla w liczbach',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _StatTile(
                    icon: Icons.groups_outlined,
                    label: 'Aktywni sąsiedzi w tym tygodniu',
                    value: '${stats.activeNeighborsThisWeek}',
                  ),
                ),
                const SizedBox(width: tileGap),
                Expanded(
                  child: _StatTile(
                    icon: Icons.task_alt,
                    label: 'Rozwiązane zgłoszenia',
                    value: '${stats.resolvedReports}',
                  ),
                ),
                const SizedBox(width: tileGap),
                Expanded(
                  child: _StatTile(
                    key: const ValueKey('stat-authors-on-board'),
                    icon: Icons.campaign_outlined,
                    label: 'Autorzy na tablicy',
                    value: '${stats.neighborsOnBoard}',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: CommunityStatsPanel.tilePadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: CommunityStatsPanel.iconSize),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: CommunityStatsPanel.valueFontSize,
                fontWeight: FontWeight.bold,
                height: 1.1,
              ),
            ),
            Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: 11,
                height: 1.15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
