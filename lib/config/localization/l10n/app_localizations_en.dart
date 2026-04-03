// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get welcomeLogin => 'Welcome';

  @override
  String get welcomeLoginSubtitle => 'Sign in to continue';

  @override
  String get registerText => 'Don\'t have an account? Register';

  @override
  String get loginButton => 'Sign In';

  @override
  String get createAccount => 'Create Account';

  @override
  String get createAccountSubtitle => 'Register to create a new account';

  @override
  String get loginText => 'Already have an account? Sign In';

  @override
  String get loginFailed => 'Login Failed';

  @override
  String get errorLoginFailed => 'Invalid email or password';

  @override
  String get nameField => 'Name';

  @override
  String get emailField => 'Email';

  @override
  String get passwordField => 'Password';

  @override
  String get passwordHint => 'Minimum 8 characters';

  @override
  String get createdAt => 'Created at';

  @override
  String get addStory => 'Share Your Story';

  @override
  String get addStorySubtitle => 'Share an interesting story with others';

  @override
  String get choosePhoto => 'Choose Photo';

  @override
  String get descriptionField => 'Description';

  @override
  String get submitButton => 'Submit Story';

  @override
  String get homeTitle => 'Stories';

  @override
  String get loadingStories => 'Loading stories...';

  @override
  String get noStories => 'No stories yet';

  @override
  String get errorLoadingStories => 'Error loading stories';

  @override
  String get logout => 'Logout';

  @override
  String get maps => 'Maps';

  @override
  String get selectLocation => 'Select Location';

  @override
  String get storyLocation => 'Story Location';

  @override
  String get storyDetail => 'Story Details';

  @override
  String get back => 'Back';

  @override
  String get createdBy => 'Created by';

  @override
  String get postedOn => 'Posted on';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get loading => 'Loading...';

  @override
  String get noName => 'Anonymous';

  @override
  String get empty => 'Empty content';

  @override
  String get gallery => 'Gallery';

  @override
  String get camera => 'Camera';

  @override
  String get addStoryFormSubtitle => 'Fill the form below to add a new story';

  @override
  String get failedLoadingDetail => 'Failed to load detail';

  @override
  String get invalidImageFile => 'Must be a valid image file, max size 1MB';

  @override
  String get noInternetConnection =>
      'No internet connection. Please check your network.';

  @override
  String get serverError => 'Server error. Please try again.';

  @override
  String get unknownError => 'Something went wrong. Please try again.';

  @override
  String get tokenNotFound => 'Session expired. Please login again.';
}
