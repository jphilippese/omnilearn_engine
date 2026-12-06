import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'OmniLearn';

  @override
  String get whoIsLearning => 'Qui apprend aujourd\'hui ?';

  @override
  String get noProfilesYet =>
      'Aucun profil pour l\'instant. Demande à un parent d\'en créer un.';

  @override
  String get parentArea => 'Espace parent';

  @override
  String get enterParentPin => 'Saisis le code PIN parent';

  @override
  String get createParentPin => 'Crée un code PIN parent à 4 chiffres';

  @override
  String get confirmParentPin => 'Confirme le code PIN parent';

  @override
  String get pinMismatch => 'Les codes PIN ne correspondent pas. Recommence.';

  @override
  String get wrongPin => 'Code PIN incorrect';

  @override
  String tooManyAttempts(int seconds) {
    return 'Trop d\'essais. Patiente $seconds s.';
  }

  @override
  String get deleteDigit => 'Effacer le chiffre';

  @override
  String get profiles => 'Profils';

  @override
  String get addProfile => 'Ajouter un profil';

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get deleteProfile => 'Supprimer le profil';

  @override
  String deleteProfileConfirm(String name) {
    return 'Supprimer le profil de $name et toute sa progression ?';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get save => 'Enregistrer';

  @override
  String get displayNameLabel => 'Prénom ou pseudo';

  @override
  String get displayNameHelper => 'Ni nom de famille, ni e-mail.';

  @override
  String get displayNameRequired =>
      'Saisis un prénom ou un pseudo (30 caractères max).';

  @override
  String get avatar => 'Avatar';

  @override
  String get ageBand => 'Tranche d\'âge';

  @override
  String get ageEarly => 'Éveil (3–5 ans)';

  @override
  String get agePrimary => 'Primaire (6–10 ans)';

  @override
  String get ageMiddle => 'Collège (11–14 ans)';

  @override
  String get ageHigh => 'Lycée (15–18 ans)';

  @override
  String get role => 'Rôle';

  @override
  String get roleLearner => 'Apprenant';

  @override
  String get roleTutor => 'Tuteur';

  @override
  String get roleEarly => 'Activités accompagnées';

  @override
  String get tutoredProfiles => 'Profils que ce tuteur peut guider';

  @override
  String get interests => 'Centres d\'intérêt (3 max)';

  @override
  String get interestSpace => 'Espace';

  @override
  String get interestAnimals => 'Animaux';

  @override
  String get interestSport => 'Sport';

  @override
  String get interestMusic => 'Musique';

  @override
  String get interestCooking => 'Cuisine';

  @override
  String get interestBuilding => 'Construction';

  @override
  String get learningLanguage => 'Langue d\'apprentissage';

  @override
  String get parentLanguage => 'Langue du parent';

  @override
  String get decimalSeparator => 'Séparateur décimal';

  @override
  String dailyLimit(int minutes) {
    return 'Limite quotidienne : $minutes min';
  }

  @override
  String get earlyLimitInfo =>
      'Les séances Éveil s\'arrêtent automatiquement après 10 minutes. Aucune réponse n\'est enregistrée.';

  @override
  String get ttsEnabled => 'Lire les consignes à voix haute';

  @override
  String hello(String name) {
    return 'Bonjour $name !';
  }

  @override
  String get learnerHomeSoon => 'Tes activités arrivent bientôt.';

  @override
  String get backToProfiles => 'Retour aux profils';

  @override
  String get lockParentArea => 'Verrouiller l\'espace parent';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageSpanish => 'Español';

  @override
  String get backup => 'Sauvegarde';

  @override
  String get backupInfo =>
      'Les sauvegardes sont chiffrées avec le code PIN parent et restent sur l\'appareil. Copie le fichier .omni par câble USB pour le transférer.';

  @override
  String backupFolder(String path) {
    return 'Dossier : $path';
  }

  @override
  String get backupExport => 'Exporter une sauvegarde';

  @override
  String backupExportDone(String fileName) {
    return 'Sauvegarde enregistrée : $fileName';
  }

  @override
  String get backupRestore => 'Restaurer';

  @override
  String get backupRestoreConfirm =>
      'Remplacer tous les profils et la progression de cet appareil par cette sauvegarde ?';

  @override
  String backupRestoreDone(int count) {
    return '$count profil(s) restauré(s).';
  }

  @override
  String get backupWrongPin => 'Code PIN incorrect ou fichier endommagé.';

  @override
  String get backupInvalidFile =>
      'Ce fichier n\'est pas une sauvegarde OmniLearn valide.';

  @override
  String get backupNoFiles => 'Aucune sauvegarde dans ce dossier.';

  @override
  String get backupEnterBackupPin =>
      'Saisis le code PIN parent de cette sauvegarde';

  @override
  String get fmPromptRepresent =>
      'Découpe la forme en parts égales et colorie cette fraction.';

  @override
  String get fmPromptEquivalent => 'Construis une fraction égale au modèle.';

  @override
  String fmPromptEquivalentParts(int parts) {
    return 'Construis une fraction égale au modèle, en $parts parts égales.';
  }

  @override
  String get fmPromptAdd => 'Construis le résultat de l\'addition.';

  @override
  String fmParts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parts',
      one: '1 part',
    );
    return '$_temp0';
  }

  @override
  String get fmMoreParts => 'Plus de parts';

  @override
  String get fmFewerParts => 'Moins de parts';

  @override
  String get fmOverlay => 'Superposer le modèle';

  @override
  String get fmClear => 'Effacer';

  @override
  String get fmCheck => 'Vérifier';

  @override
  String fmModelSemantics(int shaded, int parts) {
    return '$shaded parts coloriées sur $parts';
  }

  @override
  String get fmCorrect => 'Bravo, c\'est juste !';

  @override
  String get fmEmpty => 'Colorie d\'abord des parts.';

  @override
  String fmWrongDenominator(int parts) {
    return 'La quantité est bonne, mais découpe la forme en $parts parts.';
  }

  @override
  String get fmAddNumDen =>
      'Attention : on n\'additionne pas les dénominateurs ! Découpe d\'abord les deux fractions en parts de même taille, puis compte les parts.';

  @override
  String get fmTooMuch => 'Tu as trop colorié. Compare avec le modèle.';

  @override
  String get fmTooLittle =>
      'Tu n\'as pas assez colorié. Compare avec le modèle.';
}
