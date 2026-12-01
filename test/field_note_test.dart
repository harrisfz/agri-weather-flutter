// Checks that a field note survives the trip to Firestore and back.
// Run all tests with:  flutter test

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:farm_weather/models/field_note.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a note becomes labels and values, and back again', () {
    final note = FieldNote(
      location: 'Karawang, West Java',
      message: 'Brown planthoppers on the rice',
      temperature: 29.4,
      rainChance: 85,
      createdAt: DateTime(2026, 11, 13, 10),
    );

    final map = note.toMap();
    expect(map['message'], 'Brown planthoppers on the rice');

    // Firestore sends the time back as a "Timestamp".
    map['createdAt'] = Timestamp.fromDate(DateTime(2026, 11, 13, 10));
    final back = FieldNote.fromMap(map);

    expect(back.location, 'Karawang, West Java');
    expect(back.rainChance, 85);
    expect(back.createdAt, DateTime(2026, 11, 13, 10));
  });

  test('missing values do not crash the app', () {
    final note = FieldNote.fromMap({'message': 'Hello'});
    expect(note.location, '');
    expect(note.temperature, 0.0);
  });
}
