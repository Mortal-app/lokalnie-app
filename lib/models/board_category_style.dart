import 'package:flutter/material.dart';

import 'announcement.dart';
import 'home_feed_category.dart';

class BoardCategoryStyle {
  final IconData icon;
  final Color color;

  const BoardCategoryStyle({required this.icon, required this.color});

  static BoardCategoryStyle forTile(String tileId) {
    return switch (tileId) {
      'Fachowcy' => const BoardCategoryStyle(
        icon: Icons.build,
        color: Colors.orange,
      ),
      'Zwierzaki' => const BoardCategoryStyle(
        icon: Icons.pets,
        color: Colors.green,
      ),
      'Oddam/Kupię' => const BoardCategoryStyle(
        icon: Icons.shopping_bag,
        color: Colors.blue,
      ),
      'Zgubione / znalezione' => const BoardCategoryStyle(
        icon: Icons.search_rounded,
        color: Color(0xFFEF6C00),
      ),
      'Dzikie zwierzęta' => const BoardCategoryStyle(
        icon: Icons.warning_amber_rounded,
        color: Color(0xFFE65100),
      ),
      'Jedzenie' => const BoardCategoryStyle(
        icon: Icons.flatware,
        color: Colors.purple,
      ),
      'Sąsiedzi' => const BoardCategoryStyle(
        icon: Icons.assignment_outlined,
        color: Colors.teal,
      ),
      'Wydarzenia' => const BoardCategoryStyle(
        icon: Icons.event,
        color: Colors.pink,
      ),
      'Złota Rączka' => const BoardCategoryStyle(
        icon: Icons.back_hand_rounded,
        color: Color(0xFFD4AF37),
      ),
      'Remont' => const BoardCategoryStyle(
        icon: Icons.format_paint_rounded,
        color: Color(0xFF5C6BC0),
      ),
      'Jednorazowe zlecenia' => const BoardCategoryStyle(
        icon: Icons.assignment_turned_in_rounded,
        color: Color(0xFF0277BD),
      ),
      _ => const BoardCategoryStyle(
        icon: Icons.more_horiz,
        color: Colors.grey,
      ),
    };
  }

  static HomeFeedCategory categoryFor(Announcement announcement) {
    for (final item in HomeFeedCategory.all) {
      if (item.id == HomeFeedCategory.wiecej.id) continue;
      if (item.matchesAnnouncement(announcement)) return item;
    }
    return HomeFeedCategory.wiecej;
  }

  static BoardCategoryStyle forAnnouncement(Announcement announcement) {
    return forTile(categoryFor(announcement).tileId);
  }
}
