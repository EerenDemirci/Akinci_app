import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class FCMMethods {
  static Future<void> initFCM() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Get FCM token
    String? token = '1234567890'; //await messaging.getToken();
    debugPrint('FCM Token: $token');

    // Request permission for iOS
    if (Platform.isIOS) {
      NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      debugPrint('User granted permission: ${settings.authorizationStatus}');

      // Set foreground notification presentation options
      await messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
    }

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage msg) {
      debugPrint("Handling a foreground message: ${msg.messageId}");
      debugPrint("Message data: ${msg.data}");
      _showNotification(msg);
    });

    // Handle notification tap when app is in background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage msg) {
      debugPrint("Notification tapped while app was in background: ${msg.messageId}");
      _handleNotificationTap(msg);
    });

    // Handle initial notification that opened the app
    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? msg) {
      if (msg != null) {
        debugPrint("App opened from notification: ${msg.messageId}");
        _handleNotificationTap(msg);
      }
    });

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  static void _showNotification(RemoteMessage message) {
    debugPrint("Showing notification: ${message.messageId}");
    debugPrint("Notification title: ${message.notification?.title}");
    debugPrint("Notification body: ${message.notification?.body}");
  }

  static void _handleNotificationTap(RemoteMessage message) {
    debugPrint("Handling notification tap: ${message.messageId}");
    // Add your navigation logic here
  }
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint("Handling a background message: ${message.messageId}");
  debugPrint("Message data: ${message.data}");
}
