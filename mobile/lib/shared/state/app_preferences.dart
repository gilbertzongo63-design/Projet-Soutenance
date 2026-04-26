import 'package:flutter/material.dart';

enum AppLanguage {
  french(Locale('fr')),
  english(Locale('en'));

  const AppLanguage(this.locale);

  final Locale locale;

  String get label => switch (this) {
        AppLanguage.french => 'Francais',
        AppLanguage.english => 'English',
      };
}

enum AppThemePreference {
  light(ThemeMode.light),
  dark(ThemeMode.dark),
  system(ThemeMode.system);

  const AppThemePreference(this.themeMode);

  final ThemeMode themeMode;

  String get label => switch (this) {
        AppThemePreference.light => 'Clair',
        AppThemePreference.dark => 'Sombre',
        AppThemePreference.system => 'Systeme',
      };
}

class AppPreferencesController extends ChangeNotifier {
  AppLanguage _language = AppLanguage.french;
  AppThemePreference _themePreference = AppThemePreference.light;

  AppLanguage get language => _language;
  AppThemePreference get themePreference => _themePreference;

  Locale get locale => _language.locale;
  ThemeMode get themeMode => _themePreference.themeMode;

  void setLanguage(AppLanguage value) {
    if (_language == value) {
      return;
    }

    _language = value;
    notifyListeners();
  }

  void setThemePreference(AppThemePreference value) {
    if (_themePreference == value) {
      return;
    }

    _themePreference = value;
    notifyListeners();
  }
}
