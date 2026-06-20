
import 'package:notes_app/features/notes/domain/entities/auth_user.dart';
import 'package:notes_app/features/notes/domain/repository/auth_repository.dart' show AuthRepository;

class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase(this.repository);

  Future<AppUser> call(String email, String password) async {
    return await repository.register(email, password);
  }
}