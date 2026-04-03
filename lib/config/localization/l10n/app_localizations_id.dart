// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get welcomeLogin => 'Selamat datang';

  @override
  String get welcomeLoginSubtitle => 'Masuk untuk melanjutkan';

  @override
  String get registerText => 'Belum punya akun? Daftar';

  @override
  String get loginButton => 'Masuk';

  @override
  String get createAccount => 'Buat Akun';

  @override
  String get createAccountSubtitle => 'Daftar untuk membuat akun baru';

  @override
  String get loginText => 'Sudah punya akun? Masuk';

  @override
  String get loginFailed => 'Login Gagal';

  @override
  String get errorLoginFailed => 'Email atau password tidak valid';

  @override
  String get nameField => 'Nama';

  @override
  String get emailField => 'Email';

  @override
  String get passwordField => 'Kata Sandi';

  @override
  String get passwordHint => 'Minimal 8 karakter';

  @override
  String get createdAt => 'Dibuat pada';

  @override
  String get addStory => 'Bagikan Ceritamu';

  @override
  String get addStorySubtitle => 'Bagikan cerita menarikmu dengan orang lain';

  @override
  String get choosePhoto => 'Pilih Foto';

  @override
  String get descriptionField => 'Deskripsi';

  @override
  String get submitButton => 'Submit Story';

  @override
  String get homeTitle => 'Cerita';

  @override
  String get loadingStories => 'Memuat cerita...';

  @override
  String get noStories => 'Tidak ada cerita yet';

  @override
  String get errorLoadingStories => 'Gagal memuat cerita';

  @override
  String get logout => 'Keluar';

  @override
  String get maps => 'Peta';

  @override
  String get selectLocation => 'Pilih Lokasi';

  @override
  String get storyLocation => 'Lokasi Cerita';

  @override
  String get storyDetail => 'Detail Cerita';

  @override
  String get back => 'Kembali';

  @override
  String get createdBy => 'Dibuat oleh';

  @override
  String get postedOn => 'Dipost pada';

  @override
  String get tryAgain => 'Coba Lagi';

  @override
  String get loading => 'Memuat...';

  @override
  String get noName => 'Anonim';

  @override
  String get empty => 'Konten kosong';

  @override
  String get gallery => 'Galeri';

  @override
  String get camera => 'Kamera';

  @override
  String get addStoryFormSubtitle =>
      'Isi form berikut untuk menambahkan story baru';

  @override
  String get failedLoadingDetail => 'Gagal memuat detail';

  @override
  String get invalidImageFile =>
      'Harus berupa file gambar yang valid, max size 1MB';

  @override
  String get noInternetConnection =>
      'Tidak ada koneksi internet. Silakan periksa jaringan Anda.';

  @override
  String get serverError => 'Error server. Silakan coba lagi.';

  @override
  String get unknownError => 'Terjadi kesalahan. Silakan coba lagi.';

  @override
  String get tokenNotFound => 'Sesi berakhir. Silakan login kembali.';
}
