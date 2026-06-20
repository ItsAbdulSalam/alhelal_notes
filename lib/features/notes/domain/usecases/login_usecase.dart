
import 'package:notes_app/features/notes/domain/entities/auth_user.dart';
import 'package:notes_app/features/notes/domain/repository/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;
  LoginUseCase(this.repository);

  Future<AppUser> call(String email, String password) async {
    return await repository.login(email, password);
  }
}