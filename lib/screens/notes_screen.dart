import 'package:flutter/material.dart';
import 'package:todoapp/db/note_database.dart';


class NoteScreen extends StatefulWidget {
  const NoteScreen({super.key});

  @override
  State<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends State<NoteScreen> {
  final noteController = TextEditingController();
  final notesdb = NotesDatabase(); 

  void addNewNote() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add Note"),
        content: TextField(controller: noteController),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              noteController.clear();
            },
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              final newNote = noteController.text;
              await notesdb.createNotes(newNote);
              if (mounted) {
                Navigator.pop(context);
                noteController.clear();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Note added: $newNote")),
                );
              }
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notes")),
      floatingActionButton: FloatingActionButton(
        onPressed: addNewNote,
        child: const Icon(Icons.add),
      ),
      body: const Center(child: Text("Your notes will appear here.")),
    );
  }
}
