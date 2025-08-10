// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get login => 'Login';

  @override
  String get signUp => 'Sign Up';

  @override
  String get username => 'Username';

  @override
  String get password => 'Password';

  @override
  String get signUpPrompt => 'Don\'t have an account? Sign Up';

  @override
  String get loginPrompt => 'Already have an account? Login';

  @override
  String get counterTitle => 'Counter';

  @override
  String get count => 'Count';

  @override
  String get error => 'Error';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Spanish';
}
