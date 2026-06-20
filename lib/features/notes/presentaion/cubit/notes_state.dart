import 'package:notes_app/features/notes/domain/entities/note.dart';

class NotesState {}

class NotesInitial extends NotesState {}

class NotesLoading extends NotesState {}

class NotesLoaded extends NotesState {
  final List<Note> notes;
  NotesLoaded(this.notes);
}

class NotesError extends NotesState {
  final String message;
  NotesError(this.message);
}

class NoteAdded extends NotesState {
  final Note note;
  NoteAdded(this.note);
}

class NoteDeleted extends NotesState {
  
}