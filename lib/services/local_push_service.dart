import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'app_system_settings.dart';

enum NotificationEnableResult { granted, denied, permanentlyDenied }

/// Lekkie powiadomienia systemowe. [LocalNotificationMock] zostaje
/// źródłem listy w aplikacji — ta warstwa tylko wypycha alert na telefon.
class LocalPushService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  static var _ready = false;
  static var _enabled = true;
  static void Function(String payload)? onTap;

  static bool get _inTest =>
      WidgetsBinding.instance.runtimeType.toString().contains('TestWidgets');

  static bool get enabled => _enabled;

  @visibleForTesting
  static int debugShowAttempts = 0;

  @visibleForTesting
  static int debugShown = 0;

  @visibleForTesting
  static void debugReset({bool enabled = true}) {
    _enabled = enabled;
    _ready = false;
    debugShowAttempts = 0;
    debugShown = 0;
  }

  static Future<void> init() async {
    if (_inTest || _ready) return;
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
      onDidReceiveNotificationResponse: (response) {
        final payload = response.payload;
        if (payload == null || payload.isEmpty) return;
        onTap?.call(payload);
      },
    );
    _ready = true;
  }

  static Future<void> setEnabled(bool enabled) async {
    _enabled = enabled;
    if (_inTest) return;
    await init();
    if (enabled) return;
    await _plugin.cancelAll();
  }

  static Future<NotificationEnableResult> enableForUser() async {
    var status = await AppSystemSettings.notificationPermissionStatus();
    if (status == NotificationPermissionStatus.denied) {
      final granted = await AppSystemSettings.requestNotificationPermission();
      status = granted
          ? NotificationPermissionStatus.granted
          : await AppSystemSettings.notificationPermissionStatus();
    }
    if (status == NotificationPermissionStatus.granted) {
      await setEnabled(true);
      return NotificationEnableResult.granted;
    }
    await setEnabled(false);
    if (status == NotificationPermissionStatus.permanentlyDenied) {
      return NotificationEnableResult.permanentlyDenied;
    }
    return NotificationEnableResult.denied;
  }

  static Future<void> show({
    required String title,
    required String body,
    int id = 0,
    String? payload,
  }) async {
    debugShowAttempts += 1;
    if (!_enabled) return;
    if (_inTest) {
      debugShown += 1;
      return;
    }
    await init();
    await _plugin.show(
      id,
      title,
      body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'widzew_local',
          'Lokalnie',
          channelDescription: 'Czaty sąsiedzkie i alerty z okolicy',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      payload: payload,
    );
    debugShown += 1;
  }
}
