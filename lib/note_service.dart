import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'note_model.dart';

class NoteService {
  NoteService._noteService();

  static final NoteService _instance = NoteService._noteService();

  factory NoteService() {
    return _instance;
  }

  List<NoteModel> _notes = [];

  Future<void> saveNoteToPref() async {
    final pref = await SharedPreferences.getInstance();
    List<String> noteStrings = _notes.map((note) {
      Map<String, dynamic> map = {
        'id': note.id,
        'title': note.title,
        'description': note.description,
      };
      return jsonEncode(map);
    }).toList();
    await pref.setStringList("NotesList", noteStrings);
  }

  Future<void> loadNoteToPref() async {
    final pref = await SharedPreferences.getInstance();
    final List<String>? noteStrings = pref.getStringList("NotesList");

    if (noteStrings == null) return;

    _notes = noteStrings.map((noteStr) {
      final map = jsonDecode(noteStr);
      return NoteModel(
        id: map['id'],
        title: map['title'],
        description: map['description'],
      );
    }).toList();
  }

  Future<void> addNote(NoteModel note) async {
    _notes.add(note);
    await saveNoteToPref();
  }

  Future<void> deleteNote(int id) async {
    _notes.removeWhere((n) => n.id == id);
    await saveNoteToPref();
  }
}
