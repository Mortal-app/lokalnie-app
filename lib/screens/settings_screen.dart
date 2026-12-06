import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_info.dart';
import '../services/admin_access.dart';
import 'admin_feedback_screen.dart';
import '../l10n/app_localizations.dart';
import '../models/widzew_skin.dart';
import '../services/app_system_settings.dart';
import '../services/pro_subscription_service.dart';
import '../theme/widzew_ui.dart';
import '../utils/neighbor_contact.dart';
import '../utils/privacy_log.dart';
import '../widgets/app_page_route.dart';
import '../widgets/dialog_text_owner.dart';
import '../widgets/route_pop_scope.dart';
import 'about_screen.dart';
import 'privacy_terms_screen.dart';

class SettingsScreen extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;
  final WidzewSkin widzewSkin;
  final ValueChanged<WidzewSkin> onWidzewSkinChanged;
  final VoidCallback onRestoreDefaults;
  final VoidCallback onVersionTileTap;
  final bool neighborhoodNotificationsEnabled;
  final ValueChanged<bool>? onNeighborhoodNotificationsChanged;
  final String proStatusLabel;
  final bool isProActive;
  final bool freeProForEveryone;
  final String? proExpiryLabel;
  final VoidCallback? onRestorePurchases;
  final VoidCallback? onOpenProDetails;
  final VoidCallback? onOpenPrivacyPolicy;
  final VoidCallback? onOpenContact;
  final VoidCallback? onOpenSystemNotificationSettings;
  final ValueChanged<String>? onDeleteAccount;
  final String accountEmail;
  final bool accountUsesPassword;

  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
    required this.widzewSkin,
    required this.onWidzewSkinChanged,
    required this.onRestoreDefaults,
    required this.onVersionTileTap,
    this.neighborhoodNotificationsEnabled = true,
    this.onNeighborhoodNotificationsChanged,
    this.proStatusLabel = 'Nieaktywny',
    this.isProActive = false,
    this.freeProForEveryone = false,
    this.proExpiryLabel,
    this.onRestorePurchases,
    this.onOpenProDetails,
    this.onOpenPrivacyPolicy,
    this.onOpenContact,
    this.onOpenSystemNotificationSettings,
    this.onDeleteAccount,
    this.accountEmail = '',
    this.accountUsesPassword = false,
  });

  Future<void> _confirmRestore(BuildContext context) async {
    final shouldRestore = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.tr('confirmClearTitle')),
        content: Text(dialogContext.tr('confirmClearBody')),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(dialogContext.tr('cancel')),
          ),
          FilledButton(
            key: const ValueKey('settings-clear-confirm'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(dialogContext.tr('clear')),
          ),
        ],
      ),
    );
    if (!context.mounted || shouldRestore != true) return;
    onRestoreDefaults();
  }

  Future<void> _confirmDeleteAccount(BuildContext context) async {
    final needsPassword = accountUsesPassword && accountEmail.isNotEmpty;
    final password = await showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => DialogTextOwner(
        initialValues: const [''],
        builder: (dialogContext, controllers, _) {
          return AlertDialog(
            title: Text(dialogContext.tr('confirmDeleteAccountTitle')),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(dialogContext.tr('confirmDeleteAccountBody')),
                if (needsPassword) ...[
                  const SizedBox(height: 12),
                  TextField(
                    key: const ValueKey('settings-delete-password'),
                    controller: controllers[0],
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: dialogContext.tr('accountPassword'),
                    ),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(dialogContext.tr('cancel')),
              ),
              FilledButton(
                key: const ValueKey('settings-delete-account-confirm'),
                onPressed: () =>
                    Navigator.of(dialogContext).pop(controllers[0].text),
                child: Text(dialogContext.tr('settingsDeleteAccount')),
              ),
            ],
          );
        },
      ),
    );
    if (!context.mounted || password == null) return;
    onDeleteAccount?.call(password);
  }

  Future<void> _restorePurchases(BuildContext context) async {
    final custom = onRestorePurchases;
    if (custom != null) {
      custom();
      return;
    }
    final result = await ProSubscriptionService.instance.restore();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(result.message)));
  }

  Future<void> _openSystemNotifications(BuildContext context) async {
    final custom = onOpenSystemNotificationSettings;
    if (custom != null) {
      custom();
      return;
    }
    final opened = await AppSystemSettings.openNotificationSettings();
    if (opened || !context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.tr('settingsSystemNotificationsUnavailable')),
        ),
      );
  }

  Future<void> _openPrivacyPolicy(BuildContext context) async {
    final custom = onOpenPrivacyPolicy;
    if (custom != null) {
      custom();
      return;
    }
    final uri = Uri.parse(AppInfo.privacyPolicyUrl);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (error) {
      PrivacyLog.debug('Nie udało się otworzyć polityki prywatności', error);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(context.tr('settingsPrivacyOpened'))));
    }
  }

  Future<void> _openContact(BuildContext context) async {
    final custom = onOpenContact;
    if (custom != null) {
      custom();
      return;
    }
    await NeighborContact.copyAndEmail(context, AppInfo.adminEmail);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedSkin = WidzewSkinX.palette.firstWhere(
      (skin) => skin.seed == theme.colorScheme.primary,
      orElse: () => widzewSkin,
    );
    final proHint = freeProForEveryone
        ? context.tr('settingsProFreeLaunchHint')
        : isProActive && (proExpiryLabel ?? '').isNotEmpty
        ? context.tr('settingsProActiveHint', {'date': proExpiryLabel!})
        : context.tr('settingsProInactiveHint');
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: Text(context.tr('settingsTitle')),
      ),
      body: ListView(
        key: const ValueKey('settings-list'),
        padding: const EdgeInsets.only(bottom: 80),
        children: [
          _SettingsHeader(context.tr('settingsAppearance')),
          SwitchListTile(
            key: const ValueKey('dark-mode-switch'),
            secondary: Icon(
              isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
            ),
            title: Text(context.tr('darkMode')),
            subtitle: Text(
              isDark ? context.tr('darkOn') : context.tr('darkOff'),
            ),
            value: isDark,
            onChanged: onThemeChanged,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text(
              context.tr('colorPalette'),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
            child: Column(
              children: [
                for (final skin in WidzewSkinX.palette)
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: skin.seed,
                      radius: 14,
                    ),
                    title: Text(
                      skin.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    selected: selectedSkin == skin,
                    trailing: selectedSkin == skin
                        ? Icon(Icons.check, color: skin.seed)
                        : null,
                    shape: WidzewUi.shape,
                    onTap: () => onWidzewSkinChanged(skin),
                  ),
              ],
            ),
          ),
          _SettingsHeader(context.tr('settingsNotifications')),
          SwitchListTile(
            key: const ValueKey('settings-notifications-switch'),
            secondary: const Icon(Icons.notifications_active_outlined),
            title: Text(context.tr('neighborhoodNotifications')),
            subtitle: Text(
              neighborhoodNotificationsEnabled
                  ? context.tr('notificationsOn')
                  : context.tr('notificationsOff'),
            ),
            value: neighborhoodNotificationsEnabled,
            onChanged: onNeighborhoodNotificationsChanged,
          ),
          ListTile(
            key: const ValueKey('settings-system-notifications'),
            leading: const Icon(Icons.tune_outlined),
            title: Text(context.tr('settingsSystemNotifications')),
            subtitle: Text(context.tr('settingsSystemNotificationsHint')),
            trailing: const Icon(Icons.open_in_new),
            onTap: () => unawaited(_openSystemNotifications(context)),
          ),
          _SettingsHeader(context.tr('settingsPro')),
          ListTile(
            key: const ValueKey('settings-pro-status'),
            leading: Icon(
              isProActive
                  ? Icons.verified_outlined
                  : Icons.workspace_premium_outlined,
            ),
            title: Text(
              context.tr('settingsProStatus', {'status': proStatusLabel}),
            ),
            subtitle: Text(proHint),
            onTap: onOpenProDetails,
          ),
          ListTile(
            key: const ValueKey('restore-pro-purchases'),
            leading: const Icon(Icons.restore),
            title: Text(context.tr('settingsRestorePurchases')),
            subtitle: Text(context.tr('settingsRestorePurchasesHint')),
            onTap: () => unawaited(_restorePurchases(context)),
          ),
          _SettingsHeader(context.tr('settingsData')),
          ListTile(
            leading: const Icon(Icons.cleaning_services_outlined),
            title: Text(context.tr('cache')),
            subtitle: Text(context.tr('cacheHint')),
            onTap: () => unawaited(_confirmRestore(context)),
          ),
          ListTile(
            key: const ValueKey('settings-clear-local-data'),
            leading: const Icon(Icons.delete_outline),
            title: Text(context.tr('settingsClearLocal')),
            subtitle: Text(context.tr('settingsClearLocalHint')),
            onTap: () => unawaited(_confirmRestore(context)),
          ),
          ListTile(
            key: const ValueKey('settings-delete-account'),
            leading: Icon(
              Icons.person_off_outlined,
              color: theme.colorScheme.error,
            ),
            title: Text(context.tr('settingsDeleteAccount')),
            subtitle: Text(context.tr('settingsDeleteAccountHint')),
            onTap: () => unawaited(_confirmDeleteAccount(context)),
          ),
          _SettingsHeader(context.tr('settingsSupport')),
          if (AdminAccess.isCurrentUser)
            ListTile(
              key: const ValueKey('admin-feedback-settings-tile'),
              leading: const Icon(Icons.lightbulb_outline),
              title: const Text('Zgłoszenia / Pomysły (Admin)'),
              subtitle: const Text('Ukryty podgląd zgłoszeń z żarówki'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  AppPageRoute<void>(
                    builder: (_) => const AdminFeedbackScreen(),
                  ),
                );
              },
            ),
          ListTile(
            leading: const Icon(Icons.verified_outlined),
            title: Text(context.tr('appVersion')),
            subtitle: const Text(AppInfo.fullVersion),
            onTap: onVersionTileTap,
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(context.tr('aboutApp')),
            subtitle: Text(context.tr('aboutHint')),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context)
                .push(AppPageRoute<void>(builder: (_) => const AboutScreen())),
          ),
          ListTile(
            leading: const Icon(Icons.gavel_outlined),
            title: Text(context.tr('privacy')),
            subtitle: Text(context.tr('privacyHint')),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              AppPageRoute<void>(builder: (_) => const PrivacyTermsScreen()),
            ),
          ),
          ListTile(
            key: const ValueKey('settings-privacy-web'),
            leading: const Icon(Icons.privacy_tip_outlined),
            title: Text(context.tr('settingsPrivacyWeb')),
            subtitle: Text(
              context.tr('settingsPrivacyWebHint'),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(Icons.open_in_new),
            onTap: () => unawaited(_openPrivacyPolicy(context)),
          ),
          ListTile(
            key: const ValueKey('settings-contact'),
            leading: const Icon(Icons.support_agent_outlined),
            title: Text(context.tr('settingsContact')),
            subtitle: Text(
              context.tr('settingsContactHint', {'email': AppInfo.adminEmail}),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () => unawaited(_openContact(context)),
          ),
        ],
      ),
    );
  }
}

class _SettingsHeader extends StatelessWidget {
  final String title;

  const _SettingsHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}
