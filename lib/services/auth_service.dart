// ---------------------------------------------------------------------------
// auth_service.dart  -  SIGNING IN AND OUT
//
// Firebase Authentication checks who is using the app. Each person gets a
// "user id" (uid): a long, unique code. We use it to give everyone their
// own private folder in the database.
//
// We use email + password sign-in: it is free and needs no extra setup.
// ---------------------------------------------------------------------------

import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;

  /// A live stream that says who is signed in (or null for nobody).
  /// The app listens to it to choose between the sign-in screen and the
  /// home screen.
  Stream<User?> get userChanges => _auth.authStateChanges();

  /// The person signed in right now, or null.
  User? get currentUser => _auth.currentUser;

  /// Makes a new account. Firebase needs a password of 6+ characters.
  Future<void> register(String email, String password) {
    return _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signIn(String email, String password) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signOut() => _auth.signOut();
}
