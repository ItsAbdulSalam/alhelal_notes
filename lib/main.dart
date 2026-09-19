import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

// ملفات الترجمة واللغة
import 'l10n/app_localizations.dart';
import 'package:notes_app/features/notes/presentaion/cubit/locale_cubit.dart';

import 'package:notes_app/features/notes/data/datasource/auth_remote_datasource.dart';
import 'package:notes_app/features/notes/data/datasource/profile_remote_datasource.dart';
import 'package:notes_app/features/notes/data/repository/auth_repo_imp.dart';
import 'package:notes_app/features/notes/domain/usecases/get_notes_usecases.dart';
import 'package:notes_app/features/notes/domain/usecases/add_note_usecase.dart';
import 'package:notes_app/features/notes/domain/usecases/delete_note_usecase.dart';
import 'package:notes_app/features/notes/domain/usecases/reset_password_usecase.dart';
import 'package:notes_app/features/notes/domain/usecases/update_note_usecase.dart';
import 'package:notes_app/features/notes/domain/usecases/login_usecase.dart';
import 'package:notes_app/features/notes/domain/usecases/logout_usecase.dart';
import 'package:notes_app/features/notes/domain/usecases/register_usecase.dart';
import 'package:notes_app/features/notes/presentaion/cubit/auth_cubit.dart';
import 'package:notes_app/features/notes/presentaion/cubit/notes_cubit.dart';
import 'package:notes_app/features/notes/presentaion/cubit/profile_cubit.dart';
import 'package:notes_app/features/notes/presentaion/cubit/themecubit.dart';
import 'package:notes_app/features/notes/presentaion/pages/login_page.dart';
import 'package:notes_app/features/notes/presentaion/pages/main_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/di/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ── تحميل الـ API Keys من .env ──────────────────
  await dotenv.load(fileName: "assets/.env");

  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL'] ?? '',
    publishableKey: dotenv.env['SUPABASE_ANON_KEY'] ?? '',
  );

  await di.init(); // تهيئة الـ DI (سجّل SupabaseClient + Notes dependencies)

  final client = di.sl<SupabaseClient>();

  // ── Auth dependencies ───────────────────────────────
  final authDataSource = AuthRemoteDataSource(client);
  final authRepo = AuthRepoImp(remoteDataSource: authDataSource);
  final loginUseCase = LoginUseCase(authRepo);
  final registerUseCase = RegisterUseCase(authRepo);
  final logoutUseCase = LogoutUseCase(authRepo);
  final resetPassword = ResetPasswordUseCase(authRepo);

  // ── Profile dependencies ────────────────────────────
  final profileDataSource = ProfileRemoteDataSource(client);

  final isLoggedIn = client.auth.currentSession != null;

  runApp(
    MyApp(
      loginUseCase: loginUseCase,
      registerUseCase: registerUseCase,
      logoutUseCase: logoutUseCase,
      resetPasswordUseCase: resetPassword,
      profileDataSource: profileDataSource,
      isLoggedIn: isLoggedIn,
    ),
  );
}

class MyApp extends StatelessWidget {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;
  final ProfileRemoteDataSource profileDataSource;
  final bool isLoggedIn;

  const MyApp({
    super.key,
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
    required this.resetPasswordUseCase,
    required this.profileDataSource,
    required this.isLoggedIn,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => NotesCubit(
            di.sl<GetNotesUseCase>(),
            di.sl<AddNoteUseCase>(),
            di.sl<DeleteNoteUseCase>(),
            di.sl<UpdateNoteUseCase>(),
          )..fetchNotes(),
        ),
        BlocProvider(
          create: (_) => AuthCubit(
            loginUseCase: loginUseCase,
            registerUseCase: registerUseCase,
            logoutUseCase: logoutUseCase,
            resetPasswordUseCase: resetPasswordUseCase,
          ),
        ),
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => LocaleCubit()), // ← إضافة الـ LocaleCubit هنا
        BlocProvider(
          create: (_) => ProfileCubit(profileDataSource)..loadAvatar(),
        ),
      ],
      child: BlocBuilder<LocaleCubit, Locale>(
        builder: (context, currentLocale) {
          return BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'Alhelal Notes',

                // ── إعدادات اللغات المربوطة ───────────
                locale: currentLocale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],

                // ── إعدادات الثيم ──────────────────
                themeMode: themeMode,
                theme: ThemeData(
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: const Color(0xFF66BB6A),
                    brightness: Brightness.light,
                  ),
                  useMaterial3: true,
                  scaffoldBackgroundColor: const Color(0xFFF5F5F5),
                ),
                darkTheme: ThemeData(
                  colorScheme: ColorScheme.fromSeed(
                    seedColor: const Color(0xFF66BB6A),
                    brightness: Brightness.dark,
                  ),
                  useMaterial3: true,
                  scaffoldBackgroundColor: const Color(0xFF121212),
                ),
                home: isLoggedIn ? const MainPage() : const LoginPage(),
              );
            },
          );
        },
      ),
    );
  }
}