import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @welcomeLogin.
  ///
  /// In id, this message translates to:
  /// **'Selamat datang'**
  String get welcomeLogin;

  /// No description provided for @welcomeLoginSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Masuk untuk melanjutkan'**
  String get welcomeLoginSubtitle;

  /// No description provided for @registerText.
  ///
  /// In id, this message translates to:
  /// **'Belum punya akun? Daftar'**
  String get registerText;

  /// No description provided for @loginButton.
  ///
  /// In id, this message translates to:
  /// **'Masuk'**
  String get loginButton;

  /// No description provided for @createAccount.
  ///
  /// In id, this message translates to:
  /// **'Buat Akun'**
  String get createAccount;

  /// No description provided for @createAccountSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Daftar untuk membuat akun baru'**
  String get createAccountSubtitle;

  /// No description provided for @loginText.
  ///
  /// In id, this message translates to:
  /// **'Sudah punya akun? Masuk'**
  String get loginText;

  /// No description provided for @loginFailed.
  ///
  /// In id, this message translates to:
  /// **'Login Gagal'**
  String get loginFailed;

  /// No description provided for @errorLoginFailed.
  ///
  /// In id, this message translates to:
  /// **'Email atau password tidak valid'**
  String get errorLoginFailed;

  /// No description provided for @nameField.
  ///
  /// In id, this message translates to:
  /// **'Nama'**
  String get nameField;

  /// No description provided for @emailField.
  ///
  /// In id, this message translates to:
  /// **'Email'**
  String get emailField;

  /// No description provided for @passwordField.
  ///
  /// In id, this message translates to:
  /// **'Kata Sandi'**
  String get passwordField;

  /// No description provided for @passwordHint.
  ///
  /// In id, this message translates to:
  /// **'Minimal 8 karakter'**
  String get passwordHint;

  /// No description provided for @createdAt.
  ///
  /// In id, this message translates to:
  /// **'Dibuat pada'**
  String get createdAt;

  /// No description provided for @addStory.
  ///
  /// In id, this message translates to:
  /// **'Bagikan Ceritamu'**
  String get addStory;

  /// No description provided for @addStorySubtitle.
  ///
  /// In id, this message translates to:
  /// **'Bagikan cerita menarikmu dengan orang lain'**
  String get addStorySubtitle;

  /// No description provided for @choosePhoto.
  ///
  /// In id, this message translates to:
  /// **'Pilih Foto'**
  String get choosePhoto;

  /// No description provided for @descriptionField.
  ///
  /// In id, this message translates to:
  /// **'Deskripsi'**
  String get descriptionField;

  /// No description provided for @submitButton.
  ///
  /// In id, this message translates to:
  /// **'Submit Story'**
  String get submitButton;

  /// No description provided for @homeTitle.
  ///
  /// In id, this message translates to:
  /// **'Cerita'**
  String get homeTitle;

  /// No description provided for @loadingStories.
  ///
  /// In id, this message translates to:
  /// **'Memuat cerita...'**
  String get loadingStories;

  /// No description provided for @noStories.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada cerita yet'**
  String get noStories;

  /// No description provided for @errorLoadingStories.
  ///
  /// In id, this message translates to:
  /// **'Gagal memuat cerita'**
  String get errorLoadingStories;

  /// No description provided for @logout.
  ///
  /// In id, this message translates to:
  /// **'Keluar'**
  String get logout;

  /// No description provided for @maps.
  ///
  /// In id, this message translates to:
  /// **'Peta'**
  String get maps;

  /// No description provided for @selectLocation.
  ///
  /// In id, this message translates to:
  /// **'Pilih Lokasi'**
  String get selectLocation;

  /// No description provided for @storyLocation.
  ///
  /// In id, this message translates to:
  /// **'Lokasi Cerita'**
  String get storyLocation;

  /// No description provided for @storyDetail.
  ///
  /// In id, this message translates to:
  /// **'Detail Cerita'**
  String get storyDetail;

  /// No description provided for @back.
  ///
  /// In id, this message translates to:
  /// **'Kembali'**
  String get back;

  /// No description provided for @createdBy.
  ///
  /// In id, this message translates to:
  /// **'Dibuat oleh'**
  String get createdBy;

  /// No description provided for @postedOn.
  ///
  /// In id, this message translates to:
  /// **'Dipost pada'**
  String get postedOn;

  /// No description provided for @tryAgain.
  ///
  /// In id, this message translates to:
  /// **'Coba Lagi'**
  String get tryAgain;

  /// No description provided for @loading.
  ///
  /// In id, this message translates to:
  /// **'Memuat...'**
  String get loading;

  /// No description provided for @noName.
  ///
  /// In id, this message translates to:
  /// **'Anonim'**
  String get noName;

  /// No description provided for @empty.
  ///
  /// In id, this message translates to:
  /// **'Konten kosong'**
  String get empty;

  /// No description provided for @gallery.
  ///
  /// In id, this message translates to:
  /// **'Galeri'**
  String get gallery;

  /// No description provided for @camera.
  ///
  /// In id, this message translates to:
  /// **'Kamera'**
  String get camera;

  /// No description provided for @addStoryFormSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Isi form berikut untuk menambahkan story baru'**
  String get addStoryFormSubtitle;

  /// No description provided for @failedLoadingDetail.
  ///
  /// In id, this message translates to:
  /// **'Gagal memuat detail'**
  String get failedLoadingDetail;

  /// No description provided for @invalidImageFile.
  ///
  /// In id, this message translates to:
  /// **'Harus berupa file gambar yang valid, max size 1MB'**
  String get invalidImageFile;

  /// No description provided for @noInternetConnection.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada koneksi internet. Silakan periksa jaringan Anda.'**
  String get noInternetConnection;

  /// No description provided for @serverError.
  ///
  /// In id, this message translates to:
  /// **'Error server. Silakan coba lagi.'**
  String get serverError;

  /// No description provided for @unknownError.
  ///
  /// In id, this message translates to:
  /// **'Terjadi kesalahan. Silakan coba lagi.'**
  String get unknownError;

  /// No description provided for @tokenNotFound.
  ///
  /// In id, this message translates to:
  /// **'Sesi berakhir. Silakan login kembali.'**
  String get tokenNotFound;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
