import 'dart:convert';
import 'dart:developer';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

class NotesService {
  static const String _notesKey = 'notes';

  // Get all notes
  Future<List<Note>> getNotes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final notesJson = prefs.getStringList(_notesKey) ?? [];
      
      return notesJson
          .map((noteStr) => Note.fromJson(json.decode(noteStr)))
          .toList();
    } catch (e) {
      log('Error loading notes: $e');
      return [];
    }
  }

  // Save a note
  Future<void> saveNote(Note note) async {
    try {
      final notes = await getNotes();
      final existingIndex = notes.indexWhere((n) => n.id == note.id);
      
      if (existingIndex != -1) {
        notes[existingIndex] = note;
      } else {
        notes.add(note);
      }
      
      await _saveNotes(notes);
    } catch (e) {
      log('Error saving note: $e');
    }
  }

  // Delete a note
  Future<void> deleteNote(String noteId) async {
    try {
      final notes = await getNotes();
      notes.removeWhere((note) => note.id == noteId);
      await _saveNotes(notes);
    } catch (e) {
      log('Error deleting note: $e');
    }
  }

  // Private method to save notes list
  Future<void> _saveNotes(List<Note> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final notesJson = notes
        .map((note) => json.encode(note.toJson()))
        .toList();
    
    await prefs.setStringList(_notesKey, notesJson);
  }

  // Search notes
  Future<List<Note>> searchNotes(String query) async {
    final notes = await getNotes();
    if (query.isEmpty) return notes;
    
    return notes
        .where((note) =>
            note.title.toLowerCase().contains(query.toLowerCase()) ||
            note.content.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}