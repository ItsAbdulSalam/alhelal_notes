import 'package:notes_app/features/notes/domain/repository/notes_repository.dart';

class DeleteNoteUseCase {
  final NotesRepository repository;
  DeleteNoteUseCase(this.repository);

  Future<void> call(String id) async {
    await repository.deleteNote(id);
  }
}