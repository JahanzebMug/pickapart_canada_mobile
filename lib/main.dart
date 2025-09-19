// ignore_for_file: avoid_print

import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:picksapart/di/features/common/injections_imports.dart';
import 'package:picksapart/main_template.dart';
import 'core/helper/path_url_stragety/web_url_strategy.dart';

// =========================== Constants ===========================
const String _kChannelId = 'high_importance_channel';
const String _kChannelName = 'high_importance_channel';
const String _kChannelDesc = 'smart-gate-notification';

// =========================== Background-local-notification support ===========================

/// A dedicated plugin instance for the background isolate
final FlutterLocalNotificationsPlugin _bgFlutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

@pragma('vm:entry-point')
Future<void> _initBgLocalNotifications() async {
  const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
  const iosInit = DarwinInitializationSettings();
  const init = InitializationSettings(android: androidInit, iOS: iosInit);
  await _bgFlutterLocalNotificationsPlugin.initialize(init);

  const channel = AndroidNotificationChannel(
    _kChannelId,
    _kChannelName,
    description: _kChannelDesc,
    importance: Importance.max,
  );

  final androidImpl =
      _bgFlutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
  await androidImpl?.createNotificationChannel(channel);
}

String _pickTitle(RemoteMessage m) {
  final d = m.data;
  return (d['subject'] ??
          d['title'] ??
          d['notification_title'] ??
          m.notification?.title ??
          'Notification')
      .toString();
}

String _pickBody(RemoteMessage m) {
  final d = m.data;
  return (d['message'] ??
          d['body'] ??
          d['text'] ??
          d['notification_body'] ??
          m.notification?.body ??
          '')
      .toString();
}

@pragma('vm:entry-point')
Future<void> _showBgLocalNotification(RemoteMessage message) async {
  final subject = _pickTitle(message);
  final body = _pickBody(message);

  const androidDetails = AndroidNotificationDetails(
    _kChannelId,
    _kChannelName,
    channelDescription: _kChannelDesc,
    importance: Importance.max,
    priority: Priority.high,
    ticker: 'ticker',
  );
  const details = NotificationDetails(
    android: androidDetails,
    iOS: DarwinNotificationDetails(),
  );

  await _bgFlutterLocalNotificationsPlugin.show(
    DateTime.now().millisecondsSinceEpoch ~/ 1000,
    subject,
    body,
    details,
  );
}

//=========================== FCM background handler (Android) ===========================
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  await _initBgLocalNotifications();

  // If server included a `notification{}` block, Android will render it.
  // To avoid duplicate notifications, skip our local one in that case.
  if (message.notification != null) {
    if (kDebugMode) {
      print(
        '⚠️ message.notification present in BACKGROUND. '
        'OS will render server title/body. '
        'title=${message.notification?.title}, body=${message.notification?.body}',
      );
    }
    return; // prevent duplicate with system notification
  }

  if (kDebugMode) {
    print(
        '✅ DATA-ONLY in background. Showing local notification with subject/message.');
  }
  await _showBgLocalNotification(message);
}

//=========================== Network overrides ===========================
class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

//=========================== Entry ===========================
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isAndroid) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyChOX3Cc0J8-l5VgFVyfP4dOa7YO9cnFLY',
        appId: '1:167853399863:android:c538638b8d7a4bf48204b2',
        messagingSenderId: '167853399863',
        projectId: 'pickapartca',
        storageBucket: 'pickapartca.firebasestorage.app',
      ),
    );
  } else if (Platform.isIOS) {
    await Firebase.initializeApp(
        options: const FirebaseOptions(
      apiKey: 'AIzaSyDjUSmseDGKDuC07EnebX5JF26OYhHDwPU',
      appId: '1:167853399863:ios:b79d2aac6f4a48d08204b2',
      messagingSenderId: '167853399863',
      projectId: 'pickapartca',
      storageBucket: 'pickapartca.appspot.com', // <-- fixed
      iosBundleId: 'com.sleekdxb.picksapartca',
    ));
  } else {
    await Firebase.initializeApp();
  }

  HttpOverrides.global = MyHttpOverrides();

  // Register background handler BEFORE runApp
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await initDependencies();
  configureWebUrlStrategy();
  runApp(const MainTemplate());
}
