import 'package:notes_app/features/notes/domain/entities/auth_user.dart';
import 'package:notes_app/features/notes/domain/repository/auth_repository.dart';

class GoogleSignInUseCase {
  final AuthRepository repository;
  GoogleSignInUseCase(this.repository);

  Future<AppUser> call() async {
    return await repository.signInWithGoogle();
  }
}