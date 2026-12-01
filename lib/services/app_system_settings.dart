import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../utils/flutter_runtime.dart';

enum NotificationPermissionStatus { granted, denied, permanentlyDenied }

/// Otwiera systemowe ustawienia powiadomień Androida. Bez płatnych API.
class AppSystemSettings {
  static const channelName = 'pl.patryk.lokalnie/system_settings';
  static const _channel = MethodChannel(channelName);

  @visibleForTesting
  static Future<bool> Function()? debugOpenNotificationSettings;

  @visibleForTesting
  static Future<NotificationPermissionStatus> Function()?
  debugPermissionStatus;

  @visibleForTesting
  static Future<bool> Function()? debugRequestPermission;

  @visibleForTesting
  static void debugReset() {
    debugOpenNotificationSettings = null;
    debugPermissionStatus = null;
    debugRequestPermission = null;
  }

  static Future<bool> openNotificationSettings() async {
    final override = debugOpenNotificationSettings;
    if (override != null) return override();
    if (kIsWeb) return false;
    try {
      if (isFlutterWidgetTest) return false;
    } catch (_) {
      return false;
    }
    try {
      final opened = await _channel.invokeMethod<bool>(
        'openNotificationSettings',
      );
      return opened == true;
    } catch (_) {
      return false;
    }
  }

  static Future<NotificationPermissionStatus>
  notificationPermissionStatus() async {
    final override = debugPermissionStatus;
    if (override != null) return override();
    try {
      if (isFlutterWidgetTest) {
        return NotificationPermissionStatus.granted;
      }
    } catch (_) {
      return NotificationPermissionStatus.granted;
    }
    if (kIsWeb) return NotificationPermissionStatus.denied;
    try {
      final raw = await _channel.invokeMethod<String>(
        'notificationPermissionStatus',
      );
      return switch (raw) {
        'granted' => NotificationPermissionStatus.granted,
        'permanentlyDenied' => NotificationPermissionStatus.permanentlyDenied,
        _ => NotificationPermissionStatus.denied,
      };
    } catch (_) {
      return NotificationPermissionStatus.denied;
    }
  }

  static Future<bool> requestNotificationPermission() async {
    final override = debugRequestPermission;
    if (override != null) return override();
    try {
      if (isFlutterWidgetTest) return true;
    } catch (_) {
      return true;
    }
    if (kIsWeb) return false;
    try {
      final granted = await _channel.invokeMethod<bool>(
        'requestNotificationPermission',
      );
      return granted == true;
    } catch (_) {
      return false;
    }
  }
}
