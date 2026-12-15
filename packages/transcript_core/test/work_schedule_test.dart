import 'package:test/test.dart';
import 'package:transcript_core/transcript_core.dart';

/// Laying out the work a recording discussed.
///
/// A scheduler is the kind of code that is wrong quietly: a plan that puts work on a
/// Saturday, starts a task before the thing it waits on, or silently moves a deadline
/// someone actually committed to all look like a filled-in chart. These are the tests
/// that say which of those it refuses to do.
void main() {
  // A Monday, so the weekend arithmetic is visible rather than accidental.
  final monday = DateTime(2027, 1, 4);

  NoteTask task(
    String id, {
    String? title,
    Estimate? estimate,
    List<String> dependsOn = const [],
    String? assignee,
    String? dueDate,
    DateBasis dateBasis = DateBasis.absent,
    TaskStatus status = TaskStatus.todo,
  }) =>
      NoteTask(
        id: id,
        title: title ?? id,
        estimate: estimate,
        dependsOn: dependsOn,
        assigneeRaw: assignee,
        dueDate: dueDate,
        dateBasis: dateBasis,
        status: status,
        sourceRef: const SourceRef(startMs: 0, endMs: 1, quote: 'they said so'),
      );

  NoteDocument noteWith(List<NoteTask> tasks) => NoteDocument(
        meta: const NoteMeta(
          title: 'Planning',
          summary: 'What we are doing.',
          recordingType: RecordingType.meeting,
          language: 'en-US',
          extractionConfidence: ExtractionConfidence.high,
        ),
        tasks: tasks,
      );

  List<ScheduleProposal> propose(
    List<NoteTask> tasks, {
    WorkSchedule schedule = const WorkSchedule(),
    DateTime? from,
  }) =>
      schedule.propose(noteWith(tasks), from: from ?? monday);

  ScheduleProposal only(List<ScheduleProposal> ps, String id) =>
      ps.firstWhere((p) => p.taskId == id);

  group('how long a task takes', () {
    test('an unestimated task is a day, and says so', () {
      final p = propose([task('t1')]).single;

      expect(p.start, monday);
      expect(p.end, monday, reason: 'both ends inclusive, as the Gantt stores');
      expect(p.workingDays, 1);
      expect(p.reason, contains('Takes a day'));
    });

    test('hours become whole days, rounded up', () {
      final p = propose([
        task('t1',
            estimate: const Estimate(value: 12, unit: EstimateUnit.hours))
      ]).single;

      expect(p.workingDays, 2, reason: '12 hours is two days of work, not 1.5');
    });

    test('weeks are working weeks, not calendar weeks', () {
      final p = propose([
        task('t1', estimate: const Estimate(value: 2, unit: EstimateUnit.weeks))
      ]).single;

      expect(p.workingDays, 10,
          reason: 'a two-week estimate spoken in a meeting means ten working '
              'days, not fourteen calendar days');
    });

    test('a fractional estimate never rounds down to nothing', () {
      final p = propose([
        task('t1',
            estimate: const Estimate(value: 0.25, unit: EstimateUnit.days))
      ]).single;

      expect(p.workingDays, 1);
    });

    test('points use a stated conversion rather than a hidden one', () {
      final p = propose(
        [
          task('t1',
              estimate: const Estimate(value: 3, unit: EstimateUnit.points))
        ],
        schedule: const WorkSchedule(pointDays: 2),
      ).single;

      expect(p.workingDays, 6,
          reason: 'points are a team\'s own unit; the conversion is a setting, '
              'not an assumption buried in the arithmetic');
    });
  });

  group('weekends', () {
    test('work never starts on one', () {
      final saturday = DateTime(2027, 1, 2);

      final p = propose([task('t1')], from: saturday).single;

      expect(p.start.weekday, DateTime.monday);
    });

    test('a task long enough to span one runs past it', () {
      final p = propose([
        task('t1', estimate: const Estimate(value: 5, unit: EstimateUnit.days))
      ]).single;

      expect(p.start, monday);
      expect(p.end, DateTime(2027, 1, 8), reason: 'Monday to Friday');
      expect(p.workingDays, 5);
    });

    test('a task starting Thursday finishes the following week', () {
      final thursday = DateTime(2027, 1, 7);

      final p = propose(
        [
          task('t1',
              estimate: const Estimate(value: 3, unit: EstimateUnit.days))
        ],
        from: thursday,
      ).single;

      expect(p.start, thursday);
      expect(p.end, DateTime(2027, 1, 11),
          reason: 'Thursday, Friday, Monday — a chart that puts the third day '
              'on Saturday is a chart nobody believes');
    });
  });

  group('dependencies', () {
    test('a task starts after what it waits on', () {
      final ps = propose([
        task('build',
            estimate: const Estimate(value: 3, unit: EstimateUnit.days)),
        task('ship', dependsOn: ['build']),
      ]);

      expect(only(ps, 'build').end, DateTime(2027, 1, 6));
      expect(only(ps, 'ship').start, DateTime(2027, 1, 7),
          reason: 'the next working day, not the same one');
      expect(only(ps, 'ship').basis, ScheduleBasis.afterBlockers);
      expect(only(ps, 'ship').reason, contains('Starts after build'));
    });

    test('dependencies come first however the note listed them', () {
      final ps = propose([
        task('ship', dependsOn: ['build']),
        task('build'),
      ]);

      expect(ps.map((p) => p.taskId), ['build', 'ship']);
    });

    test('a chain stacks up', () {
      final ps = propose([
        task('a'),
        task('b', dependsOn: ['a']),
        task('c', dependsOn: ['b']),
      ]);

      expect(only(ps, 'a').start, monday);
      expect(only(ps, 'b').start, DateTime(2027, 1, 5));
      expect(only(ps, 'c').start, DateTime(2027, 1, 6));
    });

    test('waiting on two things waits for the later one', () {
      final ps = propose([
        task('quick'),
        task('slow',
            estimate: const Estimate(value: 4, unit: EstimateUnit.days)),
        task('after', dependsOn: ['quick', 'slow']),
      ]);

      expect(only(ps, 'after').start, DateTime(2027, 1, 8),
          reason: 'the day after slow finishes, not after quick');
      expect(only(ps, 'after').reason, contains('and'));
    });

    test('a dependency on a task that is not in the note is ignored', () {
      final ps = propose([
        task('t1', dependsOn: ['deleted_elsewhere'])
      ]);

      expect(ps.single.start, monday);
      expect(ps.single.dependsOn, isEmpty,
          reason: 'waiting forever on something that does not exist is not a '
              'plan');
    });

    test('a loop still produces a plan, and admits the order is a guess', () {
      final ps = propose([
        task('a', dependsOn: ['b']),
        task('b', dependsOn: ['a']),
        task('free'),
      ]);

      expect(ps, hasLength(3),
          reason:
              'refusing to propose anything because two of three tasks cite '
              'each other helps nobody');
      expect(only(ps, 'a').inCycle, isTrue);
      expect(only(ps, 'b').inCycle, isTrue);
      expect(only(ps, 'free').inCycle, isFalse);
      expect(only(ps, 'a').reason, contains('order is a guess'));
    });
  });

  group('one person at a time', () {
    test('an owner does not start two tasks at once', () {
      final ps = propose([
        task('first',
            assignee: 'Priya',
            estimate: const Estimate(value: 3, unit: EstimateUnit.days)),
        task('second', assignee: 'Priya'),
      ]);

      expect(only(ps, 'first').end, DateTime(2027, 1, 6));
      expect(only(ps, 'second').start, DateTime(2027, 1, 7));
      expect(only(ps, 'second').basis, ScheduleBasis.ownerFree);
      expect(only(ps, 'second').reason, contains('Priya is busy'));
    });

    test('different owners work in parallel', () {
      final ps = propose([
        task('hers',
            assignee: 'Priya',
            estimate: const Estimate(value: 3, unit: EstimateUnit.days)),
        task('his', assignee: 'Sam'),
      ]);

      expect(only(ps, 'hers').start, monday);
      expect(only(ps, 'his').start, monday,
          reason: 'two people can work on the same day');
    });

    test('unowned work does not queue behind anyone', () {
      final ps = propose([
        task('a', estimate: const Estimate(value: 3, unit: EstimateUnit.days)),
        task('b'),
      ]);

      expect(only(ps, 'b').start, monday);
    });
  });

  group('a date that was actually spoken', () {
    test('anchors the finish, working backwards', () {
      final ps = propose([
        task('t1',
            estimate: const Estimate(value: 3, unit: EstimateUnit.days),
            dueDate: '2027-01-15',
            dateBasis: DateBasis.explicit),
      ]);

      expect(ps.single.end, DateTime(2027, 1, 15));
      expect(ps.single.start, DateTime(2027, 1, 13),
          reason: 'three working days ending on the Friday');
      expect(ps.single.basis, ScheduleBasis.deadline);
      expect(ps.single.isLate, isFalse);
    });

    test('never starts earlier than the work it waits on allows', () {
      final ps = propose([
        task('blocker',
            estimate: const Estimate(value: 10, unit: EstimateUnit.days)),
        task('after',
            dependsOn: ['blocker'],
            dueDate: '2027-01-06',
            dateBasis: DateBasis.explicit),
      ]);

      expect(only(ps, 'after').start.isAfter(only(ps, 'blocker').end), isTrue,
          reason:
              'a proposal that begins before its blockers are done is not a '
              'plan, it is a wish');
    });

    test('a deadline it cannot meet is reported, not quietly moved', () {
      final ps = propose([
        task('blocker',
            estimate: const Estimate(value: 10, unit: EstimateUnit.days)),
        task('after',
            dependsOn: ['blocker'],
            dueDate: '2027-01-06',
            dateBasis: DateBasis.explicit),
      ]);

      final after = only(ps, 'after');
      expect(after.isLate, isTrue);
      expect(after.statedDue, DateTime(2027, 1, 6));
      expect(after.reason, contains('misses the date'),
          reason: 'moving the deadline to make the arithmetic work hides the '
              'one fact the person most needs');
    });

    test('an inferred date is not treated as a commitment', () {
      final ps = propose([
        task('t1',
            estimate: const Estimate(value: 3, unit: EstimateUnit.days),
            dueDate: '2027-01-15',
            dateBasis: DateBasis.inferred),
      ]);

      expect(ps.single.start, monday,
          reason: 'a date the model worked out from "end of next sprint" does '
              'not anchor anything; it starts as soon as it can');
      expect(ps.single.statedDue, DateTime(2027, 1, 15),
          reason: 'still carried, so the UI can show it alongside');
    });

    test('a date with basis absent is no date at all', () {
      final ps = propose([
        task('t1', dueDate: '2027-01-15', dateBasis: DateBasis.absent),
      ]);

      expect(ps.single.statedDue, isNull);
      expect(ps.single.start, monday);
    });
  });

  group('what is left out', () {
    test('finished work is not scheduled', () {
      final ps = propose([
        task('done', status: TaskStatus.done),
        task('todo'),
      ]);

      expect(ps.map((p) => p.taskId), ['todo'],
          reason: 'a plan for work that has finished is noise on the chart');
    });

    test('a note with no tasks proposes nothing', () {
      expect(propose(const []), isEmpty);
    });

    test('blocked and in-progress work is still scheduled', () {
      final ps = propose([
        task('blocked', status: TaskStatus.blocked),
        task('going', status: TaskStatus.inProgress),
      ]);

      expect(ps, hasLength(2),
          reason:
              'blocked work still has to happen, and in-progress work still '
              'has to finish');
    });
  });

  group('every proposal explains itself', () {
    test('because the UI has to be able to say why', () {
      final ps = propose([
        task('a', assignee: 'Priya'),
        task('b', dependsOn: ['a'], assignee: 'Priya'),
        task('c',
            dueDate: '2027-02-01',
            dateBasis: DateBasis.explicit,
            estimate: const Estimate(value: 2, unit: EstimateUnit.days)),
      ]);

      for (final p in ps) {
        expect(p.reason, isNotEmpty);
        expect(p.reason, contains('Takes'),
            reason: 'the duration is the part a person checks first');
      }
    });
  });
}
