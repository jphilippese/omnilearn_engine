import 'package:flutter_test/flutter_test.dart';
import 'package:omnilearn_engine/features/session/domain/fsrs.dart';
import 'package:omnilearn_engine/features/session/domain/session_plan.dart';

void main() {
  const fsrs = FsrsScheduler();
  final t0 = DateTime(2026, 12, 1, 9);

  group('FsrsScheduler', () {
    test('première révision : stabilité initiale selon la note', () {
      for (final rating in FsrsRating.values) {
        final s = fsrs.review(
          memory: FsrsMemory.unseen,
          rating: rating,
          now: t0,
        );
        expect(
            s.memory.stability, FsrsScheduler.defaultWeights[rating.value - 1]);
        expect(s.memory.reps, 1);
        expect(s.memory.difficulty, inInclusiveRange(1, 10));
      }
      final good = fsrs.review(
          memory: FsrsMemory.unseen, rating: FsrsRating.good, now: t0);
      expect(good.nextReviewAt.difference(t0).inDays, 4, reason: 'S ≈ 3,7 j');
    });

    test('rappel probable à 90 % après un intervalle égal à la stabilité', () {
      expect(fsrs.retrievability(10, 10), closeTo(0.9, 1e-9));
      expect(fsrs.retrievability(0, 10), 1);
      expect(fsrs.intervalDays(10), 10);
    });

    test('réussites successives : intervalles croissants', () {
      var memory = FsrsMemory.unseen;
      var now = t0;
      DateTime? last;
      final intervals = <int>[];
      for (var i = 0; i < 4; i++) {
        final s = fsrs.review(
          memory: memory,
          rating: FsrsRating.good,
          now: now,
          lastReviewedAt: last,
        );
        intervals.add(s.nextReviewAt.difference(now).inDays);
        memory = s.memory;
        last = now;
        now = s.nextReviewAt;
      }
      for (var i = 1; i < intervals.length; i++) {
        expect(intervals[i], greaterThan(intervals[i - 1]));
      }
    });

    test('oubli : stabilité réduite, révision le lendemain, lapsus compté', () {
      final learned = fsrs
          .review(memory: FsrsMemory.unseen, rating: FsrsRating.good, now: t0)
          .memory;
      final later = t0.add(const Duration(days: 4));
      final s = fsrs.review(
        memory: learned,
        rating: FsrsRating.again,
        now: later,
        lastReviewedAt: t0,
      );
      expect(s.memory.stability, lessThan(learned.stability));
      expect(s.memory.difficulty, greaterThan(learned.difficulty));
      expect(s.memory.lapses, 1);
      expect(s.nextReviewAt, later.add(const Duration(days: 1)));
    });
  });

  group('ItemOutcome → note FSRS', () {
    test('sans erreur ni indice : good ; un indice : hard ; échec : again', () {
      expect((ItemOutcome()..completed = true).rating, FsrsRating.good);
      expect(
        (ItemOutcome()
              ..record(isCorrect: true, hintLevel: 1)
              ..completed = true)
            .rating,
        FsrsRating.hard,
      );
      expect(
        (ItemOutcome()
              ..record(isCorrect: false)
              ..record(isCorrect: false)
              ..completed = true)
            .rating,
        FsrsRating.again,
      );
      expect(ItemOutcome().rating, FsrsRating.again);
      expect(
        (ItemOutcome()
              ..completed = true
              ..timedOut = true)
            .rating,
        FsrsRating.again,
      );
    });

    test('erreur type : score conceptuel réduit', () {
      final o = ItemOutcome()
        ..record(isCorrect: false, misconceptionId: 'MC_X')
        ..completed = true;
      expect(o.conceptualScore, lessThan(100));
      expect(o.proceduralScore, 60);
    });
  });
}
