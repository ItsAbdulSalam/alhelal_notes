import 'package:get_it/get_it.dart';

// ignore: unused_import
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core_injection.dart';
import 'notes_injection.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await initCore(); // await initAuth();
  await initNotes(); //await initAuth();
}
