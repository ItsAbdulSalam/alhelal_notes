import 'package:notes_app/core/di/injection_container.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


Future<void> initCore() async {
   sl.registerLazySingleton<SupabaseClient>(
    () => Supabase.instance.client,
  );
}