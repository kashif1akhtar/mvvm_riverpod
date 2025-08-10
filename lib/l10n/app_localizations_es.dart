// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get login => 'Iniciar sesión';

  @override
  String get signUp => 'Registrarse';

  @override
  String get username => 'Nombre de usuario';

  @override
  String get password => 'Contraseña';

  @override
  String get signUpPrompt => '¿No tienes una cuenta? Regístrate';

  @override
  String get loginPrompt => '¿Ya tienes una cuenta? Inicia sesión';

  @override
  String get counterTitle => 'Contador';

  @override
  String get count => 'Conteo';

  @override
  String get error => 'Error';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get english => 'Inglés';

  @override
  String get spanish => 'Español';
}
