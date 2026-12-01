// ---------------------------------------------------------------------------
// push_service.dart  -  RECEIVING FARM ALERTS (PUSH NOTIFICATIONS)
//
// Firebase Cloud Messaging (FCM) lets someone send a short message to the
// app, even when it is closed: "Heavy rain expected tomorrow in Karawang".
// In class, the lecturer sends alerts from the Firebase console - no extra
// server is needed, and it is free.
//
// Three steps:
//   1. Ask the user for permission to show notifications.
//   2. Get this device's "token": its address for messages.
//   3. Listen for messages that arrive while the app is open.
// ---------------------------------------------------------------------------

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

/// Optional, Chrome only. Leave it empty to use Firebase's default key.
/// If getting a token fails in Chrome, generate a "Web Push certificate" in
/// Firebase console > Project settings > Cloud Messaging and paste the key
/// here. It is a PUBLIC key, so it is fine to keep it in the code.
const webPushKey = '';

class PushService {
  final _messaging = FirebaseMessaging.instance;

  /// Steps 1 and 2: asks for permission, then returns this device's token.
  /// Returns null if the user said no.
  Future<String?> turnOnAlerts() async {
    final settings = await _messaging.requestPermission();
    if (settings.authorizationStatus == AuthorizationStatus.denied) {
      return null;
    }
    return _messaging.getToken(
      vapidKey: webPushKey.isEmpty ? null : webPushKey,
    );
  }

  /// Step 3: when the app is OPEN, the phone or browser does not show the
  /// notification itself, so we show it at the bottom of the screen.
  /// (When the app is closed, the system shows it for us.)
  static void showAlertsWhileOpen(GlobalKey<ScaffoldMessengerState> messenger) {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final title = message.notification?.title ?? 'Farm alert';
      final body = message.notification?.body ?? '';
      messenger.currentState?.showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 10),
          content: Text('🔔 $title\n$body'),
        ),
      );
    });
  }
}
