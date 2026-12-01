// ---------------------------------------------------------------------------
// pest_reports_section.dart  -  PEST REPORTS FROM YOUR REGION
//
// Shows a live list of pest reports from the chosen region, a button to
// report a pest, and a pop-up when a classmate reports something new while
// your app is open.
//
// Here we listen to the stream ourselves (instead of using StreamBuilder),
// because we want to do two things with every new list:
//   1. redraw the list, and
//   2. compare it with the old list to find NEW reports for the pop-up.
// ---------------------------------------------------------------------------

import 'dart:async';

import 'package:flutter/material.dart';

import '../logic/pest_alerts.dart';
import '../models/farm_location.dart';
import '../models/pest_report.dart';
import '../services/pest_service.dart';

class PestReportsSection extends StatefulWidget {
  final String userId;
  final FarmLocation location;

  const PestReportsSection({
    super.key,
    required this.userId,
    required this.location,
  });

  @override
  State<PestReportsSection> createState() => _PestReportsSectionState();
}

class _PestReportsSectionState extends State<PestReportsSection> {
  final _service = PestService();
  StreamSubscription<List<PestReport>>? _subscription;

  List<PestReport>? _reports; // null while the first answer is on its way
  final _seenIds = <String>{};
  String? _error;

  @override
  void initState() {
    super.initState();
    _subscription = _service.reportsIn(widget.location.name).listen(
      _onNewList,
      onError: (Object error) => setState(() => _error = '$error'),
    );
  }

  @override
  void dispose() {
    _subscription?.cancel(); // stop listening when the section disappears
    super.dispose();
  }

  void _onNewList(List<PestReport> reports) {
    // The very first list is "what was already there": no pop-ups for it.
    final isFirstList = _reports == null;
    final fresh = newReportsFromOthers(
      seenIds: _seenIds,
      current: reports,
      myUserId: widget.userId,
    );

    setState(() {
      _reports = reports;
      _seenIds.addAll(reports.map((r) => r.id));
    });

    if (!isFirstList) {
      for (final report in fresh) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 8),
            backgroundColor: Colors.red.shade700,
            content: Text(
              '🐛 New pest report in ${report.region}: '
              '${report.pest} on ${report.crop}',
            ),
          ),
        );
      }
    }
  }

  Future<void> _report() async {
    final messenger = ScaffoldMessenger.of(context);
    final report = await showDialog<PestReport>(
      context: context,
      builder: (context) => _ReportDialog(
        userId: widget.userId,
        location: widget.location,
      ),
    );
    if (report == null) return;

    try {
      await _service.addReport(report);
      messenger.showSnackBar(
        const SnackBar(content: Text('Thank you! Your neighbours can see it.')),
      );
    } catch (error) {
      messenger.showSnackBar(
        SnackBar(content: Text('Could not send the report: $error')),
      );
    }
  }

  Future<void> _delete(PestReport report) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await _service.deleteReport(report.id);
    } catch (error) {
      messenger.showSnackBar(
        SnackBar(content: Text('Could not delete: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final reports = _reports;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Pest reports near ${widget.location.name}',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
          onPressed: _report,
          icon: const Icon(Icons.bug_report),
          label: const Text('Report a pest'),
        ),
        const SizedBox(height: 8),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text('Could not load reports: $_error'),
          )
        else if (reports == null)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (reports.isEmpty)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('No pest reports here yet. Good news!'),
          )
        else
          for (final report in reports)
            _PestCard(
              report: report,
              isMine: report.authorId == widget.userId,
              onDelete: () => _delete(report),
            ),
      ],
    );
  }
}

/// One report in the list. Your own reports get a delete button.
class _PestCard extends StatelessWidget {
  final PestReport report;
  final bool isMine;
  final VoidCallback onDelete;

  const _PestCard({
    required this.report,
    required this.isMine,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final date = report.createdAt;
    final time = TimeOfDay.fromDateTime(date).format(context);

    return Card(
      child: ListTile(
        leading: Icon(Icons.bug_report, color: Colors.red.shade700),
        title: Text('${report.pest} · ${report.crop}'),
        subtitle: Text(
          '${report.note.isEmpty ? '' : '${report.note}\n'}'
          '${report.authorName} · ${date.day}/${date.month} $time',
        ),
        isThreeLine: report.note.isNotEmpty,
        trailing: isMine
            ? IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Delete my report',
                onPressed: onDelete,
              )
            : null,
      ),
    );
  }
}

/// The form for reporting a pest.
class _ReportDialog extends StatefulWidget {
  final String userId;
  final FarmLocation location;

  const _ReportDialog({required this.userId, required this.location});

  @override
  State<_ReportDialog> createState() => _ReportDialogState();
}

class _ReportDialogState extends State<_ReportDialog> {
  String _pest = commonPests.first;
  late final _crop = TextEditingController(text: widget.location.knownFor);
  final _note = TextEditingController();
  final _name = TextEditingController();

  @override
  void dispose() {
    _crop.dispose();
    _note.dispose();
    _name.dispose();
    super.dispose();
  }

  void _send() {
    final name = _name.text.trim();
    Navigator.of(context).pop(
      PestReport(
        authorId: widget.userId,
        authorName: name.isEmpty ? 'Someone' : name,
        pest: _pest,
        crop: _crop.text.trim(),
        note: _note.text.trim(),
        region: widget.location.name,
        createdAt: DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Pest in ${widget.location.name}'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _pest,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Pest'),
              items: [
                for (final pest in commonPests)
                  DropdownMenuItem(value: pest, child: Text(pest)),
              ],
              onChanged: (value) => setState(() => _pest = value ?? _pest),
            ),
            TextField(
              controller: _crop,
              maxLength: 40,
              decoration: const InputDecoration(labelText: 'Crop'),
            ),
            TextField(
              controller: _note,
              maxLength: 200,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'What did you see? (optional)',
                hintText: 'e.g. About 20 per hill, north plot',
              ),
            ),
            TextField(
              controller: _name,
              maxLength: 30,
              decoration: const InputDecoration(
                labelText: 'Your first name (optional)',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _send, child: const Text('Send')),
      ],
    );
  }
}
