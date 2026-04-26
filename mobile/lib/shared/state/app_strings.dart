import 'package:flutter/widgets.dart';

import 'app_preferences.dart';
import 'app_scope.dart';

class AppStrings {
  const AppStrings._(this.currentLanguage);

  final AppLanguage currentLanguage;

  static AppStrings of(BuildContext context) {
    return AppStrings._(AppScope.of(context).preferencesController.language);
  }

  String get dashboard => _t(fr: 'Dashboard', en: 'Dashboard');
  String get scanner => _t(fr: 'Scanner', en: 'Scanner');
  String get upcycle => _t(fr: 'Upcycle', en: 'Upcycle');
  String get points => _t(fr: 'Points', en: 'Points');
  String get impact => _t(fr: 'Impact', en: 'Impact');
  String get history => _t(fr: 'Mes Scans', en: 'My Scans');
  String get settings => _t(fr: 'Parametres', en: 'Settings');
  String get language => _t(fr: 'Langue', en: 'Language');
  String get theme => _t(fr: 'Theme', en: 'Theme');
  String get account => _t(fr: 'Compte', en: 'Account');
  String get preferences => _t(fr: 'Preferences', en: 'Preferences');
  String get saveChanges => _t(fr: 'Enregistrer les modifications', en: 'Save changes');
  String get settingsSaved => _t(fr: 'Parametres enregistres localement.', en: 'Settings saved locally.');
  String get homeGreeting => _t(fr: 'Bonjour', en: 'Hello');
  String get recentActivity => _t(fr: 'Activite recente', en: 'Recent Activity');
  String get viewAll => _t(fr: 'Voir tout', en: 'View All');
  String get scanRecyclable => _t(fr: 'Scanner un dechet', en: 'Scan Recyclable');
  String get scanSubtitle => _t(fr: 'Identification intelligente d objet', en: 'AI-powered item identification');
  String get pushNotifications => _t(fr: 'Notifications push', en: 'Push notifications');
  String get pushNotificationsSubtitle => _t(fr: 'Recevoir les alertes de tri et rappels quotidiens.', en: 'Receive sorting alerts and daily reminders.');
  String get soundEffects => _t(fr: 'Effets sonores', en: 'Sound effects');
  String get soundEffectsSubtitle => _t(fr: 'Activer les retours sonores pendant le scan.', en: 'Enable sound feedback during scanning.');
  String get weeklyDigest => _t(fr: 'Resume hebdomadaire', en: 'Weekly digest');
  String get weeklyDigestSubtitle => _t(fr: 'Recevoir un bilan de votre impact ecologique.', en: 'Receive a summary of your environmental impact.');
  String get nearbyCenters => _t(fr: 'Centres proches', en: 'Nearby centers');
  String get nearbyCentersSubtitle => _t(fr: 'Utiliser la position pour suggerer les points de collecte.', en: 'Use location to suggest nearby collection points.');
  String get privacy => _t(fr: 'Confidentialite', en: 'Privacy');
  String get security => _t(fr: 'Securite', en: 'Security');

  String _t({
    required String fr,
    required String en,
  }) {
    return currentLanguage == AppLanguage.english ? en : fr;
  }
}
