import 'package:get_it/get_it.dart';
import 'package:notes_app/features/notes/domain/repository/notes_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:notes_app/features/notes/data/datasource/notes_remote_datasource.dart';
import 'package:notes_app/features/notes/data/repository/notes_repo_imp.dart';
import '../../features/notes/domain/usecases/get_notes_usecases.dart';
import '../../features/notes/domain/usecases/add_note_usecase.dart';
import '../../features/notes/domain/usecases/delete_note_usecase.dart'; 
import '../../features/notes/domain/usecases/update_note_usecase.dart';
import '../../features/notes/presentaion/cubit/notes_cubit.dart';



final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton<SupabaseClient>(
    () => Supabase.instance.client,
  ); //supabase client
  sl.registerLazySingleton<NotesRemoteDataSource>(
    () => NotesRemoteDataSource(sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<NotesRepository>(
    () => NotesRepoImp(remoteDataSource: sl<NotesRemoteDataSource>()),
  );

  sl.registerLazySingleton<GetNotesUseCase>(
    () => GetNotesUseCase(sl<NotesRepository>()),
  );
 
  sl.registerLazySingleton<AddNoteUseCase>(
    () => AddNoteUseCase(sl<NotesRepository>()),
  );
  sl.registerLazySingleton<DeleteNoteUseCase>(
    () => DeleteNoteUseCase(sl<NotesRepository>()),
  );
  sl.registerLazySingleton<UpdateNoteUseCase>(
    () => UpdateNoteUseCase(sl<NotesRepository>()),
  );

  sl.registerFactory<NotesCubit>(
    () => NotesCubit(
      sl<GetNotesUseCase>(),
      sl<AddNoteUseCase>(),
      sl<DeleteNoteUseCase>(),
      sl<UpdateNoteUseCase>(),
    ),
  );



}
