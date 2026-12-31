import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/note_storage.dart';
import 'edit_note_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final _storage = NoteStorage();
  List<Note> _notes = [];
  String _query = '';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final notes = await _storage.load();
    if (!mounted) return;
    setState(() {
      _notes = notes;
      _loading = false;
    });
  }

  void _change(VoidCallback action) {
    setState(action);
    _storage.save(_notes);
  }

  List<Note> get _visible {
    final query = _query.toLowerCase();
    final list = _notes
        .where((n) =>
            n.title.toLowerCase().contains(query) ||
            n.body.toLowerCase().contains(query))
        .toList();
    list.sort((a, b) {
      if (a.isPinned != b.isPinned) return a.isPinned ? -1 : 1;
      return b.updatedAt.compareTo(a.updatedAt);
    });
    return list;
  }

  Future<void> _edit([Note? note]) async {
    final result = await Navigator.push<Note>(
      context,
      MaterialPageRoute(builder: (_) => EditNoteScreen(note: note)),
    );
    if (result == null) return;
    _change(() {
      _notes.removeWhere((n) => n.id == result.id);
      _notes.add(result);
    });
  }

  void _replace(Note updated) {
    _change(() {
      _notes[_notes.indexWhere((n) => n.id == updated.id)] = updated;
    });
  }

  Widget _tile(Note note) {
    final date = note.updatedAt;
    return Card(
      child: ListTile(
        onTap: () => _edit(note),
        leading: Checkbox(
          value: note.isDone,
          onChanged: (v) => _replace(note.copyWith(isDone: v)),
        ),
        title: Text(
          note.title,
          style: TextStyle(
            decoration: note.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          '${note.body}\n${date.day}/${date.month}/${date.year} '
          '${date.hour}:${date.minute.toString().padLeft(2, '0')}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                  note.isPinned ? Icons.push_pin : Icons.push_pin_outlined),
              onPressed: () =>
                  _replace(note.copyWith(isPinned: !note.isPinned)),
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => _change(
                  () => _notes.removeWhere((n) => n.id == note.id)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _visible;
    return Scaffold(
      appBar: AppBar(title: const Text('My Notes')),
      floatingActionButton: _loading
          ? null
          : FloatingActionButton(
              onPressed: () => _edit(),
              child: const Icon(Icons.add),
            ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: TextField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.search),
                          hintText: 'Search notes',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (v) => setState(() => _query = v),
                      ),
                    ),
                    Expanded(
                      child: items.isEmpty
                          ? const Center(child: Text('No notes to show'))
                          : ListView(
                              padding:
                                  const EdgeInsets.fromLTRB(16, 0, 16, 88),
                              children: [for (final n in items) _tile(n)],
                            ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}