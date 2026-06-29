import 'package:flutter/material.dart';
import '../data/note_model.dart';
import '../di/service_locator.dart';
import '../repository/note_repository.dart';

class NoteProvider extends ChangeNotifier {
  final NoteRepository _repository = getIt<NoteRepository>();
  List<Note> _notes = [];
  bool _isLoading = false;

  List<Note> get notes => _notes;
  bool get isLoading => _isLoading;

  Future<void> fetchNotes() async {
    _isLoading = true;
    notifyListeners(); // Notify UI to show a loading indicator
    try {
      _notes = await _repository.getNotes();
    } catch (e) {
      debugPrint("Database Error: $e");
      // Optionally handle the error UI-side
    } finally {
      _isLoading = false;
      notifyListeners(); // Always stops loading indicator
    }
  }

  Future<void> addNote(Note note) async {
    await _repository.insertNote(note);
    await fetchNotes(); // Refresh the list
  }

  Future<void> updateNote(Note note) async {
    await _repository.updateNote(note);
    await fetchNotes(); // Refresh the list
  }

  Future<void> deleteNote(int id) async {
    await _repository.deleteNote(id);
    await fetchNotes(); // Refresh the list
  }
}
