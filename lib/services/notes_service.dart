// ---------------------------------------------------------------------------
// notes_service.dart  -  THE PART THAT TALKS TO THE DATABASE
//
// Cloud Firestore is an online database from Firebase.
// Compare with weather_service.dart:
//   - The weather API only ANSWERS questions (we read).
//   - Firestore also lets us SAVE data (we write), and it tells us
//     straight away when the data changes (live updates).
//
// Each user's notes live in their own folder:
//     users / <user id> / field_notes / <one document per note>
// The security rules (firestore.rules) make sure nobody can read or change
// another person's folder.
// ---------------------------------------------------------------------------

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/field_note.dart';

class NotesService {
  /// The folder ("collection") of field notes for ONE user.
  CollectionReference<Map<String, dynamic>> _notesOf(String userId) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('field_notes');
  }

  /// WRITE: saves one new note.
  Future<void> addNote(String userId, FieldNote note) {
    return _notesOf(userId).add({
      ...note.toMap(),
      // Let the server stamp the time, so every device agrees on it.
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// READ, LIVE: the 20 newest notes, newest first.
  ///
  /// A "Stream" is like a Future that keeps answering: every time a note is
  /// added (even from another phone), a new list arrives and the screen
  /// updates by itself.
  Stream<List<FieldNote>> latestNotes(String userId) {
    return _notesOf(userId)
        .orderBy('createdAt', descending: true)
        .limit(20) // TRY IT: show only the 5 newest notes.
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => FieldNote.fromMap(doc.data()))
            .toList());
  }
}
