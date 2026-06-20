
import 'package:notes_app/features/notes/domain/entities/auth_user.dart';

abstract class AuthRepository {
  Future<AppUser> login(String email, String password);
  Future<AppUser> register(String email, String password);
  Future<void> logout();
  AppUser? getCurrentUser();
}