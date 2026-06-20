import 'package:bloc/bloc.dart';

import 'package:notes_app/features/notes/domain/usecases/login_usecase.dart';
import 'package:notes_app/features/notes/domain/usecases/logout_usecase.dart';
import 'package:notes_app/features/notes/domain/usecases/register_usecase.dart';
import 'package:notes_app/features/notes/presentaion/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;

  AuthCubit({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
  }) : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await loginUseCase(email, password);
      emit(AuthAuthenticated(user));
    } catch (e) {
      emit(AuthError(_parseError(e.toString())));
    }
  }

  Future<void> register(String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await registerUseCase(email, password);
      emit(AuthAuthenticated(user));
    } catch (e) {
      emit(AuthError(_parseError(e.toString())));
    }
  }

  Future<void> logout() async {
    await logoutUseCase();
    emit(AuthUnauthenticated());
  }

  // تحويل رسائل Supabase لرسائل مفهومة للمستخدم
  String _parseError(String error) {
    if (error.contains('Invalid login credentials') ||
        error.contains('invalid_credentials')) {
      return 'Incorrect email or password';
    } else if (error.contains('User already registered') ||
        error.contains('already registered')) {
      return 'This email is already registered';
    } else if (error.contains('Password should be at least')) {
      return 'Password must be at least 6 characters';
    } else if (error.contains('Email not confirmed') ||
        error.contains('email_not_confirmed')) {
      return 'Please confirm your email first';
    } else if (error.contains('network') || error.contains('SocketException')) {
      return 'No internet connection';
    }
    // مؤقتاً لمعرفة الخطأ الحقيقي
    return 'Error: $error';
  }
}
