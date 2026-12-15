import 'package:flutter/widgets.dart';

import '../database/enums.dart';
import 'gen/app_localizations.dart';

export 'gen/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Libellés localisés des énumérations du domaine.
extension DomainLabels on AppLocalizations {
  String ageBandLabel(AgeBand band) => switch (band) {
        AgeBand.early3to5 => ageEarly,
        AgeBand.primary6to10 => agePrimary,
        AgeBand.middle11to14 => ageMiddle,
        AgeBand.high15to18 => ageHigh,
        AgeBand.adult => ageAdult,
      };

  String usageModeLabel(UsageMode mode) => switch (mode) {
        UsageMode.family => modeFamilyShort,
        UsageMode.solo => modeSoloShort,
        UsageMode.classroom => modeClassShort,
      };

  String roleLabel(LearnerRole role) => switch (role) {
        LearnerRole.learner => roleLearner,
        LearnerRole.tutor => roleTutor,
        LearnerRole.early => roleEarly,
      };

  String trackLabel(LearningTrack track) => switch (track) {
        LearningTrack.core => trackCore,
        LearningTrack.asvab => trackAsvab,
        LearningTrack.afct => trackAfct,
      };

  String localeLabel(AppLocale locale) => switch (locale) {
        AppLocale.en => languageEnglish,
        AppLocale.fr => languageFrench,
        AppLocale.es => languageSpanish,
      };

  String interestLabel(String code) => switch (code) {
        'space' => interestSpace,
        'animals' => interestAnimals,
        'sport' => interestSport,
        'music' => interestMusic,
        'cooking' => interestCooking,
        'building' => interestBuilding,
        _ => code,
      };
}

/// Exemple de nombre décimal formaté selon le séparateur choisi.
String decimalSample(DecimalSeparator separator) => '3${separator.code}14';
