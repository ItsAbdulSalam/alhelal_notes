
import 'package:notes_app/features/notes/domain/repository/auth_repository.dart';

class LogoutUseCase {
  final AuthRepository repository;
  LogoutUseCase(this.repository);

  Future<void> call() async {
    await repository.logout();
  }
}