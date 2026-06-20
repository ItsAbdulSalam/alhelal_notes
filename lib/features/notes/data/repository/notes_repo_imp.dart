import 'package:notes_app/features/notes/data/datasource/notes_remote_datasource.dart';
import 'package:notes_app/features/notes/data/models/note_model.dart';
import 'package:notes_app/features/notes/domain/entities/note.dart';
import 'package:notes_app/features/notes/domain/repository/notes_repository.dart';

class NotesRepoImp implements NotesRepository {
  final NotesRemoteDataSource remoteDataSource;

  NotesRepoImp({required this.remoteDataSource});

  @override
  Future<List<Note>> getNotes() async {
    return await remoteDataSource.getNotes();
  }

  @override
  Future<void> addNote(Note note) async {
    await remoteDataSource.addNote(
      NoteModel(
        id: note.id,
        title: note.title,
        content: note.content,
        createdAt: note.createdAt,
        
      ),
    );
  }

  @override
  Future<void> deleteNote(String id) async {
    final intId = int.tryParse(id) ?? 0;
    await remoteDataSource.deleteNote(intId);
  }

  @override
  Future<void> updateNote(Note note) async {
    await remoteDataSource.updateNote(
      NoteModel(
        id: note.id,
        title: note.title,
        content: note.content,
        createdAt: note.createdAt,
     
      ),
    );
  }
}
