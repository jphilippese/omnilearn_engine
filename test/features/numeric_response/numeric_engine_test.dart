import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/core/math/exact_value.dart';
import 'package:omnilearn_engine/core/math/number_entry.dart';
import 'package:omnilearn_engine/core/math/rational.dart';
import 'package:omnilearn_engine/features/numeric_response/domain/numeric_engine.dart';
import 'package:omnilearn_engine/features/numeric_response/domain/numeric_figure.dart';
import 'package:omnilearn_engine/features/numeric_response/domain/numeric_task.dart';

/// Contenu de test (pas un item du parcours) : intérêt simple fictif.
NumericTask task(
  Map<String, Object?> params, {
  List<Map<String, Object?>> steps = const [],
}) =>
    NumericTask.fromColumns(jsonEncode(params), [
      for (final (i, s) in steps.indexed)
        (
          stepId: 's$i',
          blocksJson: jsonEncode(s),
          hintsJson: '{}',
        ),
    ]);

NumberEntry entry(String canonical) => NumberEntry.parseCanonical(canonical);

const distractors = [
  {'value': '60', 'misconception': 'MC_TEST_ONE_YEAR'},
  {'value': '1380'},
  {'value': '18'},
];

void main() {
  group('NumericTask', () {
    test('réponse recalculée depuis "compute", forme déduite', () {
      expect(task({'compute': '1200 * 0.05 * 3'}).answer,
          ExactValue(Rational(180)));
      expect(task({'compute': 'pi * 3^2'}).finalPart.form, NumericForm.pi);
      expect(task({'compute': 'sqrt(8)'}).finalPart.form, NumericForm.sqrt);
    });

    test('rejette distracteur égal à la réponse, doublons, 4 distracteurs', () {
      expect(
        () => task({
          'compute': '6',
          'distractors': [
            {'value': '12/2'},
          ],
        }),
        throwsFormatException,
      );
      expect(
        () => task({
          'compute': '6',
          'distractors': [
            {'value': '5'},
            {'value': '10/2'},
          ],
        }),
        throwsFormatException,
      );
      expect(
        () => task({
          'compute': '6',
          'distractors': [
            for (final v in ['1', '2', '3', '4']) {'value': v},
          ],
        }),
        throwsFormatException,
      );
    });

    test('mode 4 choix : exactement 3 distracteurs, une seule question', () {
      expect(
          task({'compute': '180', 'distractors': distractors}).supportsChoices,
          isTrue);
      expect(
        () => task({'compute': '180', 'choices': true}),
        throwsFormatException,
      );
      expect(
        task(
          {'compute': '180', 'distractors': distractors},
          steps: [
            {
              'compute': '60',
              'prompt': {'en': 'Interest for one year?'},
            },
          ],
        ).supportsChoices,
        isFalse,
      );
    });

    test('figure : emplacements connus, texte alternatif anglais requis', () {
      final ok = task({
        'compute': '10',
        'figure': {
          'kind': 'right_triangle',
          'labels': {'leg_a': '6 ft', 'leg_b': '8 ft', 'hypotenuse': '?'},
          'alt': {'en': 'Right triangle with legs 6 ft and 8 ft.'},
        },
      });
      expect(ok.figure!.kind, NumericFigureKind.rightTriangle);
      expect(
        () => task({
          'compute': '10',
          'figure': {
            'kind': 'circle',
            'labels': {'side': '3'},
            'alt': {'en': 'Circle'},
          },
        }),
        throwsFormatException,
      );
      expect(
        () => task({
          'compute': '10',
          'figure': {
            'kind': 'circle',
            'labels': {'radius': '3'},
            'alt': {'fr': 'Cercle'},
          },
        }),
        throwsFormatException,
      );
    });
  });

  group('NumericEngine — clavier', () {
    final t = task({'compute': '1200 * 0.05 * 3', 'distractors': distractors});

    test('bonne réponse, écriture équivalente acceptée', () {
      for (final typed in ['180', '180.0', '360/2']) {
        final s = NumericEngine.edit(const NumericState(), entry(typed));
        final r = NumericEngine.submitEntry(t, s);
        expect(r.attempt!.feedback, NumericFeedback.solved, reason: typed);
        expect(r.attempt!.completesItem, isTrue);
        expect(r.state.done, isTrue);
      }
    });

    test('distracteur prévu → erreur type ; autre → faux ; vide → incomplet',
        () {
      var r = NumericEngine.submitEntry(
          t, NumericEngine.edit(const NumericState(), entry('60')));
      expect(r.attempt!.feedback, NumericFeedback.knownError);
      expect(r.attempt!.misconceptionId, 'MC_TEST_ONE_YEAR');
      expect(r.state.done, isFalse);

      r = NumericEngine.submitEntry(
          t, NumericEngine.edit(const NumericState(), entry('1380')));
      expect(r.attempt!.feedback, NumericFeedback.knownError);
      expect(r.attempt!.misconceptionId, isNull);

      r = NumericEngine.submitEntry(
          t, NumericEngine.edit(const NumericState(), entry('181')));
      expect(r.attempt!.feedback, NumericFeedback.wrong);

      r = NumericEngine.submitEntry(t, const NumericState());
      expect(r.attempt!.feedback, NumericFeedback.incomplete);
      expect(r.attempt!.isCorrect, isFalse);
    });

    test('forme □π et □√□ (coefficient vide = 1)', () {
      final circle = task({'compute': 'pi * 6^2'});
      final r = NumericEngine.submitEntry(
          circle, NumericEngine.edit(const NumericState(), entry('36')));
      expect(r.attempt!.feedback, NumericFeedback.solved);
      expect(r.attempt!.submitted['value'], '36*pi');

      final diagonal = task({'compute': 'sqrt(5^2 + 5^2)'});
      var s = NumericEngine.edit(const NumericState(), entry('5'));
      s = NumericEngine.selectSlot(s, NumericSlot.radicand);
      s = NumericEngine.edit(s, entry('2'));
      expect(NumericEngine.submitEntry(diagonal, s).attempt!.feedback,
          NumericFeedback.solved);

      // √50 = 5√2 : écriture non simplifiée acceptée.
      s = NumericEngine.selectSlot(const NumericState(), NumericSlot.radicand);
      s = NumericEngine.edit(s, entry('50'));
      expect(NumericEngine.submitEntry(diagonal, s).attempt!.feedback,
          NumericFeedback.solved);

      // Radicande non entier : saisie incomplète.
      s = NumericEngine.selectSlot(const NumericState(), NumericSlot.radicand);
      s = NumericEngine.edit(s, entry('2.5'));
      expect(NumericEngine.submitEntry(diagonal, s).attempt!.feedback,
          NumericFeedback.incomplete);
    });

    test('sous-étapes guidées puis question finale', () {
      final guided = task(
        {'compute': '180'},
        steps: [
          {
            'compute': '1200 * 0.05',
            'prompt': {'en': 'Interest for one year?'},
            'distractors': [
              {'value': '6000'},
            ],
          },
        ],
      );
      var r = NumericEngine.submitEntry(
          guided, NumericEngine.edit(const NumericState(), entry('60')));
      expect(r.attempt!.stepId, 's0');
      expect(r.attempt!.feedback, NumericFeedback.stepCompleted);
      expect(r.attempt!.completesItem, isFalse);
      expect(r.state.partIndex, 1);
      expect(r.state.coefficient.isEmpty, isTrue);

      r = NumericEngine.submitEntry(
          guided, NumericEngine.edit(r.state, entry('180')));
      expect(r.attempt!.stepId, NumericTask.finalStepId);
      expect(r.attempt!.feedback, NumericFeedback.solved);
    });

    test('état sérialisable (reprise instantanée)', () {
      var s = NumericEngine.edit(const NumericState(), entry('-2.5'));
      s = NumericEngine.selectSlot(s, NumericSlot.radicand);
      s = NumericEngine.revealHint(s);
      final back = NumericState.fromJson(
        (jsonDecode(jsonEncode(s.toJson())) as Map).cast<String, Object?>(),
      );
      expect(back.coefficient, s.coefficient);
      expect(back.slot, NumericSlot.radicand);
      expect(back.hintLevel, 1);
      expect(back.done, isFalse);
    });
  });

  group('NumericEngine — 4 choix A–D', () {
    final t = task({'compute': '1200 * 0.05 * 3', 'distractors': distractors});

    test('ordre croissant stable : 18, 60, 180, 1380', () {
      expect(NumericEngine.choices(t).map((v) => v.toString()),
          ['18', '60', '180', '1380']);
    });

    test('choix C juste, choix B erreur type, aucun choix incomplet', () {
      var r = NumericEngine.submitChoice(
          t, NumericEngine.selectChoice(const NumericState(), 2));
      expect(r.attempt!.feedback, NumericFeedback.solved);
      expect(r.attempt!.submitted['choice'], 'C');

      r = NumericEngine.submitChoice(
          t, NumericEngine.selectChoice(const NumericState(), 1));
      expect(r.attempt!.misconceptionId, 'MC_TEST_ONE_YEAR');

      r = NumericEngine.submitChoice(t, const NumericState());
      expect(r.attempt!.feedback, NumericFeedback.incomplete);
    });

    test('sans 3 distracteurs, pas de choix', () {
      expect(() => NumericEngine.choices(task({'compute': '1'})),
          throwsStateError);
    });
  });
}
