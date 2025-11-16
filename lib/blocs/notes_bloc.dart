import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/note_model.dart';
import '../repositories/notes_repository.dart';

sealed class NotesEvent {}
class LoadNotes extends NotesEvent {}
class AddNote extends NotesEvent {
  final String title;
  final String content;
  AddNote(this.title, this.content);
}
class UpdateNote extends NotesEvent {
  final NoteModel note;
  UpdateNote(this.note);
}
class DeleteNote extends NotesEvent {
  final String id;
  DeleteNote(this.id);
}

sealed class NotesState {}
class NotesInitial extends NotesState {}
class NotesLoading extends NotesState {}
class NotesLoaded extends NotesState {
  final List<NoteModel> notes;
  NotesLoaded(this.notes);
}
class NotesError extends NotesState {
  final String message;
  NotesError(this.message);
}

class NotesBloc extends Bloc<NotesEvent, NotesState> {
  final NotesRepository _repo;
  NotesBloc(this._repo) : super(NotesInitial()) {
    on<LoadNotes>((event, emit) {
      emit(NotesLoading());
      _repo.getNotes().listen((notes) {
        emit(NotesLoaded(notes));
      });
    });

    on<AddNote>((event, emit) async {
      await _repo.add(NoteModel(
        id: '',
        title: event.title,
        content: event.content,
        createdAt: DateTime.now(),
      ));
    });

    on<UpdateNote>((event, emit) async => _repo.update(event.note));
    on<DeleteNote>((event, emit) async => _repo.delete(event.id));
  }
}
