import '../models/note_model.dart';
import '../services/firebase_service.dart';

class NotesRepository {
  final FirebaseService _service = FirebaseService();

  Stream<List<NoteModel>> getNotes() => _service.getNotes();
  Future<void> add(NoteModel note) => _service.addNote(note);
  Future<void> update(NoteModel note) => _service.updateNote(note);
  Future<void> delete(String id) => _service.deleteNote(id);
}
