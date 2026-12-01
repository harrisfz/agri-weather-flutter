// Checks pest reports: saving and reading, and which ones get a pop-up.
// Run all tests with:  flutter test

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:farm_weather/logic/pest_alerts.dart';
import 'package:farm_weather/models/pest_report.dart';
import 'package:flutter_test/flutter_test.dart';

PestReport makeReport(String id, String authorId) {
  return PestReport(
    id: id,
    authorId: authorId,
    authorName: 'Budi',
    pest: commonPests.first,
    crop: 'Rice',
    note: 'About 20 per hill',
    region: 'Karawang, West Java',
    createdAt: DateTime(2026, 11, 13, 10),
  );
}

void main() {
  test('a pest report becomes labels and values, and back again', () {
    final map = makeReport('', 'user-a').toMap();
    expect(map['region'], 'Karawang, West Java');
    expect(map.containsKey('createdAt'), isFalse); // the server adds it

    map['createdAt'] = Timestamp.fromDate(DateTime(2026, 11, 13, 10));
    final back = PestReport.fromMap('doc-1', map);
    expect(back.id, 'doc-1');
    expect(back.authorId, 'user-a');
    expect(back.crop, 'Rice');
    expect(back.createdAt, DateTime(2026, 11, 13, 10));
  });

  test('pop-up only for new reports from other people', () {
    final fresh = newReportsFromOthers(
      seenIds: {'old'},
      current: [
        makeReport('old', 'user-b'), // seen before: no pop-up
        makeReport('mine', 'me'), // my own: no pop-up
        makeReport('new', 'user-b'), // new, from a neighbour: pop-up!
      ],
      myUserId: 'me',
    );
    expect(fresh.map((r) => r.id), ['new']);
  });
}
