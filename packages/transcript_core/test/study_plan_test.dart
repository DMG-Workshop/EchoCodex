import 'package:test/test.dart';
import 'package:transcript_core/transcript_core.dart';

/// The review schedule, which is the whole of the study feature that can be got wrong
/// quietly: a card that comes back too soon wastes someone's evening, and one that comes
/// back too late was never learned. Both failures look like nothing at all on screen.
void main() {
  final now = DateTime.utc(2026, 10, 7, 9);

  group('a new item', () {
    test('is due, without a date being invented for it', () {
      const fresh = StudyState();

      expect(fresh.dueAt, isNull);
      expect(fresh.isDue(now), isTrue,
          reason: 'a new card is a card to look at; the alternative is a first '
              'review the app has to make up a date for');
      expect(fresh.isLearned, isFalse);
    });
  });

  group('getting one right', () {
    test('moves it up a box and rests it', () {
      final after = StudyPlan.review(const StudyState(), StudyGrade.gotIt, now);

      expect(after.box, 1);
      expect(after.reviews, 1);
      expect(after.lapses, 0);
      expect(after.dueAt, now.add(StudyPlan.intervals[1]));
      expect(after.isDue(now), isFalse);
    });

    test('each correct answer rests it for longer', () {
      var state = const StudyState();
      final gaps = <Duration>[];
      for (var i = 0; i < 4; i++) {
        state = StudyPlan.review(state, StudyGrade.gotIt, now);
        gaps.add(state.dueAt!.difference(now));
      }

      expect(gaps, [
        StudyPlan.intervals[1],
        StudyPlan.intervals[2],
        StudyPlan.intervals[3],
        StudyPlan.intervals[4],
      ]);
      for (var i = 1; i < gaps.length; i++) {
        expect(gaps[i], greaterThan(gaps[i - 1]));
      }
    });

    test('stops climbing at the longest interval', () {
      var state = const StudyState();
      for (var i = 0; i < 20; i++) {
        state = StudyPlan.review(state, StudyGrade.gotIt, now);
      }

      expect(state.box, StudyPlan.intervals.length - 1);
      expect(state.dueAt, now.add(StudyPlan.intervals.last),
          reason: 'the ladder has a top; it must not index past it');
      expect(state.reviews, 20, reason: 'the work still counts');
    });
  });

  group('getting one wrong', () {
    test('brings it back in this session, not tomorrow', () {
      var state = StudyPlan.review(const StudyState(), StudyGrade.gotIt, now);

      state = StudyPlan.review(state, StudyGrade.again, now);

      expect(state.dueAt, now);
      expect(state.isDue(now), isTrue,
          reason: 'a card just got wrong belongs in the next pass; tomorrow is '
              'what the next correct answer buys');
    });

    test('drops one box rather than resetting to the bottom', () {
      var state = const StudyState();
      for (var i = 0; i < 5; i++) {
        state = StudyPlan.review(state, StudyGrade.gotIt, now);
      }
      final before = state.box;

      state = StudyPlan.review(state, StudyGrade.again, now);

      expect(state.box, before - 1,
          reason: 'one slip on a card held for a month must not put it back '
              'with the cards first seen this morning');
    });

    test('cannot drop below the bottom box', () {
      final state = StudyPlan.review(const StudyState(), StudyGrade.again, now);

      expect(state.box, 0);
      expect(state.lapses, 1);
    });

    test('is counted, so a hard card is visible as a hard card', () {
      var state = const StudyState();
      for (var i = 0; i < 3; i++) {
        state = StudyPlan.review(state, StudyGrade.gotIt, now);
        state = StudyPlan.review(state, StudyGrade.again, now);
      }

      expect(state.reviews, 6);
      expect(state.lapses, 3,
          reason: 'ten reviews and six lapses is not a card that is nearly '
              'learned, however high its box happens to be today');
    });
  });

  group('learned', () {
    test('means a week-long gap survived, not two looks in one sitting', () {
      var state = const StudyState();

      state = StudyPlan.review(state, StudyGrade.gotIt, now);
      expect(state.isLearned, isFalse);
      state = StudyPlan.review(state, StudyGrade.gotIt, now);
      expect(state.isLearned, isFalse,
          reason: 'this is the claim cramming makes and sleep disproves');
      state = StudyPlan.review(state, StudyGrade.gotIt, now);
      expect(state.isLearned, isTrue);
      expect(StudyPlan.intervals[StudyPlan.learnedBox].inDays,
          greaterThanOrEqualTo(7));
    });

    test('is lost again on a lapse at the boundary', () {
      var state = const StudyState();
      for (var i = 0; i < 3; i++) {
        state = StudyPlan.review(state, StudyGrade.gotIt, now);
      }
      expect(state.isLearned, isTrue);

      state = StudyPlan.review(state, StudyGrade.again, now);

      expect(state.isLearned, isFalse);
    });
  });

  group('identifying an item with no id', () {
    test('punctuation and spacing are not a new card', () {
      expect(
        StudyPlan.keyFor('flashcard', 'What is OIDC?'),
        StudyPlan.keyFor('flashcard', '  what   is oidc '),
      );
    });

    test('a flashcard and a quiz question asking the same thing are separate',
        () {
      expect(
        StudyPlan.keyFor('flashcard', 'What is OIDC?'),
        isNot(StudyPlan.keyFor('quiz', 'What is OIDC?')),
      );
    });

    test('a genuinely different prompt is a different card', () {
      expect(
        StudyPlan.keyFor('flashcard', 'What is OIDC?'),
        isNot(StudyPlan.keyFor('flashcard', 'What is OAuth?')),
      );
    });

    test('an edited front starts over, which is the safe direction', () {
      // Documenting the trade rather than regretting it later: losing the history
      // of a card that changed beats claiming a card nobody has seen is learned.
      expect(
        StudyPlan.keyFor('flashcard', 'What is OIDC?'),
        isNot(StudyPlan.keyFor('flashcard', 'What is OIDC, briefly?')),
      );
    });
  });

  group('the tally at the top of the tab', () {
    test('counts what is due, including what has never been seen', () {
      final tally = StudyTally.of(
        ['a', 'b', 'c'],
        {'a': StudyState(dueAt: now.add(const Duration(days: 3)), box: 2)},
        now,
      );

      expect(tally.total, 3);
      expect(tally.due, 2, reason: 'b and c have never been looked at');
      expect(tally.learned, 0);
    });

    test('an item whose text changed counts as new, not as lost progress', () {
      final tally = StudyTally.of(
        ['renamed'],
        {
          'original':
              StudyState(box: 5, dueAt: now.add(const Duration(days: 90)))
        },
        now,
      );

      expect(tally.total, 1);
      expect(tally.due, 1);
      expect(tally.learned, 0,
          reason:
              'progress keyed to text nobody is asking any more must not be '
              'counted against a card that replaced it');
    });

    test('nothing due is distinguishable from nothing to study', () {
      final resting = StudyTally.of(
        ['a'],
        {'a': StudyState(dueAt: now.add(const Duration(days: 1)))},
        now,
      );
      const empty = StudyTally(total: 0, due: 0, learned: 0);

      expect(resting.nothingDue, isTrue);
      expect(empty.nothingDue, isFalse,
          reason: '"you are up to date" and "there is nothing here" are '
              'different sentences');
    });

    test('learned items are counted', () {
      final tally = StudyTally.of(
        ['a', 'b'],
        {
          'a': StudyState(
              box: StudyPlan.learnedBox,
              dueAt: now.add(const Duration(days: 7))),
          'b': const StudyState(box: 1),
        },
        now,
      );

      expect(tally.learned, 1);
    });
  });
}
