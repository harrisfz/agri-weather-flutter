// ---------------------------------------------------------------------------
// field_notes_section.dart  -  MY FARM DIARY
//
// The bottom part of the home screen. It shows:
//   - a button to write a note about what you see in the field
//   - a live list of your own notes, read from Firebase
//
// FutureBuilder (home_screen.dart) waits for ONE answer: the weather.
// StreamBuilder (below) keeps listening and redraws for EVERY new answer:
// save a note and it appears in the list by itself.
// ---------------------------------------------------------------------------

import 'package:flutter/material.dart';

import '../models/farm_location.dart';
import '../models/field_note.dart';
import '../models/weather.dart';
import '../services/analytics_service.dart';
import '../services/notes_service.dart';

class FieldNotesSection extends StatefulWidget {
  final String userId;
  final FarmLocation location;
  final Weather weather;

  const FieldNotesSection({
    super.key,
    required this.userId,
    required this.location,
    required this.weather,
  });

  @override
  State<FieldNotesSection> createState() => _FieldNotesSectionState();
}

class _FieldNotesSectionState extends State<FieldNotesSection> {
  final _service = NotesService();

  // We start listening ONCE, when this part of the screen appears.
  late final Stream<List<FieldNote>> _notes =
      _service.latestNotes(widget.userId);

  Future<void> _writeNote() async {
    final messenger = ScaffoldMessenger.of(context);

    // Show a small form. It gives back the finished note, or null if the
    // user pressed Cancel.
    final note = await showDialog<FieldNote>(
      context: context,
      builder: (context) => _NoteDialog(
        location: widget.location,
        weather: widget.weather,
      ),
    );
    if (note == null) return;

    try {
      await _service.addNote(widget.userId, note);
      AnalyticsService.noteSaved(note.location);
      messenger.showSnackBar(const SnackBar(content: Text('Note saved.')));
    } catch (error) {
      messenger.showSnackBar(
        SnackBar(content: Text('Could not save the note: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('My field notes', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: _writeNote,
          icon: const Icon(Icons.edit_note),
          label: const Text('Write a note'),
        ),
        const SizedBox(height: 8),
        StreamBuilder<List<FieldNote>>(
          stream: _notes,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Could not load notes: ${snapshot.error}'),
              );
            }
            if (!snapshot.hasData) {
              return const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            final notes = snapshot.data!;
            if (notes.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Text('No notes yet. Write your first one!'),
              );
            }
            return Column(
              children: [for (final note in notes) _NoteCard(note: note)],
            );
          },
        ),
      ],
    );
  }
}

/// One note in the list.
class _NoteCard extends StatelessWidget {
  final FieldNote note;

  const _NoteCard({required this.note});

  @override
  Widget build(BuildContext context) {
    final date = note.createdAt;
    final time = TimeOfDay.fromDateTime(date).format(context);

    return Card(
      child: ListTile(
        leading: const Icon(Icons.eco),
        title: Text(note.message),
        subtitle: Text(
          '${note.location} · ${date.day}/${date.month} $time',
        ),
        // TRY IT: also show note.temperature or note.rainChance here.
      ),
    );
  }
}

/// The small form for writing a note.
class _NoteDialog extends StatefulWidget {
  final FarmLocation location;
  final Weather weather;

  const _NoteDialog({required this.location, required this.weather});

  @override
  State<_NoteDialog> createState() => _NoteDialogState();
}

class _NoteDialogState extends State<_NoteDialog> {
  final _message = TextEditingController();

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  void _save() {
    final message = _message.text.trim();
    if (message.isEmpty) return;

    Navigator.of(context).pop(
      FieldNote(
        location: widget.location.name,
        message: message,
        // The weather at this moment is saved together with the note.
        temperature: widget.weather.temperature,
        rainChance: widget.weather.today.rainChance,
        createdAt: DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Note from ${widget.location.name}'),
      content: TextField(
        controller: _message,
        autofocus: true,
        maxLength: 200,
        maxLines: 3,
        decoration: const InputDecoration(
          labelText: 'What do you see?',
          hintText: 'e.g. Brown planthoppers on the rice',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}
