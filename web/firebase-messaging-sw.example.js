// ---------------------------------------------------------------------------
// firebase-messaging-sw.example.js  -  TEMPLATE (Chrome only)
//
// A "service worker" is a small script the browser keeps running in the
// background. This one shows farm alerts when the app's tab is closed or
// hidden. Without it, alerts cannot be turned on in Chrome.
//
//   1. Run  flutter create .  first (it makes the web folder complete).
//   2. Copy this file to   web/firebase-messaging-sw.js
//        Windows:    copy web\firebase-messaging-sw.example.js web\firebase-messaging-sw.js
//        Mac/Linux:  cp web/firebase-messaging-sw.example.js web/firebase-messaging-sw.js
//   3. Replace the YOUR_... values with the SAME web values you put in
//      lib/firebase_options.dart.
//
// web/firebase-messaging-sw.js is in .gitignore, so git never uploads it.
// ---------------------------------------------------------------------------

importScripts('https://www.gstatic.com/firebasejs/10.7.0/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.7.0/firebase-messaging-compat.js');

firebase.initializeApp({
  apiKey: 'YOUR_WEB_API_KEY',
  appId: 'YOUR_WEB_APP_ID',
  messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
  projectId: 'YOUR_PROJECT_ID',
});

// This line is enough: Firebase shows the notification by itself.
firebase.messaging();
