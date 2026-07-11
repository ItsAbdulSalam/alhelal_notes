import 'package:notes_app/features/notes/data/datasource/auth_remote_datasource.dart';
import 'package:notes_app/features/notes/domain/entities/auth_user.dart';
import 'package:notes_app/features/notes/domain/repository/auth_repository.dart';

class AuthRepoImp implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  AuthRepoImp({required this.remoteDataSource});

  @override
  Future<AppUser> login(String email, String password) async {
    return await remoteDataSource.login(email, password);
  }

  @override
  Future<AppUser> register(String email, String password) async {
    return await remoteDataSource.register(email, password);
  }

  @override
  Future<void> logout() async {
    await remoteDataSource.logout();
  }

  @override
  AppUser? getCurrentUser() {
    return remoteDataSource.getCurrentUser();
  }

  // ← جديد
  @override
  Future<void> resetPassword(String email) async {
    await remoteDataSource.resetPassword(email);
  }

  // ← جديد
  @override
  Future<AppUser> signInWithGoogle() async {
    return await remoteDataSource.signInWithGoogle();
  }
}