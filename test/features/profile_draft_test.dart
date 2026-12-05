import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/database/enums.dart';
import 'package:omnilearn_engine/features/profiles/domain/profile_draft.dart';

void main() {
  ProfileDraft valid() => ProfileDraft.initial().copyWith(displayName: 'Léa');

  test('un brouillon initial nommé est valide', () {
    expect(valid().validate(), isEmpty);
  });

  test('nom vide, blanc ou trop long refusé', () {
    for (final name in ['', '   ', 'x' * 31]) {
      expect(
        valid().copyWith(displayName: name).validate(),
        contains(ProfileValidationError.displayNameInvalid),
      );
    }
  });

  test('au plus 3 centres d\'intérêt', () {
    expect(
      valid().copyWith(interests: ['a', 'b', 'c', 'd']).validate(),
      contains(ProfileValidationError.tooManyInterests),
    );
  });

  test('Éveil : rôle EARLY imposé et limite ramenée à 10 min', () {
    final early =
        valid().copyWith(dailyLimitMinutes: 30).withAgeBand(AgeBand.early3to5);
    expect(early.role, LearnerRole.early);
    expect(early.dailyLimitMinutes, 10);
    expect(early.validate(), isEmpty);
    expect(
      early.copyWith(dailyLimitMinutes: 11).validate(),
      contains(ProfileValidationError.dailyLimitOutOfRange),
    );
  });

  test('le rôle TUTEUR est réservé au lycée', () {
    expect(
      valid().copyWith(role: LearnerRole.tutor).validate(),
      contains(ProfileValidationError.roleIncompatibleWithAge),
    );
    final high = valid()
        .withAgeBand(AgeBand.high15to18)
        .copyWith(role: LearnerRole.tutor, tutoredProfileIds: ['p2']);
    expect(high.validate(), isEmpty);
    final backToMiddle = high.withAgeBand(AgeBand.middle11to14);
    expect(backToMiddle.role, LearnerRole.learner);
    expect(backToMiddle.tutoredProfileIds, isEmpty);
  });

  test('liens de tutorat interdits hors rôle tuteur', () {
    expect(
      valid().copyWith(tutoredProfileIds: ['p2']).validate(),
      contains(ProfileValidationError.tutoringNotAllowed),
    );
  });

  test('changer la langue ajuste le séparateur décimal', () {
    final en = valid().withLearningLocale(AppLocale.en);
    expect(en.decimalSeparator, DecimalSeparator.dot);
    final fr = en.withLearningLocale(AppLocale.fr);
    expect(fr.decimalSeparator, DecimalSeparator.comma);
  });
}
