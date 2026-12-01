// ---------------------------------------------------------------------------
// pest_alerts.dart  -  WHICH REPORTS ARE NEW FOR ME?
//
// Every time the live list of pest reports changes, we compare it with the
// list we saw before. A report deserves a pop-up when:
//   - we have not seen it before, and
//   - somebody ELSE sent it (you do not need an alert for your own report).
// ---------------------------------------------------------------------------

import '../models/pest_report.dart';

List<PestReport> newReportsFromOthers({
  required Set<String> seenIds,
  required List<PestReport> current,
  required String myUserId,
}) {
  return [
    for (final report in current)
      if (!seenIds.contains(report.id) && report.authorId != myUserId) report,
  ];
}
