import 'package:notes_app/features/notes/domain/entities/auth_user.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

class AuthRemoteDataSource {
  final sb.SupabaseClient _client;
  AuthRemoteDataSource(this._client);

  Future<AppUser> login(String email, String password) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
    final user = response.user;
    if (user == null) throw Exception('Login failed');
    return AppUser(id: user.id, email: user.email ?? '');
  }

  Future<AppUser> register(String email, String password) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
    );
    final user = response.user;
    if (user == null) throw Exception('Registration failed');
    return AppUser(id: user.id, email: user.email ?? '');
  }

  Future<void> logout() async {
    await _client.auth.signOut();
  }

  AppUser? getCurrentUser() {
    final user = _client.auth.currentUser;
    if (user == null) return null;
    return AppUser(id: user.id, email: user.email ?? '');
  }

  // ← جديد: Forgot Password
  Future<void> resetPassword(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }

  // ← جديد: Google Sign In
  Future<AppUser> signInWithGoogle() async {
    await _client.auth.signInWithOAuth(
      sb.OAuthProvider.google,
      redirectTo: 'com.alhelal.notes://login-callback',
    );
    await Future.delayed(const Duration(seconds: 2));
    final user = _client.auth.currentUser;
    if (user == null) throw Exception('Google sign in failed');
    return AppUser(id: user.id, email: user.email ?? '');
  }
}