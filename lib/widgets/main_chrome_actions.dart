import 'dart:async';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'propose_change_dialog.dart';

const kChromeTitleSpacing = 8.0;
const kChromeActionsPadding = EdgeInsets.only(right: 8);

class ChromeAppBarTitle extends StatelessWidget {
  final String text;
  final TextStyle? style;

  const ChromeAppBarTitle(this.text, {super.key, this.style});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        maxLines: 1,
        softWrap: false,
        style: style,
      ),
    );
  }
}

class MainChromeActions extends StatelessWidget {
  static const proposeKey = ValueKey<String>('propose-change-home');
  static const notificationsKey = ValueKey<String>('chrome-notifications');
  static const settingsKey = ValueKey<String>('profile-settings');

  static const iconGap = 4.0;
  static const _density = VisualDensity(horizontal: -2, vertical: -2);
  static const _padding = EdgeInsets.symmetric(horizontal: 6);
  static const _constraints = BoxConstraints(minWidth: 40, minHeight: 40);

  final String userName;
  final int unreadCount;
  final VoidCallback onOpenNotifications;
  final VoidCallback? onOpenSettings;

  const MainChromeActions({
    super.key,
    required this.userName,
    required this.unreadCount,
    required this.onOpenNotifications,
    this.onOpenSettings,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          key: proposeKey,
          tooltip: context.tr('proposeChange'),
          visualDensity: _density,
          padding: _padding,
          constraints: _constraints,
          icon: const Icon(Icons.lightbulb_outline),
          onPressed: () => unawaited(
            ProposeChangeDialog.show(context, userName: userName),
          ),
        ),
        const SizedBox(width: iconGap),
        IconButton(
          key: notificationsKey,
          tooltip: context.tr('notificationsCenter'),
          visualDensity: _density,
          padding: _padding,
          constraints: _constraints,
          icon: Badge(
            isLabelVisible: unreadCount > 0,
            label: Text('$unreadCount'),
            child: const Icon(Icons.notifications_none),
          ),
          onPressed: onOpenNotifications,
        ),
        const SizedBox(width: iconGap),
        IconButton(
          key: settingsKey,
          tooltip: context.tr('settingsTooltip'),
          visualDensity: _density,
          padding: _padding,
          constraints: _constraints,
          icon: const Icon(Icons.settings_outlined),
          onPressed: onOpenSettings,
        ),
      ],
    );
  }
}
