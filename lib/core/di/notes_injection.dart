import 'package:notes_app/core/di/injection_container.dart';
import 'package:notes_app/features/notes/data/datasource/notes_remote_datasource.dart';
import 'package:notes_app/features/notes/data/repository/notes_repo_imp.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/notes/domain/usecases/get_notes_usecases.dart';
import '../../features/notes/domain/usecases/add_note_usecase.dart';
import '../../features/notes/domain/usecases/delete_note_usecase.dart'; 
import '../../features/notes/domain/usecases/update_note_usecase.dart';
import '../../features/notes/presentaion/cubit/notes_cubit.dart';
import 'package:notes_app/features/notes/domain/repository/notes_repository.dart';


Future<void> initNotes() async {
  // ── Repository ───────────────────────────────
  sl.registerLazySingleton<NotesRemoteDataSource>(
    () => NotesRemoteDataSource(sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<NotesRepository>(
    () => NotesRepoImp(remoteDataSource: sl()),
  );

  // ── UseCases ───────────────────────────────
  sl.registerLazySingleton<GetNotesUseCase>(
    () => GetNotesUseCase(sl()),
  );
  sl.registerLazySingleton<AddNoteUseCase>(
    () => AddNoteUseCase(sl()),
  );
  sl.registerLazySingleton<DeleteNoteUseCase>(
    () => DeleteNoteUseCase(sl()),
  );
  sl.registerLazySingleton<UpdateNoteUseCase>(
    () => UpdateNoteUseCase(sl()),
  );

  // ── Cubit ───────────────────────────────
   sl.registerFactory<NotesCubit>(
    () => NotesCubit(
      sl<GetNotesUseCase>(),
      sl<AddNoteUseCase>(),
      sl<DeleteNoteUseCase>(),
      sl<UpdateNoteUseCase>(),
    ),
  );
}