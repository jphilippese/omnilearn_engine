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

  @override
  String get kpBackspace => 'Effacer';

  @override
  String get kpClear => 'Tout effacer';

  @override
  String get kpFraction => 'Barre de fraction';

  @override
  String get kpSign => 'Changer le signe';

  @override
  String get kpDecimal => 'Virgule décimale';

  @override
  String ssPrompt(String variable) {
    return 'Trouve $variable, une étape à la fois.';
  }

  @override
  String ssStepLabel(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get ssChooseOperation =>
      'Construis l\'opération à appliquer aux deux membres :';

  @override
  String get ssOperatorAdd => 'Ajouter';

  @override
  String get ssOperatorSubtract => 'Soustraire';

  @override
  String get ssOperatorMultiply => 'Multiplier';

  @override
  String get ssOperatorDivide => 'Diviser';

  @override
  String get ssApply => 'Appliquer aux deux membres';

  @override
  String ssAppliedOperation(String operation) {
    return 'Deux membres : $operation';
  }

  @override
  String get ssComputeResult => 'Calcule le nouveau membre de droite :';

  @override
  String get ssCheck => 'Vérifier';

  @override
  String get ssHint => 'Indice';

  @override
  String ssHintLevel(int level, int max) {
    return 'Indice $level/$max';
  }

  @override
  String ssHintOp1(String variable) {
    return 'Regarde ce qu\'on fait subir à $variable. Quelle opération l\'annule ?';
  }

  @override
  String ssHintOp2(String term) {
    return 'Pour annuler « $term », utilise l\'opération réciproque.';
  }

  @override
  String ssHintOp3(String operation) {
    return 'Applique « $operation » aux deux membres.';
  }

  @override
  String get ssHintRes1 => 'Applique la même opération au membre de droite.';

  @override
  String ssHintRes2(String expression) {
    return 'Calcule $expression.';
  }

  @override
  String ssHintRes3(String expression, String result) {
    return '$expression = $result';
  }

  @override
  String get ssFbOperationAccepted =>
      'Bon choix ! Calcule maintenant le résultat.';

  @override
  String get ssFbStepCompleted => 'Juste ! Passons à l\'étape suivante.';

  @override
  String ssFbSolved(String solution) {
    return 'Résolu : $solution';
  }

  @override
  String get ssFbIncomplete => 'Complète le bloc avant de vérifier.';

  @override
  String get ssFbInverse =>
      'Cela refait l\'opération au lieu de l\'annuler. Utilise l\'opération réciproque.';

  @override
  String get ssFbWrongOperand =>
      'Le type d\'opération est bon, vérifie le nombre.';

  @override
  String ssFbNotStrategic(String variable) {
    return 'C\'est permis, mais cela n\'isole pas encore $variable. Que faut-il annuler d\'abord ?';
  }

  @override
  String get ssFbZero =>
      'On ne peut pas multiplier ni diviser les deux membres par 0.';

  @override
  String get ssFbOneSide =>
      'Ce que tu fais à un membre, fais-le aussi à l\'autre !';

  @override
  String ssFbDivideAsSubtract(String variable) {
    return 'Le nombre multiplie $variable : divise par ce nombre, ne le soustrais pas.';
  }

  @override
  String get ssFbWrongResult => 'Vérifie ton calcul.';

  @override
  String daPrompt(String start, String target) {
    return 'Convertis $start en $target : fais glisser les facteurs de conversion dans la chaîne.';
  }

  @override
  String daSigFigsRequired(int count) {
    return 'Donne le résultat avec $count chiffres significatifs.';
  }

  @override
  String get daDropHere => 'Dépose un facteur ici';

  @override
  String daRemainingUnits(String units) {
    return 'Unités restantes : $units';
  }

  @override
  String get daTray => 'Facteurs de conversion';

  @override
  String get daTapToAdd => 'Touche pour ajouter à la chaîne';

  @override
  String get daFlip => 'Retourner le facteur';

  @override
  String get daRemove => 'Retirer le facteur';

  @override
  String get daCheckUnits => 'Vérifier les unités';

  @override
  String get daComputeValue =>
      'Les unités sont bonnes. Calcule maintenant la valeur :';

  @override
  String get daEditChain => 'Modifier la chaîne';

  @override
  String get daFbInverted =>
      'Ce facteur est à l\'envers : ses unités ne se simplifient pas. Retourne-le !';

  @override
  String get daFbUnrelated =>
      'Ce facteur ne simplifie aucune unité. Est-il utile ici ?';

  @override
  String get daFbEmpty => 'Ajoute au moins un facteur de conversion.';

  @override
  String daFbUnitsMismatch(String target) {
    return 'Les unités restantes ne sont pas encore $target. Quelle unité reste à simplifier ?';
  }

  @override
  String get daFbUnitsOk => 'Bravo, les unités se simplifient correctement !';

  @override
  String get daFbWrongValue =>
      'La valeur n\'est pas juste. Multiplie les numérateurs, puis divise par les dénominateurs.';

  @override
  String daFbWrongSigFigs(int count) {
    return 'Bonne valeur, mais arrondis-la à $count chiffres significatifs.';
  }

  @override
  String get daFbCorrect => 'Excellent ! Conversion réussie.';

  @override
  String sessionWarmUpTitle(int position, int total) {
    return 'Échauffement $position/$total';
  }

  @override
  String sessionPracticeTitle(int position, int total) {
    return 'Activité $position/$total';
  }

  @override
  String get sessionNext => 'Suivant';

  @override
  String get sessionFinish => 'Terminer';

  @override
  String get sessionDone => 'Séance terminée ! Beau travail.';

  @override
  String get sessionBackHome => 'Retour à mon accueil';

  @override
  String get sessionTimeUp =>
      'Le temps d\'écran du jour est écoulé. Ta progression est enregistrée : à demain !';

  @override
  String get sessionWarmUpExpired =>
      'Les 60 secondes de cette révision sont écoulées. On la reverra bientôt.';

  @override
  String get sessionLoadError => 'Cette activité ne peut pas être ouverte.';

  @override
  String get homeResume => 'Reprendre là où j\'en étais';

  @override
  String homeWarmUp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Échauffement : $count révisions express',
      one: 'Échauffement : 1 révision express',
    );
    return '$_temp0';
  }

  @override
  String homeTimeLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Encore $minutes minutes aujourd\'hui',
      one: 'Encore 1 minute aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get homeTimeUp =>
      'Le temps d\'écran est terminé pour aujourd\'hui. À demain !';

  @override
  String get homePath => 'Mon parcours';

  @override
  String homeMastery(int percent) {
    return 'Maîtrise : $percent %';
  }

  @override
  String homeRecommendedFirst(String concepts) {
    return 'Conseillé avant : $concepts';
  }

  @override
  String get readAloud => 'Écouter';

  @override
  String get readAloudUnavailable =>
      'Aucune voix hors-ligne n\'est installée pour cette langue sur cet appareil.';

  @override
  String get tutorGuideSection => 'Guider un plus jeune';

  @override
  String tutorGuideOne(String name) {
    return 'Guider $name';
  }

  @override
  String get tutorNoTutees =>
      'Aucun apprenant ne t\'est encore confié. Demande à un parent.';

  @override
  String tutorSessionBanner(String name) {
    return 'Séance accompagnée : $name manipule, tu guides.';
  }

  @override
  String get tutorPanel => 'Notes du tuteur';

  @override
  String tutorExpectedAnswer(String answer) {
    return 'Réponse attendue : $answer';
  }

  @override
  String tutorExpectedStep(String step) {
    return 'Geste attendu : $step';
  }

  @override
  String get tutorNoError =>
      'Aucune erreur type détectée pour l\'instant. Laisse-le essayer avant d\'aider.';

  @override
  String tutorDetectedError(String description) {
    return 'Erreur détectée : $description';
  }

  @override
  String tutorAsk(String question) {
    return 'Demande : $question';
  }

  @override
  String get tutorHints => 'Indices à donner un par un :';

  @override
  String tutorTuteeTimeUp(String name) {
    return '$name a utilisé son temps d\'écran du jour.';
  }

  @override
  String get earlyActivities => 'Jouons ensemble';

  @override
  String get earlyWithAdult => 'À faire avec un adulte à côté.';

  @override
  String get earlyCount => 'Compter';

  @override
  String get earlyCompare => 'Comparer';

  @override
  String get earlySort => 'Trier';

  @override
  String get earlyCountPrompt => 'Combien y en a-t-il ? Compte avec ton doigt.';

  @override
  String get earlyCompareMore =>
      'Où y en a-t-il le plus ? Touche le groupe, ou dis autant.';

  @override
  String get earlyCompareFewer =>
      'Où y en a-t-il le moins ? Touche le groupe, ou dis autant.';

  @override
  String get earlySame => 'Autant !';

  @override
  String get earlySortSize =>
      'Range les petits dans le petit panier et les gros dans le grand panier.';

  @override
  String get earlySortColor =>
      'Range les rouges dans le panier rouge et les bleus dans le panier bleu.';

  @override
  String get earlySortPickFirst => 'Touche d\'abord un objet, puis un panier.';

  @override
  String get earlyBasketSmall => 'Petits';

  @override
  String get earlyBasketBig => 'Gros';

  @override
  String get earlyBasketRed => 'Rouges';

  @override
  String get earlyBasketBlue => 'Bleus';

  @override
  String get earlyWellDone => 'Bravo !';

  @override
  String get earlyTryAgain => 'Presque ! Essaie encore.';

  @override
  String get earlyAgain => 'Encore !';

  @override
  String get earlySessionOver =>
      'C\'est fini pour aujourd\'hui. Bravo d\'avoir joué !';

  @override
  String sessionPlacementTitle(int position, int total) {
    return 'Par où commencer ? $position/$total';
  }

  @override
  String get assessmentNoHints =>
      'Petit test : pas d\'indice, fais de ton mieux !';

  @override
  String get assessmentRecall => 'T\'en souviens-tu encore ? Pas d\'indice.';

  @override
  String get assessmentSkip => 'Passer à la suite';

  @override
  String get homePlacement =>
      'Commence par un petit test pour trouver ton niveau';

  @override
  String get homePlacementSkipInfo =>
      'Tu peux aussi choisir directement un thème ci-dessous.';

  @override
  String get progressOpen => 'Voir la progression';

  @override
  String progressTitle(String name) {
    return 'Progression de $name';
  }

  @override
  String get progressLocalOnly => 'Calculé sur cet appareil uniquement.';

  @override
  String progressScreenTime(int minutes) {
    return 'Temps d\'écran des 7 derniers jours : $minutes min';
  }

  @override
  String get progressMastery => 'Maîtrise le long du parcours';

  @override
  String progressMasteryDetail(int procedural, int conceptual) {
    return 'Procédurale $procedural % · Conceptuelle $conceptual %';
  }

  @override
  String get progressMisconceptions => 'Erreurs types les plus fréquentes';

  @override
  String progressMisconceptionCount(int count) {
    return '$count fois';
  }

  @override
  String progressRemediation(String concept) {
    return 'À revoir : $concept';
  }

  @override
  String get progressNoMisconception =>
      'Aucune erreur type détectée pour l\'instant.';

  @override
  String get progressTests => 'Tests avant / après';

  @override
  String progressTestRow(String pre, String post, String gain) {
    return 'Avant $pre · Après $post · Gain $gain';
  }

  @override
  String get progressMastered => 'Maîtrise confirmée';

  @override
  String progressTutored(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count réponses',
      one: '1 réponse',
    );
    return 'Séances accompagnées : $_temp0, $minutes min';
  }

  @override
  String get progressEarly =>
      'Les activités Éveil n\'enregistrent aucune donnée : rien à afficher ici.';

  @override
  String get progressNoData => 'Pas encore d\'activité.';

  @override
  String fxPromptRebuild(String target, String name) {
    return 'Construis la formule de $target ($name).';
  }

  @override
  String fxPromptIsolate(String target) {
    return 'Isole $target dans la formule donnée.';
  }

  @override
  String get fxGiven => 'Formule donnée :';

  @override
  String get fxTop => 'En haut (numérateur)';

  @override
  String get fxBottom => 'En bas (dénominateur)';

  @override
  String get fxEmptySide => 'Rien pour l\'instant';

  @override
  String get fxTiles => 'Grandeurs';

  @override
  String fxAddTop(String symbol) {
    return 'Mettre $symbol en haut';
  }

  @override
  String fxAddBottom(String symbol) {
    return 'Mettre $symbol en bas';
  }

  @override
  String get fxPower => 'Changer la puissance';

  @override
  String get fxMove => 'Changer de côté';

  @override
  String get fxRemove => 'Retirer';

  @override
  String get fxCheck => 'Vérifier';

  @override
  String fxHint1(String target) {
    return 'Quand $target augmente, quelles grandeurs augmentent avec lui ? Elles vont en haut.';
  }

  @override
  String fxHint2(String top) {
    return 'En haut : $top.';
  }

  @override
  String fxHint3(String formula) {
    return 'La formule est $formula.';
  }

  @override
  String get fxEmpty => 'Place d\'abord des grandeurs.';

  @override
  String get fxInverted =>
      'C\'est à l\'envers : ce qui est en haut devrait être en bas.';

  @override
  String get fxMissing => 'Il manque une grandeur.';

  @override
  String get fxExtra => 'Une grandeur est en trop.';

  @override
  String get fxWrongPlacement =>
      'Bonnes grandeurs, mais l\'une est mal placée ou a la mauvaise puissance.';

  @override
  String fxCorrect(String formula) {
    return 'Bravo ! $formula';
  }

  @override
  String get dbPrompt => 'Équilibre l\'équation : ajuste les coefficients.';

  @override
  String get dbReactants => 'Réactifs';

  @override
  String get dbProducts => 'Produits';

  @override
  String dbIncrease(String formula) {
    return 'Plus de $formula';
  }

  @override
  String dbDecrease(String formula) {
    return 'Moins de $formula';
  }

  @override
  String dbSubscriptLabel(int n, String formula) {
    return 'indice $n dans $formula';
  }

  @override
  String get dbAtomCount => 'Décompte des atomes';

  @override
  String get dbLeft => 'Gauche';

  @override
  String get dbRight => 'Droite';

  @override
  String dbElementRow(String element, int left, int right) {
    return '$element : $left à gauche, $right à droite';
  }

  @override
  String get dbBalanceTilted => 'La balance penche.';

  @override
  String get dbBalanceLevel => 'La balance est à l\'équilibre.';

  @override
  String get dbCheck => 'Vérifier';

  @override
  String get dbUnbalanced =>
      'Pas encore équilibrée : regarde les lignes en rouge.';

  @override
  String get dbNotLowest =>
      'Équilibrée, mais tous les coefficients peuvent être divisés par un même nombre.';

  @override
  String get dbChangeSubscript =>
      'Les petits chiffres font partie de la substance : les changer en fait une autre. Change plutôt le coefficient devant.';

  @override
  String dbCorrect(String equation) {
    return 'Équilibrée ! $equation';
  }

  @override
  String get dbHint1 =>
      'Compte chaque élément des deux côtés. Commence par l\'élément présent dans le moins de substances.';

  @override
  String dbHint2(String element, int left, int right) {
    return 'Regarde $element : $left à gauche, $right à droite.';
  }

  @override
  String get dbHint2Done =>
      'Chaque élément est équilibré : les coefficients peuvent-ils être plus petits ?';

  @override
  String dbHint3(String coefficients) {
    return 'Les coefficients sont $coefficients.';
  }

  @override
  String get reviewPreview => 'Aperçu relecteur';

  @override
  String get reviewPreviewNotice =>
      'Version de développement uniquement : chaque item, relu ou non, peut être joué ici. Rien n\'est enregistré.';

  @override
  String get reviewFounderChecked => 'vérifié par le fondateur';

  @override
  String get reviewExpertReviewed => 'relu par un enseignant';

  @override
  String get reviewDraft => 'brouillon';

  @override
  String reviewExpected(String answer) {
    return 'Réponse attendue : $answer';
  }

  @override
  String get reviewContentLanguage => 'Langue du contenu';

  @override
  String get reviewRestart => 'Recommencer';

  @override
  String reviewSource(String license, String source) {
    return 'Licence $license · $source';
  }

  @override
  String reviewAttempt(String result) {
    return 'Dernière réponse : $result';
  }

  @override
  String get reviewCorrect => 'juste';

  @override
  String get reviewWrong => 'fausse';

  @override
  String reviewLoadError(String error) {
    return 'Cet item ne peut pas être chargé : $error';
  }

  @override
  String get fmShadeMore => 'Colorier une part de plus';

  @override
  String get fmShadeLess => 'Retirer une part coloriée';

  @override
  String fmShaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parts coloriées',
      one: '1 part coloriée',
      zero: 'Aucune part coloriée',
    );
    return '$_temp0';
  }

  @override
  String earlyObjectLabel(String size, String color, String shape) {
    return '$shape, couleur $color, taille $size';
  }

  @override
  String get earlySmall => 'petite';

  @override
  String get earlyBig => 'grande';

  @override
  String get earlyRed => 'rouge';

  @override
  String get earlyBlue => 'bleue';

  @override
  String get earlyApple => 'Pomme';

  @override
  String get earlyStar => 'Étoile';

  @override
  String get earlyBlock => 'Cube';

  @override
  String get earlyLeftGroup => 'Groupe de gauche';

  @override
  String get earlyRightGroup => 'Groupe de droite';

  @override
  String get earlyCountObjects => 'Objets à compter';

  @override
  String get clubTitle => 'Club Famille';

  @override
  String get clubChallengeTitle => 'Défi familial de la semaine';

  @override
  String clubChallengeProgress(int progress, int goal) {
    return '$progress / $goal activités réussies ensemble';
  }

  @override
  String get clubChallengeReached => 'Défi réussi — bravo à toute la famille !';

  @override
  String get clubWallTitle => 'Exploits de la famille';

  @override
  String get clubWallEmpty => 'Les exploits apparaîtront ici.';

  @override
  String clubMastered(String name, String concept) {
    return '$name maîtrise $concept';
  }

  @override
  String clubPostTest(String name, String concept) {
    return '$name a réussi le test « $concept »';
  }

  @override
  String clubStreak(String name, int days) {
    return '$name : série de $days jours';
  }

  @override
  String get clubFamilyGoal =>
      'Toute la famille a atteint le défi de la semaine';

  @override
  String clubStreakBadge(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours d\'affilée',
      one: '1 jour d\'affilée',
      zero: 'Pas encore de série',
    );
    return '$_temp0';
  }

  @override
  String get clubSendKudos => 'Envoyer un kudos';

  @override
  String clubKudosTo(String name) {
    return 'Kudos pour $name';
  }

  @override
  String get clubKudosFrom => 'Qui l\'envoie ?';

  @override
  String get clubKudosPick => 'Choisis un encouragement';

  @override
  String clubKudosSent(String name) {
    return 'Kudos envoyé à $name !';
  }

  @override
  String get kudosWellDone => 'Bravo !';

  @override
  String get kudosKeepGoing => 'Continue comme ça !';

  @override
  String get kudosProudOfYou => 'Quelle fierté !';

  @override
  String get kudosGreatTeamwork => 'Super travail d\'équipe !';

  @override
  String get kudosNiceStreak => 'Quelle régularité !';

  @override
  String get kudosYouCanDoIt => 'Tu vas y arriver !';

  @override
  String get kudosReceivedTitle => 'Des kudos pour toi';

  @override
  String kudosReceivedFrom(String name, String message) {
    return '$name : $message';
  }

  @override
  String get kudosThanks => 'Merci !';

  @override
  String get parentWeeklyGoal => 'Défi familial hebdomadaire';

  @override
  String parentWeeklyGoalValue(int goal) {
    return '$goal activités';
  }

  @override
  String get parentGoalLess => 'Baisser l\'objectif';

  @override
  String get parentGoalMore => 'Augmenter l\'objectif';

  @override
  String get lessonTitle => 'Comprendre le concept';

  @override
  String get lessonKeyIdea => 'L\'idée clé';

  @override
  String get lessonAnalogy => 'Pour imaginer';

  @override
  String get lessonWorkedExample => 'Exemple résolu';

  @override
  String get lessonPitfall => 'Piège à éviter';

  @override
  String lessonStepLabel(int number) {
    return 'Étape $number';
  }

  @override
  String get lessonRevealStep => 'Voir l\'étape suivante';

  @override
  String get lessonNextCard => 'Suivant';

  @override
  String get lessonPreviousCard => 'Retour';

  @override
  String lessonCardProgress(int current, int total) {
    return 'Carte $current sur $total';
  }

  @override
  String get lessonStartPractice => 'Passer à la pratique';

  @override
  String get lessonBackToExercise => 'Reprendre l\'exercice';

  @override
  String get lessonWrongWay => 'À ne pas faire';

  @override
  String get lessonRightWay => 'À faire plutôt';

  @override
  String get lessonUnavailable => 'Pas encore de leçon pour ce concept.';

  @override
  String get lessonOpen => 'Leçon';

  @override
  String get lessonReview => 'Revoir la leçon';

  @override
  String get ageAdult => 'Université / Adulte';

  @override
  String get onboardingTitle => 'Bienvenue dans OmniLearn';

  @override
  String get onboardingSubtitle => 'Comment cet appareil sera-t-il utilisé ?';

  @override
  String get modeFamilyTitle => 'Mode Famille';

  @override
  String get modeFamilyInfo =>
      'Un parent crée un code PIN à 4 chiffres, puis les profils des enfants.';

  @override
  String get modeSoloTitle => 'Apprenant autonome (13+ / université)';

  @override
  String get modeSoloInfo =>
      'Crée ton profil et commence tout de suite. Aucun PIN requis : tu pourras en ajouter un plus tard dans les Réglages.';

  @override
  String get modeClassTitle => 'Tuteur / Salle de classe';

  @override
  String get modeClassInfo =>
      'Crée ton profil de tuteur, puis ajoute et suis tes apprentis. Code PIN facultatif.';

  @override
  String get modeFamilyShort => 'Famille';

  @override
  String get modeSoloShort => 'Autonome';

  @override
  String get modeClassShort => 'Classe';

  @override
  String get onboardingChangeLater =>
      'Le mode pourra être changé plus tard dans les Réglages.';

  @override
  String get soloSetupTitle => 'Ton profil';

  @override
  String get tutorSetupTitle => 'Ton profil de tuteur';

  @override
  String get setupBand13to14 => '13–14 ans';

  @override
  String get setupBand15to18 => '15–18 ans';

  @override
  String get setupStart => 'C\'est parti';

  @override
  String get settings => 'Réglages';

  @override
  String get usageMode => 'Mode d\'utilisation';

  @override
  String get pinProtectTitle => 'Protéger par un code PIN';

  @override
  String get pinProtectInfo =>
      'Sans code PIN, toute personne qui utilise l\'appareil peut ouvrir les Réglages. Le PIN sert aussi à chiffrer les sauvegardes.';

  @override
  String get pinProtectAction => 'Créer un code PIN';

  @override
  String get pinProtectDone => 'Les Réglages sont protégés par un code PIN.';

  @override
  String get backupNeedsPin =>
      'Crée d\'abord un code PIN dans les Réglages : il chiffre la sauvegarde.';

  @override
  String get classEnterPin => 'Saisis le code PIN pour ouvrir la classe';

  @override
  String get classTitle => 'Ma Classe';

  @override
  String get classGoalTitle => 'Objectif de classe de la semaine';

  @override
  String classGoalProgress(int done, int goal) {
    return '$done / $goal activités réussies ensemble';
  }

  @override
  String get classGoalReached => 'Objectif de classe atteint !';

  @override
  String get classAddApprentice => 'Ajouter un apprenti';

  @override
  String get classAssignAll => 'À travailler : toute la classe';

  @override
  String get classNoApprentices =>
      'Aucun apprenti pour l\'instant. Ajoute le premier avec le bouton ci-dessus.';

  @override
  String classLevel(String band, String concept) {
    return '$band · En cours : $concept';
  }

  @override
  String classLevelDone(String band) {
    return '$band · Parcours terminé';
  }

  @override
  String classMastery(int pct) {
    return 'Maîtrise globale : $pct %';
  }

  @override
  String classStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Série : $days jours',
      one: 'Série : 1 jour',
      zero: 'Pas encore de série',
    );
    return '$_temp0';
  }

  @override
  String get classLastNever => 'Aucune séance pour l\'instant';

  @override
  String get classLastToday => 'Dernière séance : aujourd\'hui';

  @override
  String get classLastYesterday => 'Dernière séance : hier';

  @override
  String classLastDaysAgo(int days) {
    return 'Dernière séance : il y a $days jours';
  }

  @override
  String classErrors(String list) {
    return 'Erreurs fréquentes : $list';
  }

  @override
  String get classNoErrors => 'Aucune erreur type fréquente';

  @override
  String get classAssigned => 'À travailler';

  @override
  String get classAssign => 'Attribuer';

  @override
  String get classKudos => 'Kudos';

  @override
  String classAssignTitle(String name) {
    return 'À travailler : $name';
  }

  @override
  String get classAssignInfo =>
      'Choisis jusqu\'à 3 concepts. Ils sont épinglés en tête du parcours.';

  @override
  String get classAssignInfoAll =>
      'Chaque apprenti ne reçoit que les concepts de son propre parcours.';

  @override
  String classAssignCount(int count) {
    return '$count / 3 choisis';
  }

  @override
  String classAssignDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Attribué à $count apprentis',
      one: 'Attribué à 1 apprenti',
      zero: 'Aucun apprenti n\'a ces concepts dans son parcours',
    );
    return '$_temp0';
  }

  @override
  String classKudosTitle(String name) {
    return 'Kudos pour $name';
  }

  @override
  String get homeAssigned => 'À travailler (de ton tuteur)';

  @override
  String get homeAssignedDone => 'Terminé';

  @override
  String get shareProgress => 'Partager ma progression';

  @override
  String get shareInfo =>
      'Crée un petit fichier chiffré pour ton tuteur : maîtrise par concept, devoirs, série et erreurs fréquentes. Ni réponses, ni informations personnelles.';

  @override
  String get shareChooseCode => 'Choisis un code de partage à 4 chiffres';

  @override
  String get shareConfirmCode => 'Confirme le code de partage';

  @override
  String get shareCodeMismatch => 'Les codes ne correspondent pas. Recommence.';

  @override
  String get shareCodeHint =>
      'Donne ce code à ton tuteur de vive voix, jamais avec le fichier.';

  @override
  String shareDone(String file) {
    return 'Résumé créé : $file. Envoie ce fichier à ton tuteur et donne-lui le code.';
  }

  @override
  String get classRemoteTitle => 'Suivi à distance';

  @override
  String get classRemoteImport => 'Importer un fichier .omniprogress';

  @override
  String get classRemoteEmpty => 'Aucun résumé importé pour l\'instant.';

  @override
  String classRemoteExported(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Résumé du $dateString';
  }

  @override
  String classRemoteHomework(int done, int total) {
    return 'Devoirs terminés : $done / $total';
  }

  @override
  String get classRemoteRemove => 'Retirer';

  @override
  String get importTitle => 'Importer un résumé de progression';

  @override
  String get importInfo =>
      'Copie dans ce dossier le fichier .omniprogress reçu de l\'élève, touche-le, puis saisis le code qu\'il t\'a donné.';

  @override
  String get importNoFiles => 'Aucun fichier .omniprogress dans le dossier.';

  @override
  String get importEnterCode => 'Saisis le code de partage de l\'élève';

  @override
  String importAdded(String name) {
    return 'Progression de $name ajoutée à ta classe';
  }

  @override
  String importUpdated(String name) {
    return 'Progression de $name mise à jour';
  }

  @override
  String importOutdated(String name) {
    return 'Ce résumé de $name est plus ancien que celui déjà importé : ignoré.';
  }

  @override
  String get importWrongCode => 'Code incorrect ou fichier abîmé.';

  @override
  String get importInvalid =>
      'Ce fichier n\'est pas un résumé de progression lisible.';

  @override
  String get importOpen => 'Importer';

  @override
  String get homeYouAreHere => 'Tu en es ici';

  @override
  String get homeAssignedBadge => 'Devoir';

  @override
  String get homeMasteredBadge => 'Maîtrisé';

  @override
  String homePathSummary(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done concepts maîtrisés sur $total',
      one: '1 concept maîtrisé sur $total',
    );
    return '$_temp0';
  }

  @override
  String get ssRelationPrompt => 'Choisis le signe :';

  @override
  String get ssRelLess => 'inférieur à';

  @override
  String get ssRelLessOrEqual => 'inférieur ou égal à';

  @override
  String get ssRelGreater => 'supérieur à';

  @override
  String get ssRelGreaterOrEqual => 'supérieur ou égal à';

  @override
  String get ssFbNoFlip =>
      'Tu as multiplié ou divisé par un nombre négatif : le sens de l\'inégalité doit changer.';

  @override
  String get ssFbWrongRelation =>
      'Le nombre est juste. Vérifie le sens de l\'inégalité.';

  @override
  String get nrYourAnswer => 'Ta réponse';

  @override
  String get nrCoefficientSlot => 'Nombre devant';

  @override
  String get nrRadicandSlot => 'Nombre sous la racine';

  @override
  String get nrChoose => 'Choisis une réponse.';

  @override
  String nrChoiceSemantics(String letter, String value) {
    return 'Réponse $letter : $value';
  }

  @override
  String nrPiSpoken(String coefficient) {
    return '$coefficient fois pi';
  }

  @override
  String nrSqrtSpoken(String coefficient, String radicand) {
    return '$coefficient fois racine carrée de $radicand';
  }

  @override
  String get nrFbStepCompleted => 'Juste ! Question suivante.';

  @override
  String nrFbSolved(String answer) {
    return 'Exact : $answer.';
  }

  @override
  String get nrFbIncomplete => 'Complète d\'abord ta réponse.';

  @override
  String get nrFbKnownError =>
      'Pas tout à fait : cette réponse vient d\'une erreur fréquente. Reprends ta méthode.';

  @override
  String get nrFbWrong => 'Pas tout à fait. Vérifie ton calcul.';

  @override
  String get nrNotToScale => 'Figure non à l\'échelle.';

  @override
  String get pilotNotice =>
      'Version pilote : contenu vérifié par l\'équipe, relecture par des enseignants en cours. Signalez-nous toute erreur.';

  @override
  String get feedbackPrompt => 'Ton avis';

  @override
  String get feedbackUnderstood => 'J\'ai compris';

  @override
  String get feedbackNotUnderstood => 'Je n\'ai pas compris';

  @override
  String get feedbackErrorSuspected => 'Je crois qu\'il y a une erreur';

  @override
  String get feedbackThanks => 'Merci, c\'est noté.';

  @override
  String get feedbackAddComment => 'Ajouter un commentaire';

  @override
  String get feedbackCommentHint => 'Facultatif, réservé aux adultes';

  @override
  String get feedbackSave => 'Enregistrer';

  @override
  String get feedbackExport => 'Exporter le résumé des retours';

  @override
  String get feedbackExportInfo =>
      'Résumé anonyme des boutons « compris / pas compris / erreur », à transmettre à l\'équipe. Aucun prénom.';

  @override
  String feedbackExportDone(String file) {
    return 'Résumé enregistré : $file';
  }

  @override
  String get fxTopShort => 'En haut';

  @override
  String get fxBottomShort => 'En bas';

  @override
  String get learningTrack => 'Parcours';

  @override
  String get trackCore => 'Fil principal';

  @override
  String get trackAsvab => 'Maths ASVAB';

  @override
  String get trackAfct => 'AFCT (score GT)';

  @override
  String get trackDedicatedInfo =>
      'En anglais. Entraînement uniquement : ce n\'est pas un produit officiel de l\'ASVAB ou de l\'AFCT, et les scores sont des estimations d\'entraînement.';

  @override
  String get mockTests => 'Tests blancs';

  @override
  String get mockTestsIntro =>
      'Questions originales dans le style des sous-tests de maths de l\'ASVAB. Ce ne sont pas de vraies questions de l\'ASVAB.';

  @override
  String get mockDisclaimer =>
      'Ceci est une estimation d\'entraînement, pas un score officiel de l\'ASVAB ou de l\'AFQT.';

  @override
  String get mockSubtestAr => 'Raisonnement arithmétique (AR)';

  @override
  String get mockSubtestMk => 'Connaissances mathématiques (MK)';

  @override
  String mockSubtestInfo(int count, int minutes) {
    return '$count questions · $minutes min chronométré';
  }

  @override
  String mockForm(String form) {
    return 'Forme $form';
  }

  @override
  String get mockStartTimed => 'Chronométré';

  @override
  String get mockStartPractice => 'Entraînement (sans chrono)';

  @override
  String mockLastScore(int correct, int total) {
    return 'Dernier résultat : $correct/$total';
  }

  @override
  String get mockNoForms => 'Aucun test blanc n\'est encore disponible.';

  @override
  String mockQuestion(int index, int total) {
    return 'Question $index sur $total';
  }

  @override
  String mockTimeLeft(String time) {
    return 'Temps restant : $time';
  }

  @override
  String get mockAnswer => 'Répondre';

  @override
  String get mockNext => 'Question suivante';

  @override
  String get mockSeeResults => 'Voir les résultats';

  @override
  String get mockCorrect => 'Exact.';

  @override
  String get mockIncorrect => 'Pas tout à fait. La bonne réponse est :';

  @override
  String get mockTimeUp =>
      'Le temps est écoulé. Les questions sans réponse comptent comme manquées.';

  @override
  String get mockLeaveTitle => 'Quitter le test ?';

  @override
  String get mockLeaveBody => 'Ce test ne sera pas noté.';

  @override
  String get mockLeave => 'Quitter';

  @override
  String get mockStay => 'Continuer';

  @override
  String get mockResults => 'Résultats';

  @override
  String mockScore(int correct, int total, int percent) {
    return 'Score d\'entraînement : $correct/$total ($percent %)';
  }

  @override
  String mockUnanswered(int count) {
    return 'Sans réponse : $count';
  }

  @override
  String mockTimeUsed(String time) {
    return 'Temps utilisé : $time';
  }

  @override
  String get mockFrequentErrors => 'Erreurs fréquentes';

  @override
  String get mockConceptsToReview => 'Concepts à revoir dans ton parcours';

  @override
  String get mockNoMistakes => 'Aucune erreur. Bravo !';

  @override
  String mockErrorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: '1 fois',
    );
    return '$_temp0';
  }

  @override
  String get mockBack => 'Retour aux tests blancs';

  @override
  String get mockDisclaimerGt =>
      'Ceci est une estimation d\'entraînement, pas un score officiel de l\'ASVAB, de l\'AFCT, de l\'AFQT ni un score GT.';

  @override
  String get gtTitle => 'Score GT (armée de terre américaine)';

  @override
  String get gtExplain => 'Le GT combine deux parties du test :';

  @override
  String get gtPartVe =>
      'VE (verbal : Word Knowledge + Paragraph Comprehension) : arrivera avec le module de lecture.';

  @override
  String get gtPartAr =>
      'AR (Arithmetic Reasoning) : tu peux t\'entraîner ici.';

  @override
  String get gtNoNumber => 'L\'app ne calcule pas de score GT.';

  @override
  String get gtOfficialSource =>
      'Ton score GT officiel vient de tes résultats à l\'ASVAB ou à l\'AFCT. Renseigne-toi auprès de ton Education Center ou de ton recruteur.';

  @override
  String gtArEstimate(int correct, int total, int percent) {
    return 'Ton estimation d\'entraînement en AR : $correct/$total ($percent %)';
  }

  @override
  String get gtArNone => 'Fais un test blanc AR pour voir ton estimation.';

  @override
  String gtToWorkOn(String concepts) {
    return 'À travailler : $concepts';
  }
}
