// ---------------------------------------------------------------------------
// firebase_options.example.dart  -  TEMPLATE FOR YOUR FIREBASE SETTINGS
//
// This file tells the app WHICH Firebase project to talk to.
// The real settings are kept OUT of GitHub, so each person adds their own:
//
//   1. Copy this file to   lib/firebase_options.dart
//        Windows:    copy lib\firebase_options.example.dart lib\firebase_options.dart
//        Mac/Linux:  cp lib/firebase_options.example.dart lib/firebase_options.dart
//   2. Run the app. Without settings it still shows the weather; only
//      sign-in and field notes are switched off.
//   3. To switch Firebase on, EITHER
//        a) run  flutterfire configure  (it writes the whole file for you), OR
//        b) open Firebase console > Project settings > Your apps > Web app,
//           and copy the values of "firebaseConfig" into the WEB block below.
//
// lib/firebase_options.dart is listed in .gitignore, so git will never
// upload it. Never paste these values into slides, chats or public code.
// ---------------------------------------------------------------------------

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    final options = switch (defaultTargetPlatform) {
      _ when kIsWeb => web,
      TargetPlatform.android => android,
      _ => throw UnsupportedError(
          'This sample is set up for Chrome and Android only.'),
    };
    if (options.apiKey.startsWith('YOUR_')) {
      throw UnsupportedError(
        'Firebase settings are still the template values. '
        'Fill in lib/firebase_options.dart (see the README).',
      );
    }
    return options;
  }

  // Values from Firebase console > Project settings > Your apps > Web app.
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_WEB_API_KEY',
    appId: 'YOUR_WEB_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    authDomain: 'YOUR_PROJECT_ID.firebaseapp.com',
    storageBucket: 'YOUR_PROJECT_ID.firebasestorage.app',
    // Starts with "G-". Only there if Google Analytics is on for the project.
    measurementId: 'YOUR_MEASUREMENT_ID',
  );

  // Values from Firebase console > Project settings > Your apps > Android app.
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_ANDROID_API_KEY',
    appId: 'YOUR_ANDROID_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    storageBucket: 'YOUR_PROJECT_ID.firebasestorage.app',
  );
}
