// ---------------------------------------------------------------------------
// field_note.dart  -  ONE NOTE IN A FARM DIARY
//
// A field note is a short entry a farmer or student writes in the field,
// such as "Brown planthoppers seen in the north plot".
// The app saves it in Firebase together with the weather at that moment,
// so later you can look back: what was the weather when the pests came?
//
// Firestore (the Firebase database) stores data as "documents": a set of
// labels and values, very much like the JSON the weather API sends us.
// ---------------------------------------------------------------------------

import 'package:cloud_firestore/cloud_firestore.dart';

class FieldNote {
  final String location; // e.g. "Karawang, West Java"
  final String message; // what the person saw
  final double temperature; // °C when the note was written
  final int rainChance; // % chance of rain today when the note was written
  final DateTime createdAt;

  const FieldNote({
    required this.location,
    required this.message,
    required this.temperature,
    required this.rainChance,
    required this.createdAt,
  });

  /// Turns the note into labels and values for Firestore.
  /// (The time is added by the server, see notes_service.dart.)
  Map<String, dynamic> toMap() {
    return {
      'location': location,
      'message': message,
      'temperature': temperature,
      'rainChance': rainChance,
    };
  }

  /// Builds a note from a Firestore document - the same job that
  /// Weather.fromJson does for the weather API.
  factory FieldNote.fromMap(Map<String, dynamic> map) {
    final time = map['createdAt'];
    return FieldNote(
      location: map['location'] as String? ?? '',
      message: map['message'] as String? ?? '',
      temperature: (map['temperature'] as num?)?.toDouble() ?? 0.0,
      rainChance: (map['rainChance'] as num?)?.round() ?? 0,
      // Just after saving, the server time has not arrived yet: use "now".
      createdAt: time is Timestamp ? time.toDate() : DateTime.now(),
    );
  }
}
