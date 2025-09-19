// =========================== Notification Services (ask-once + foreground banner) ===========================
// ignore_for_file: use_build_context_synchronously, unused_element

import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:picksapart/core/routing/route_enums.dart';
import 'package:picksapart/core/routing/routes_imports.dart';
import 'package:picksapart/core/services/hive/main_box.dart';

class NotificationServices {
  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  bool isLoggedIn =
      MainBoxMixin.mainBox?.get(MainBoxKeys.isLogin.name) ?? false;

  static const String _kPushPermAsked = 'push_perm_asked_v1';

  //=========================== Init (call once on app start) ===========================
  Future<void> initFlutterNotificationPlugin(RemoteMessage? message) async {
    const androidInitialization =
        AndroidInitializationSettings("@mipmap/ic_launcher");
    const iosInitialization = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestCriticalPermission: true,
      requestSoundPermission: true,
    );
    const initializeSetting = InitializationSettings(
      android: androidInitialization,
      iOS: iosInitialization,
    );

    await flutterLocalNotificationsPlugin.initialize(
      initializeSetting,
      onDidReceiveNotificationResponse: (response) async {
        if (message != null) handleMessages(message);
      },
    );

    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    await _ensureAndroidChannel();
  }

  //=========================== Foreground stream ===========================
  void fireBaseInit() {
    FirebaseMessaging.onMessage.listen((message) async {
      await initFlutterNotificationPlugin(message);
      await _ensureAndroidPermission();
      await showNotificationFlutter(message);
      handleMessages(message);
    });
  }

  //=========================== Ask-once permission entrypoint ===========================
  Future<void> requestNotificationOnce(BuildContext context) async {
    final current = await firebaseMessaging.getNotificationSettings();
    final isAuthed =
        current.authorizationStatus == AuthorizationStatus.authorized ||
            current.authorizationStatus == AuthorizationStatus.provisional;
    if (isAuthed) return;

    final alreadyAsked =
        (MainBoxMixin.mainBox?.get(_kPushPermAsked) ?? false) == true;
    if (alreadyAsked) return;

    await requestNotification(context);
    await MainBoxMixin.mainBox?.put(_kPushPermAsked, true);
  }

  //=========================== Ask permission (with iOS-style preprompt) ===========================
  Future<void> requestNotification(BuildContext context) async {
    if (kIsWeb) return;

    if (Platform.isAndroid) {
      final androidImpl =
          flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();

      final enabled = await androidImpl?.areNotificationsEnabled() ?? true;
      if (!enabled) {
        final res = await firebaseMessaging.requestPermission(
          alert: true,
          badge: true,
          sound: true,
        );
        final granted = res.authorizationStatus == AuthorizationStatus.authorized ||
            res.authorizationStatus == AuthorizationStatus.provisional;
        if (!granted) {
          await _openNotificationSettings();
        }
      }
      return;
    }

    if (Platform.isIOS) {
      final settings = await firebaseMessaging.getNotificationSettings();

      if (settings.authorizationStatus == AuthorizationStatus.notDetermined) {
        final res = await firebaseMessaging.requestPermission(
          alert: true,
          badge: true,
          sound: true,
        );
        if (res.authorizationStatus == AuthorizationStatus.denied) {
          await _openNotificationSettings();
        }
        return;
      }

      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        await _openNotificationSettings();
      }

      return;
    }
  }

  //=========================== Local notification (foreground banner) ===========================
  Future<void> showNotificationFlutter(RemoteMessage message) async {
    const androidDetails = AndroidNotificationDetails(
      "high_importance_channel",
      "high_importance_channel",
      channelDescription: "smart-gate-notification",
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );
    const details = NotificationDetails(
      android: androidDetails,
      iOS: DarwinNotificationDetails(),
    );

    final subject = message.data['subject']?.toString() ??
        message.notification?.title ??
        'Notification';

    final msg =
        message.data['message']?.toString() ?? message.notification?.body ?? '';

    await flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      subject,
      msg,
      details,
    );
  }

  //=========================== Android channel / permission ===========================
  Future<void> _ensureAndroidChannel() async {
    const channel = AndroidNotificationChannel(
      "high_importance_channel",
      "high_importance_channel",
      description: "smart-gate-notification",
      importance: Importance.max,
    );
    final androidImpl =
        flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    await androidImpl?.createNotificationChannel(channel);
  }

  Future<void> _ensureAndroidPermission() async {
    if (!Platform.isAndroid) return;
    final androidImpl =
        flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    final granted = await androidImpl?.areNotificationsEnabled();
    if (granted == false) {
      await firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
    }
  }

  //=========================== Token helpers ===========================
  Future<String?> getDeviceToken() async {
    try {
      if (kIsWeb) return null;
      if (Platform.isAndroid || Platform.isIOS) {
        return firebaseMessaging.getToken();
      }
    } catch (_) {}
    return null;
  }

  Future<String?> getFcmTokenEnsured({BuildContext? context}) async {
    if (context != null) {
      await requestNotificationOnce(context);
    } else {
      await _ensureAndroidPermission();
      await firebaseMessaging.requestPermission(
          alert: true, badge: true, sound: true);
    }
    final token = await getDeviceToken();
    if (kDebugMode && Platform.isIOS) {
      final apns = await firebaseMessaging.getAPNSToken();
      debugPrint('📮 APNs token: $apns');
    }
    return token;
  }

  void refreshDeviceToken() {
    firebaseMessaging.onTokenRefresh.listen((token) {
      if (kDebugMode) debugPrint('🔄 FCM token refreshed: $token');
    });
  }

  // SAVE DATA TO LOCAL DATABASE
  void saveIDStoLocalDbs({String? vendorId, String? accountId}) async {
    await MainBoxMixin().addData(MainBoxKeys.vendorId, vendorId);
  }

  //=========================== Cold start / taps ===========================
  Future<void> setupInteractMessage() async {
    final message = await FirebaseMessaging.instance.getInitialMessage();
    if (message != null) handleMessages(message);
    FirebaseMessaging.onMessageOpenedApp.listen(handleMessages);
  }

  //=========================== Route handler (implement your own nav) ===========================
  void handleMessages(RemoteMessage message) {
    final data = message.data;

    String type = data['account_type'] ?? '';

    // Optional: log FCM notification title/body
    if (message.notification != null) {
      debugPrint("🔔 Title: ${message.notification?.title}");
      debugPrint("🔔 Body: ${message.notification?.body}");
    }

    if (isLoggedIn && type == "Vendor") {
      saveIDStoLocalDbs(vendorId: data['vend_id'], accountId: data['acc_id']);
      AppRoutes.router.pushReplacementNamed(
        Routes.vendorDashboardMain.name,
        extra: data,
      );
    } else if (isLoggedIn && type == "Garage") {
      AppRoutes.router.pushReplacementNamed(
        Routes.garageNotifications.name,
        extra: data,
      );
    }
  }

  //=========================== Settings deep link ===========================
  Future<void> _openNotificationSettings() async {
    try {
      await AppSettings.openAppSettings(type: AppSettingsType.notification);
    } catch (_) {
      await AppSettings.openAppSettings();
    }
  }
}

//=========================== Private Cupertino action row ===========================
class _CupertinoActionRow extends StatelessWidget {
  final String leftText;
  final String rightText;
  final VoidCallback onLeft;
  final VoidCallback onRight;
  const _CupertinoActionRow({
    super.key,
    required this.leftText,
    required this.rightText,
    required this.onLeft,
    required this.onRight,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Row(
        children: [
          Expanded(
            child: CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: onLeft,
              child: Text(leftText,
                  style: const TextStyle(color: Colors.white, fontSize: 14)),
            ),
          ),
          Container(
              width: 1,
              height: double.infinity,
              color: const Color(0xFF2C2C2E)),
          Expanded(
            child: CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: onRight,
              child: Text(
                rightText,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
