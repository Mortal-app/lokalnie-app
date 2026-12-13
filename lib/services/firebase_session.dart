import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import '../firebase_options.dart';
import '../utils/flutter_runtime.dart';
import '../utils/privacy_log.dart';
import 'firestore_local_cache.dart';
import 'firestore_ping.dart';
import 'local_push_service.dart';
import 'push_navigation.dart';
import 'user_session_firestore.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  PrivacyLog.debug(
    'FCM background ${message.messageId ?? ''} '
    '${message.notification?.title ?? ''}',
  );
}

/// Anonimowe Firebase Auth + opcjonalne konto e-mail/hasło/Google + FCM.
class FirebaseSession {
  static String _uid = '';
  static String _email = '';
  static var _isAnonymous = true;
  static String _provider = 'anonymous';
  static var _messagingReady = false;
  static Map<String, String>? _pendingOpen;
  static void Function(Map<String, String> data)? _onOpened;
  static StreamSubscription<String>? _registeredSub;
  static StreamSubscription<RemoteMessage>? _openedSub;
  static StreamSubscription<RemoteMessage>? _foregroundSub;

  static String get uid => _uid;
  static String get email => _email;
  static bool get isAnonymous => _isAnonymous;
  static bool get hasEmailAccount => _email.isNotEmpty && !_isAnonymous;
  static bool get usesPassword => _provider == 'password';
  static bool get usesGoogle => _provider == 'google';

  static void syncFromAuth() {
    final user = FirebaseAuth.instance.currentUser;
    _uid = user?.uid ?? '';
    _email = user?.email?.trim() ?? '';
    final ids = user?.providerData.map((item) => item.providerId).toSet() ?? {};
    if (ids.contains('google.com')) {
      _provider = 'google';
    } else if (ids.contains('password')) {
      _provider = 'password';
    } else {
      _provider = 'anonymous';
    }
    _isAnonymous =
        user == null || user.isAnonymous || (_email.isEmpty && !usesGoogle);
  }

  static void clearLocal() {
    applyLocalSession();
  }

  static void applyLocalSession({
    String uid = '',
    String email = '',
    bool anonymous = true,
    String provider = '',
  }) {
    _uid = uid;
    _email = email.trim();
    _isAnonymous = anonymous || _email.isEmpty;
    if (provider.isNotEmpty) {
      _provider = provider;
    } else if (_isAnonymous) {
      _provider = 'anonymous';
    } else {
      _provider = 'password';
    }
  }

  @visibleForTesting
  static void debugApply({
    String uid = '',
    String email = '',
    bool anonymous = true,
    String provider = '',
  }) {
    applyLocalSession(
      uid: uid,
      email: email,
      anonymous: anonymous,
      provider: provider,
    );
  }

  static Future<void> deleteAccountAndRestart({String password = ''}) async {
    if (isFlutterWidgetTest) {
      clearLocal();
      return;
    }
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null &&
          password.isNotEmpty &&
          (user.email ?? '').isNotEmpty) {
        await user.reauthenticateWithCredential(
          EmailAuthProvider.credential(
            email: user.email!,
            password: password,
          ),
        );
      }
      await FirebaseAuth.instance.currentUser?.delete();
    } catch (error) {
      PrivacyLog.debug('Auth delete FAILED', error);
      try {
        await FirebaseAuth.instance.signOut();
      } catch (_) {}
    }
    clearLocal();
    _messagingReady = false;
    await ensureSignedIn();
  }

  static Future<void>? _bootstrapFuture;
  static Future<void>? _ensureFuture;

  static Future<void> bootstrap() {
    if (isFlutterWidgetTest) return Future.value();
    return _bootstrapFuture ??= _bootstrapBody();
  }

  static Future<void> _bootstrapBody() async {
    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
      }
      FirestoreLocalCache.apply();
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
      unawaited(ensureSignedIn());
      unawaited(initMessaging());
      unawaited(FirestorePing.run());
    } catch (error) {
      _bootstrapFuture = null;
      PrivacyLog.debug('Firebase bootstrap FAILED', error);
    }
  }

  static Future<void> ensureSignedIn() {
    if (isFlutterWidgetTest) return Future.value();
    return _ensureFuture ??= _ensureSignedInBody();
  }

  static Future<void> _ensureSignedInBody() async {
    try {
      final auth = FirebaseAuth.instance;
      if (auth.currentUser != null) {
        syncFromAuth();
      } else {
        try {
          final credential = await auth.signInAnonymously();
          _uid = credential.user?.uid ?? '';
          _email = '';
          _isAnonymous = true;
          _provider = 'anonymous';
        } catch (error) {
          PrivacyLog.debug('Anonymous signIn FAILED', error);
        }
      }
      PrivacyLog.debug(
        'Firebase Auth OK uid=${_uid.isEmpty ? 'brak' : _uid} '
        'anon=${_isAnonymous ? 'tak' : 'nie'}',
      );
    } catch (error) {
      _ensureFuture = null;
      PrivacyLog.debug('Firebase Auth FAILED', error);
    }
  }

  static void attachNotificationHandler(
    void Function(Map<String, String> data)? handler,
  ) {
    _onOpened = handler;
    final pending = _pendingOpen;
    if (handler != null && pending != null) {
      _pendingOpen = null;
      handler(pending);
    }
  }

  static void deliverNotificationData(Map<String, String> data) {
    if (data.isEmpty) return;
    final handler = _onOpened;
    if (handler == null) {
      _pendingOpen = data;
      return;
    }
    handler(data);
  }

  static Future<void> initMessaging() async {
    if (isFlutterWidgetTest || _messagingReady) return;
    try {
      final messaging = FirebaseMessaging.instance;
      await _registeredSub?.cancel();
      _registeredSub = messaging.onRegistered.listen((token) {
        PrivacyLog.debug('FCM init OK fidLen=${token.length}');
        unawaited(() async {
          await ensureSignedIn();
          await UserSessionFirestore.saveFcmToken(uid: _uid, token: token);
        }());
      });
      await _foregroundSub?.cancel();
      _foregroundSub = FirebaseMessaging.onMessage.listen(_showForegroundMessage);
      await _openedSub?.cancel();
      _openedSub = FirebaseMessaging.onMessageOpenedApp.listen((message) {
        deliverNotificationData(PushNavigation.fromRemoteData(message.data));
      });
      final initial = await messaging.getInitialMessage();
      if (initial != null) {
        deliverNotificationData(PushNavigation.fromRemoteData(initial.data));
      }
      _messagingReady = true;
    } catch (error) {
      PrivacyLog.debug('FCM init FAILED', error);
    }
  }

  static Future<void> setPushEnabled(bool enabled) async {
    if (isFlutterWidgetTest) return;
    try {
      final messaging = FirebaseMessaging.instance;
      if (enabled) {
        await messaging.requestPermission(
          alert: true,
          badge: true,
          sound: true,
        );
        await messaging.setForegroundNotificationPresentationOptions(
          alert: true,
          badge: true,
          sound: true,
        );
        if (!_messagingReady) await initMessaging();
        await messaging.register();
        return;
      }
      await messaging.setForegroundNotificationPresentationOptions(
        alert: false,
        badge: false,
        sound: false,
      );
      try {
        await messaging.unregister();
      } catch (_) {}
    } catch (error) {
      PrivacyLog.debug('FCM setPushEnabled FAILED', error);
    }
  }

  static void _showForegroundMessage(RemoteMessage message) {
    final notification = message.notification;
    final data = PushNavigation.fromRemoteData(message.data);
    final payload = data.entries
        .map((entry) => '${entry.key}=${entry.value}')
        .join('&');
    unawaited(
      LocalPushService.show(
        id: message.hashCode & 0x7fffffff,
        title: notification?.title ?? 'Lokalnie',
        body:
            notification?.body ??
            message.data['body']?.toString() ??
            'Nowe powiadomienie',
        payload: payload,
      ),
    );
  }
}
