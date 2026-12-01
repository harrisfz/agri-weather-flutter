// ---------------------------------------------------------------------------
// pest_service.dart  -  SHARED PEST REPORTS IN FIRESTORE
//
// All reports live in ONE shared collection, "pest_reports", so every user
// can read them. The security rules (firestore.rules) make sure:
//   - only signed-in users can read or add reports,
//   - you can only add a report in your OWN name,
//   - only the author can change or delete a report.
//
// FREE PLAN NOTE: the pop-up only reaches people who have the app OPEN.
// Sending a push notification to everyone in the region automatically,
// even when their app is closed, needs a small program on a server that
// reacts to each new report (Cloud Functions). Cloud Functions need the
// paid Blaze plan, so this sample does not include it.
// ---------------------------------------------------------------------------

import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/pest_report.dart';

class PestService {
  final _reports = FirebaseFirestore.instance.collection('pest_reports');

  /// WRITE: shares a new pest report with everyone.
  Future<void> addReport(PestReport report) {
    return _reports.add({
      ...report.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// DELETE: removes a report. The rules only allow this for the author.
  Future<void> deleteReport(String id) => _reports.doc(id).delete();

  /// READ, LIVE: reports from one region, newest first.
  ///
  /// We filter by region in the database, but sort in the app. Asking the
  /// database to filter AND sort on two different fields needs an extra
  /// "index" to be created in the console first, so we keep it simple.
  Stream<List<PestReport>> reportsIn(String region) {
    return _reports
        .where('region', isEqualTo: region)
        .limit(50)
        .snapshots()
        .map((snapshot) {
      final reports = [
        for (final doc in snapshot.docs) PestReport.fromMap(doc.id, doc.data()),
      ];
      reports.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return reports;
    });
  }
}
