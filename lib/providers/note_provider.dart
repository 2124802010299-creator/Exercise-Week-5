import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/week5s.dart';

class NoteProvider extends ChangeNotifier {
  List<Week5s> _notes = [];

  List<Week5s> get notes => _notes;

  Future<void> loadNotes() async {
    _notes = await DatabaseHelper.instance.readAll();
    print('🔄 Provider loaded ${_notes.length} notes. Notifying UI.'); // LOG
    notifyListeners();
  }

  Future<void> addNote(Week5s note) async {
    await DatabaseHelper.instance.create(note);
    await loadNotes();
  }

  Future<void> updateNote(Week5s note) async {
    final updatedNote = note.copyWith(updatedAt: DateTime.now());
    await DatabaseHelper.instance.update(updatedNote);
    await loadNotes();
  }

  Future<void> deleteNote(int id) async {
    await DatabaseHelper.instance.delete(id);
    await loadNotes();
  }
}
