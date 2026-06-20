import 'package:notes_app/features/notes/data/models/note_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NotesRemoteDataSource {
  final SupabaseClient _client;
  NotesRemoteDataSource(this._client);

  String get _userId => _client.auth.currentUser!.id;

  Future<List<NoteModel>> getNotes() async {
    final response = await _client
        .from('notes')
        .select()
        .eq('user_id', _userId)
        .order('created_at', ascending: false);
    return response.map<NoteModel>((e) => NoteModel.fromJson(e)).toList();
  }

  Future<void> addNote(NoteModel note) async {
    await _client.from('notes').insert({
      'title': note.title,
      'content': note.content,
      'user_id': _userId,
    });
  }

  Future<void> deleteNote(int id) async {
    await _client.from('notes').delete().eq('id', id);
  }

  Future<void> updateNote(NoteModel note) async {
    await _client
        .from('notes')
        .update({'title': note.title, 'content': note.content})
        .eq('id', int.parse(note.id));
  }
}
