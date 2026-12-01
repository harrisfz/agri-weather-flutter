// ---------------------------------------------------------------------------
// main.dart  -  THE FRONT DOOR OF THE APP
//
// Every Flutter app starts here. This file does three things:
//   1. Connects to Firebase (sign-in, our online database and alerts).
//   2. Starts the app.
//   3. Shows the sign-in screen or the home screen, depending on
//      whether someone is signed in.
// ---------------------------------------------------------------------------

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'screens/home_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/auth_service.dart';
import 'services/push_service.dart';

// Lets us show a message at the bottom of ANY screen, e.g. a farm alert.
final messengerKey = GlobalKey<ScaffoldMessengerState>();

// main() is the very first thing that runs when the app opens.
// It is "async" because connecting to Firebase takes a moment.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Connect to Firebase. If it is not set up yet, the weather part of the
  // app still works; only sign-in and field notes are switched off.
  var firebaseReady = false;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    firebaseReady = true;
    // Show farm alerts that arrive while the app is open.
    PushService.showAlertsWhileOpen(messengerKey);
  } catch (error) {
    debugPrint('Firebase is not available: $error');
  }

  runApp(FarmWeatherApp(firebaseReady: firebaseReady));
}

class FarmWeatherApp extends StatelessWidget {
  final bool firebaseReady;

  const FarmWeatherApp({super.key, required this.firebaseReady});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Farm Weather',
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: messengerKey,
      theme: ThemeData(
        // One "seed" colour - Flutter builds a full matching palette from it.
        // TRY IT: change Colors.green to Colors.brown or Colors.teal.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: firebaseReady ? const AuthGate() : const HomeScreen(user: null),
    );
  }
}

/// Listens to Firebase sign-in and picks the right screen:
/// nobody signed in -> SignInScreen, someone signed in -> HomeScreen.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService().userChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final user = snapshot.data;
        if (user == null) return const SignInScreen();
        // A new key per user, so the next person starts with a fresh screen.
        return HomeScreen(key: ValueKey(user.uid), user: user);
      },
    );
  }
}
