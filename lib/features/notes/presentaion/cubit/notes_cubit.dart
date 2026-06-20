import 'package:bloc/bloc.dart';
import 'package:notes_app/features/notes/domain/entities/note.dart';
import 'package:notes_app/features/notes/domain/usecases/add_note_usecase.dart';
import 'package:notes_app/features/notes/domain/usecases/delete_note_usecase.dart';
import 'package:notes_app/features/notes/domain/usecases/get_notes_usecases.dart';
import 'package:notes_app/features/notes/domain/usecases/update_note_usecase.dart';
import 'package:notes_app/features/notes/presentaion/cubit/notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  final GetNotesUseCase getNotesUseCase;
  final AddNoteUseCase addNoteUseCase;
  final DeleteNoteUseCase deleteNoteUseCase;
  final UpdateNoteUseCase updateNoteUseCase;

  NotesCubit(
    this.getNotesUseCase,
    this.addNoteUseCase,
    this.deleteNoteUseCase,
    this.updateNoteUseCase,
  ) : super(NotesInitial());

  Future<void> fetchNotes() async {
    emit(NotesLoading());
    try {
      final notes = await getNotesUseCase();
      emit(NotesLoaded(notes));
    } catch (e) {
      emit(NotesError(_parseError(e.toString())));
    }
  }

  Future<void> addNote(String title, String content) async {
    try {
      await addNoteUseCase(
        Note(
          id: '',
          title: title,
          content: content,
          createdAt: DateTime.now(),
        ),
      );
      await fetchNotes();
    } catch (e) {
      emit(NotesError(_parseError(e.toString())));
    }
  }

  Future<void> deleteNote(String id) async {
    try {
      await deleteNoteUseCase(id);
      await fetchNotes();
    } catch (e) {
      emit(NotesError(_parseError(e.toString())));
    }
  }

  Future<void> updateNote(String id, String title, String content) async {
    try {
      await updateNoteUseCase(
        Note(
          id: id,
          title: title,
          content: content,
          createdAt: DateTime.now(),
        ),
      );
      await fetchNotes();
    } catch (e) {
      emit(NotesError(_parseError(e.toString())));
    }
  }

  Future<void> clearAllNotes() async {
    final currentState = state;
    if (currentState is! NotesLoaded || currentState.notes.isEmpty) return;

    emit(NotesLoading());
    try {
      for (final note in currentState.notes) {
        await deleteNoteUseCase(note.id);
      }
      emit(NotesLoaded([]));
    } catch (e) {
      emit(NotesError(_parseError(e.toString())));
    }
  }

  String _parseError(String error) {
    if (error.contains('not authenticated') || error.contains('JWT')) {
      return 'Session expired. Please sign in again.';
    } else if (error.contains('network') || error.contains('SocketException')) {
      return 'No internet connection.';
    } else if (error.contains('permission') || error.contains('policy')) {
      return 'You don\'t have permission to do this.';
    }
    return 'Something went wrong. Please try again.';
  }
}