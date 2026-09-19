// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Alhelal Notlar';

  @override
  String get welcomeBack => 'Tekrar hoş geldiniz!';

  @override
  String get signInSubtitle => 'Notlarınıza erişmek için giriş yapın';

  @override
  String get emailLabel => 'E-POSTA';

  @override
  String get passwordLabel => 'ŞİFRE';

  @override
  String get signInButton => 'Giriş Yap';

  @override
  String get forgotPassword => 'Şifrenizi mi unuttunuz?';

  @override
  String get dontHaveAccount => 'Hesabınız yok mu?';

  @override
  String get signUp => 'Kayıt Ol';

  @override
  String get goodMorning => 'Günaydın';

  @override
  String get goodEvening => 'İyi akşamlar';

  @override
  String get searchNotes => 'Notlarda ara...';

  @override
  String get allNotes => 'TÜM NOTLAR';

  @override
  String get notesTab => 'Notlar';

  @override
  String get searchTab => 'Ara';

  @override
  String get settingsTab => 'Ayarlar';

  @override
  String get darkMode => 'Karanlık Mod';

  @override
  String get language => 'Dil';

  @override
  String get selectLanguage => 'Dil Seçin';

  @override
  String get clearAllNotes => 'Tüm Notları Temizle';

  @override
  String get clearNotesSubtitle => 'Tüm notları kalıcı olarak sil';

  @override
  String get about => 'Hakkında';

  @override
  String get rateApp => 'Uygulamayı Değerlendir';

  @override
  String get signOut => 'Çıkış Yap';

  @override
  String get addNoteTitle => 'Not Ekle';

  @override
  String get editNoteTitle => 'Notu Düzenle';

  @override
  String get noteTitleHint => 'Başlık';

  @override
  String get noteContentHint => 'Notunuzu buraya yazın...';

  @override
  String get saveNoteButton => 'Notu Kaydet';

  @override
  String get searchPlaceholder => 'Aramak için yazmaya başlayın...';

  @override
  String get cancel => 'İptal';

  @override
  String get delete => 'Sil';

  @override
  String get deleteAll => 'Tümünü Sil';

  @override
  String get signOutConfirmMessage =>
      'Çıkış yapmak istediğinizden emin misiniz?';

  @override
  String get clearAllNotesConfirmMessage =>
      'Bu işlem tüm notlarınızı kalıcı olarak silecektir. Bu işlem geri alınamaz.';

  @override
  String get allNotesDeleted => 'Tüm notlar silindi';

  @override
  String get rateExperience => 'Deneyiminizi nasıl değerlendirirsiniz?';

  @override
  String get rateSubmit => 'Gönder';

  @override
  String get rateThanks => 'Değerlendirmeniz için teşekkürler! ⭐';

  @override
  String get aboutAppDescription =>
      'Flutter ve Supabase ile geliştirilmiş hızlı ve sade bir not uygulaması.';

  @override
  String get noResults => 'Sonuç bulunamadı:';

  @override
  String get resultsLabel => 'SONUÇLAR';

  @override
  String get deleteNoteTitle => 'Notu Sil';

  @override
  String get deleteNoteConfirm => 'Bu notu silmek istediğinizden emin misiniz?';

  @override
  String get noteDeleted => 'Not başarıyla silindi';

  @override
  String get noteUpdated => 'Not başarıyla güncellendi';

  @override
  String get createdOn => 'Oluşturulma';

  @override
  String get today => 'Bugün';

  @override
  String get yesterday => 'Dün';

  @override
  String get edited => 'Düzenlendi';

  @override
  String get save => 'Kaydet';

  @override
  String get contentLabel => 'İçerik';

  @override
  String get fillAllFields => 'Lütfen tüm alanları doldurun';

  @override
  String get goodAfternoon => 'Tünaydın';

  @override
  String get myNotes => 'Notlarım';

  @override
  String get noNotesYet => 'Henüz not yok';

  @override
  String get tapToCreate => 'İlk notunuzu oluşturmak için + düğmesine dokunun';

  @override
  String get listening => 'Dinleniyor...';

  @override
  String get micPermissionDenied => 'Mikrofon izni reddedildi';

  @override
  String get createAccount => 'Hesap Oluştur';

  @override
  String get startOrganizingSubtitle =>
      'Notlarınızı bugün düzenlemeye başlayın';

  @override
  String get confirmPasswordLabel => 'ŞİFREYİ ONAYLA';

  @override
  String get atLeast6Chars => 'En az 6 karakter';

  @override
  String get reEnterPassword => 'Şifrenizi tekrar girin';

  @override
  String get termsNotice =>
      'Hesap oluşturarak Hizmet Şartlarımızı ve Gizlilik Politikamızı kabul etmiş olursunuz';

  @override
  String get forgotPasswordSubtitle =>
      'E-postanızı girin, size bir sıfırlama bağlantısı gönderelim';

  @override
  String get sendResetLink => 'Sıfırlama Bağlantısı Gönder';

  @override
  String get emailHint => 'your@email.com';

  @override
  String get alreadyHaveAccount => 'Zaten bir hesabınız var mı? Giriş Yap';

  @override
  String get orDivider => 'veya';

  @override
  String get passwordsDoNotMatch => 'Şifreler eşleşmiyor';

  @override
  String get checkYourEmail => 'E-postanızı kontrol edin';

  @override
  String weSentResetLink(Object email) {
    return 'Şifre sıfırlama bağlantısını şu adrese gönderdik:\n$email';
  }

  @override
  String get backToSignIn => 'Giriş Yap\'a Dön';

  @override
  String get enterYourEmail => 'Lütfen e-postanızı girin';
}
