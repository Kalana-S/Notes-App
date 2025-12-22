import 'package:flutter/material.dart';
import '../models/note.dart';
import '../db/database_helper.dart';
import 'update_note_screen.dart';

class NoteDetailScreen extends StatelessWidget {
  final Note note;

  const NoteDetailScreen({super.key, required this.note});

  Future<void> _updateNote(BuildContext context) async {
    final updatedNote = await Navigator.push<Note>(
      context,
      MaterialPageRoute(builder: (_) => UpdateNoteScreen(note: note)),
    );

    if (updatedNote != null) {
      await DatabaseHelper.instance.updateNote(updatedNote);
      Navigator.pop(context, true);
    }
  }

  Color _getCategoryTextColor(BuildContext context) {
    return Theme.of(context).colorScheme.primary;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(note.title, style: textTheme.titleLarge),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _updateNote(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              note.title,
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
            ),

            Text(
              "Created: ${note.createdTime}",
              style: textTheme.bodySmall?.copyWith(color: colorScheme.outline),
            ),

            Divider(
              height: 30,
              thickness: 1,
              color: colorScheme.outline.withOpacity(0.4),
            ),

            const SizedBox(height: 10),

            Text(
              note.content ?? "",
              style: textTheme.bodyLarge?.copyWith(height: 1.6),
            ),

            const SizedBox(height: 22),

            if (note.category != null)
              Text(
                "Category: ${note.category!}",
                style: textTheme.bodyMedium?.copyWith(
                  color: _getCategoryTextColor(context),
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
