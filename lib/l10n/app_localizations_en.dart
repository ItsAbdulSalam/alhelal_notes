// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Alhelal Notes';

  @override
  String get welcomeBack => 'Welcome back!';

  @override
  String get signInSubtitle => 'Sign in to access your notes';

  @override
  String get emailLabel => 'EMAIL';

  @override
  String get passwordLabel => 'PASSWORD';

  @override
  String get signInButton => 'Sign In';

  @override
  String get forgotPassword => 'Forgot your password?';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get signUp => 'Sign Up';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get goodEvening => 'Good evening';

  @override
  String get searchNotes => 'Search notes...';

  @override
  String get allNotes => 'ALL NOTES';

  @override
  String get notesTab => 'Notes';

  @override
  String get searchTab => 'Search';

  @override
  String get settingsTab => 'Settings';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get language => 'Language';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get clearAllNotes => 'Clear All Notes';

  @override
  String get clearNotesSubtitle => 'Permanently delete all notes';

  @override
  String get about => 'About';

  @override
  String get rateApp => 'Rate the App';

  @override
  String get signOut => 'Sign Out';

  @override
  String get addNoteTitle => 'Add Note';

  @override
  String get editNoteTitle => 'Edit Note';

  @override
  String get noteTitleHint => 'Title';

  @override
  String get noteContentHint => 'Write your note here...';

  @override
  String get saveNoteButton => 'Save Note';

  @override
  String get searchPlaceholder => 'Start typing to search...';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get deleteAll => 'Delete All';

  @override
  String get signOutConfirmMessage => 'Are you sure you want to sign out?';

  @override
  String get clearAllNotesConfirmMessage =>
      'This will permanently delete all your notes. This action cannot be undone.';

  @override
  String get allNotesDeleted => 'All notes deleted';

  @override
  String get rateExperience => 'How would you rate your experience?';

  @override
  String get rateSubmit => 'Submit';

  @override
  String get rateThanks => 'Thanks for your rating! ⭐';

  @override
  String get aboutAppDescription =>
      'A clean and fast notes app built with Flutter & Supabase.';

  @override
  String get noResults => 'No results for';

  @override
  String get resultsLabel => 'RESULTS';

  @override
  String get deleteNoteTitle => 'Delete Note';

  @override
  String get deleteNoteConfirm => 'Are you sure you want to delete this note?';

  @override
  String get noteDeleted => 'Note deleted successfully';

  @override
  String get noteUpdated => 'Note updated successfully';

  @override
  String get createdOn => 'Created';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get edited => 'Edited';

  @override
  String get save => 'Save';

  @override
  String get contentLabel => 'Content';

  @override
  String get fillAllFields => 'Please fill in all fields';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String get myNotes => 'My Notes';

  @override
  String get noNotesYet => 'No notes yet';

  @override
  String get tapToCreate => 'Tap + to create your first note';

  @override
  String get listening => 'Listening...';

  @override
  String get micPermissionDenied => 'Microphone permission denied';

  @override
  String get createAccount => 'Create account';

  @override
  String get startOrganizingSubtitle => 'Start organizing your notes today';

  @override
  String get confirmPasswordLabel => 'CONFIRM PASSWORD';

  @override
  String get atLeast6Chars => 'At least 6 characters';

  @override
  String get reEnterPassword => 'Re-enter your password';

  @override
  String get termsNotice =>
      'By creating an account, you agree to our Terms of Service and Privacy Policy';

  @override
  String get forgotPasswordSubtitle =>
      'Enter your email and we\'ll send you a reset link';

  @override
  String get sendResetLink => 'Send Reset Link';

  @override
  String get emailHint => 'your@email.com';

  @override
  String get alreadyHaveAccount => 'Already have an account? Sign In';

  @override
  String get orDivider => 'or';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get checkYourEmail => 'Check your email';

  @override
  String weSentResetLink(Object email) {
    return 'We sent a password reset link to\n$email';
  }

  @override
  String get backToSignIn => 'Back to Sign In';

  @override
  String get enterYourEmail => 'Please enter your email';
}
