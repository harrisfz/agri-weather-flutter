// ---------------------------------------------------------------------------
// analytics_service.dart  -  COUNTING HOW THE APP IS USED
//
// Firebase Analytics records small "events", like a tally sheet:
// "someone signed up", "someone saved a note in Karawang".
// The Firebase console then shows charts: how many users, which regions
// are popular, which buttons nobody uses.
//
// IMPORTANT: we count ACTIONS, never personal data. We do not send emails,
// names or the text of notes - only the event name and the region.
// ---------------------------------------------------------------------------

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

class AnalyticsService {
  /// Someone made a new account.
  static void signUp() =>
      _log(() => FirebaseAnalytics.instance.logSignUp(signUpMethod: 'email'));

  /// Someone signed in.
  static void signIn() =>
      _log(() => FirebaseAnalytics.instance.logLogin(loginMethod: 'email'));

  /// Someone picked a region in the drop-down menu.
  static void locationChosen(String location) {
    _log(() => FirebaseAnalytics.instance.logEvent(
          name: 'location_chosen',
          parameters: {'location': location},
        ));
  }

  /// Someone saved a field note. (We send the region, not the note text.)
  static void noteSaved(String location) {
    _log(() => FirebaseAnalytics.instance.logEvent(
          name: 'note_saved',
          parameters: {'location': location},
        ));
  }

  // TRY IT: add your own event, e.g. 'refresh_pressed' for the refresh
  // button in home_screen.dart. Event names use lowercase and "_".

  /// Sends one event. If Analytics is not set up, the app carries on:
  /// counting must never break the real work.
  static void _log(Future<void> Function() send) {
    send().catchError((Object error) {
      debugPrint('Analytics event not sent: $error');
    });
  }
}
