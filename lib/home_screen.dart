import 'package:flutter/material.dart';
import 'package:to_do_app/note_service.dart';

import 'add_note.dart';
import 'note_model.dart';
import 'note_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  final NoteService noteService = NoteService();

  @override
  void initState() {
    super.initState();
    noteService.saveNoteToPref().then((_) {
      setState(() {});
    });
  }

  void _addNote() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AddNoteDialogue(
          onSave: (note) {
            setState(() {
              _notes.add(note);
            });
          },
        );
      },
    );
  }

  final List<NoteModel> _notes = [];

  void _showNote(String title, String desc) {
    setState(() {
      showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text(title),
              content: Text(desc),
              actions: [
                TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text("Close"))
              ],
            );
          });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "TODO APP",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple[200],
      ),
      body: ListView.builder(
        itemCount: _notes.length,
        itemBuilder: (context, index) {
          final note = _notes[index];
          return NoteTile(
            note: note,
            onDelete: () async {
              await noteService.deleteNote(note.id);
              setState(() {});
            },
            onView: () => _showNote(note.title, note.description),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNote,
        child: const Icon(Icons.add),
      ),
    );
  }
}
