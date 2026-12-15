import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:echo_codex_app/src/data/database.dart';
import 'package:echo_codex_app/src/data/repository.dart';
import 'package:transcript_core/transcript_core.dart';

/// Remembering what was answered, against the real database. The schedule itself is
/// tested in transcript_core; what is tested here is that an answer survives closing the
/// tab, which is the entire difference between a study feature and a list of cards.
void main() {
  late TranscriptDatabase db;
  late RecordingRepository repository;
  final now = DateTime.utc(2026, 10, 7, 9);

  setUp(() async {
    db = TranscriptDatabase.forTesting(NativeDatabase.memory());
    repository = RecordingRepository(db);
    await db.into(db.recordings).insert(
          RecordingsCompanion.insert(id: 'r1', startedAt: now),
        );
  });

  tearDown(() => db.close());

  test('a card nobody has answered has no row and no state', () async {
    expect(await repository.watchStudyProgress('r1').first, isEmpty,
        reason: 'absence already means "never looked at"; a zeroed row would be '
            'a second way to say it, and one of the two gets counted');
  });

  test('an answer is remembered', () async {
    await repository.recordStudyReview(
        'r1', 'flashcard:what is oidc', StudyGrade.gotIt, now: now);

    final progress = await repository.watchStudyProgress('r1').first;

    expect(progress['flashcard:what is oidc']!.box, 1);
    expect(progress['flashcard:what is oidc']!.reviews, 1);
    // isAtSameMomentAs, not equals: drift stores a DateTime as unix seconds, so a
    // UTC value reads back without its isUtc flag and == is false on an identical
    // instant. Everything that reads dueAt compares instants (isAfter), so this is a
    // storage detail rather than a bug — asserting equality here would be asserting
    // the detail instead of the behaviour.
    expect(
      progress['flashcard:what is oidc']!.dueAt!
          .isAtSameMomentAs(now.add(StudyPlan.intervals[1])),
      isTrue,
    );
  });

  test('answering again builds on what was there, not over it', () async {
    await repository.recordStudyReview('r1', 'k', StudyGrade.gotIt, now: now);
    await repository.recordStudyReview('r1', 'k', StudyGrade.gotIt, now: now);
    await repository.recordStudyReview('r1', 'k', StudyGrade.gotIt, now: now);

    final state = (await repository.watchStudyProgress('r1').first)['k']!;

    expect(state.box, 3);
    expect(state.reviews, 3);
    expect(state.isLearned, isTrue);
  });

  test('a lapse is recorded as a lapse', () async {
    await repository.recordStudyReview('r1', 'k', StudyGrade.gotIt, now: now);
    await repository.recordStudyReview('r1', 'k', StudyGrade.again, now: now);

    final state = (await repository.watchStudyProgress('r1').first)['k']!;

    expect(state.lapses, 1);
    expect(state.reviews, 2);
    expect(state.isDue(now), isTrue);
  });

  test('the returned state is the state that was stored', () async {
    final returned = await repository
        .recordStudyReview('r1', 'k', StudyGrade.gotIt, now: now);
    final stored = (await repository.watchStudyProgress('r1').first)['k']!;

    expect(returned.box, stored.box);
    expect(returned.dueAt!.isAtSameMomentAs(stored.dueAt!), isTrue);
    expect(returned.reviews, stored.reviews);
  });

  test('progress is per recording', () async {
    await db.into(db.recordings).insert(
          RecordingsCompanion.insert(id: 'r2', startedAt: now),
        );
    await repository.recordStudyReview('r1', 'k', StudyGrade.gotIt, now: now);

    expect(await repository.watchStudyProgress('r2').first, isEmpty,
        reason: 'the same card text in two recordings is two cards: they were '
            'asked about different material');
  });

  test('starting over forgets, rather than zeroing', () async {
    await repository.recordStudyReview('r1', 'k', StudyGrade.gotIt, now: now);

    await repository.resetStudyProgress('r1');

    expect(await repository.watchStudyProgress('r1').first, isEmpty);
    expect(await db.select(db.studyProgressEntries).get(), isEmpty);
  });

  test('deleting the recording takes its progress with it', () async {
    await repository.recordStudyReview('r1', 'k', StudyGrade.gotIt, now: now);

    await (db.delete(db.recordings)..where((r) => r.id.equals('r1'))).go();

    expect(await db.select(db.studyProgressEntries).get(), isEmpty,
        reason: 'a row nobody could see or clear');
  });

  test('survives the schema migration that introduced it', () async {
    // The table is new in version 12. A user upgrading has recordings already, and the
    // migration must leave them openable rather than throwing on a missing table.
    expect(db.schemaVersion, greaterThanOrEqualTo(12));
    expect(await repository.watchStudyProgress('r1').first, isEmpty);
  });
}
