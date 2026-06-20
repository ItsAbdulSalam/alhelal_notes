import  '../repository/notes_repository.dart';
import '../entities/note.dart';

class GetNotesUseCase {
  final NotesRepository repository;

  GetNotesUseCase(this.repository);

  Future<List<Note>> call() async {
    return await repository.getNotes();
  }
}