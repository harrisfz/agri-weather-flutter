// ---------------------------------------------------------------------------
// pest_report.dart  -  ONE PEST SIGHTING, SHARED WITH EVERYONE
//
// Field notes (field_note.dart) are PRIVATE: only you see them.
// Pest reports are SHARED: everyone signed in sees reports from their
// region, so neighbours can check their own fields early.
// ---------------------------------------------------------------------------

import 'package:cloud_firestore/cloud_firestore.dart';

/// Common pests, with their Indonesian names to help farmers recognise them.
/// TRY IT: add a pest that matters in your own region.
const commonPests = <String>[
  'Brown planthopper (wereng coklat)',
  'Rice stem borer (penggerek batang)',
  'Armyworm (ulat grayak)',
  'Rats (tikus)',
  'Fruit fly (lalat buah)',
  'Leaf blight (hawar daun)',
  'Other',
];

class PestReport {
  final String id; // the document id in Firestore ('' before saving)
  final String authorId; // the user id of the person who reported it
  final String authorName; // first name only, or "Someone"
  final String pest; // e.g. "Brown planthopper (wereng coklat)"
  final String crop; // e.g. "Rice"
  final String note; // what they saw, e.g. "About 20 per hill, north plot"
  final String region; // the farm location name, e.g. "Karawang, West Java"
  final DateTime createdAt;

  const PestReport({
    this.id = '',
    required this.authorId,
    required this.authorName,
    required this.pest,
    required this.crop,
    required this.note,
    required this.region,
    required this.createdAt,
  });

  /// Labels and values for Firestore. (The server adds the time.)
  Map<String, dynamic> toMap() {
    return {
      'authorId': authorId,
      'authorName': authorName,
      'pest': pest,
      'crop': crop,
      'note': note,
      'region': region,
    };
  }

  factory PestReport.fromMap(String id, Map<String, dynamic> map) {
    final time = map['createdAt'];
    return PestReport(
      id: id,
      authorId: map['authorId'] as String? ?? '',
      authorName: map['authorName'] as String? ?? 'Someone',
      pest: map['pest'] as String? ?? 'Other',
      crop: map['crop'] as String? ?? '',
      note: map['note'] as String? ?? '',
      region: map['region'] as String? ?? '',
      createdAt: time is Timestamp ? time.toDate() : DateTime.now(),
    );
  }
}
