/// Proposes when the work in a note could happen, for a person to accept or reject.
///
/// Nothing here schedules anything. It produces proposals, each with the reason behind
/// its dates, and the Gantt only ever receives what someone accepted — the same rule that
/// already governs that chart: nothing reaches it because a model found a date.
///
/// What this is not: it does not read anyone's calendar, so it cannot know when people
/// are free. It lays out the work that was discussed, from what the recording actually
/// said — estimates, dependencies, deadlines and owners. Scheduling a meeting against
/// real availability needs calendar access the app deliberately does not have, and that
/// two of its five platforms do not offer at all.
library;

import '../models/note_document.dart';

/// Why a proposal has the dates it has.
///
/// Carried rather than derived, because the UI has to be able to say it. A date someone
/// spoke aloud and a date this file worked out are not the same claim, and a person
/// accepting fifteen proposals in a row deserves to see which is which.
enum ScheduleBasis {
  /// A date was spoken aloud. The proposal keeps it and only fills in the other end.
  stated,

  /// Worked backwards from a deadline that was stated.
  deadline,

  /// Placed after everything it depends on had finished.
  afterBlockers,

  /// Placed where its owner was next free.
  ownerFree,

  /// Nothing constrained it, so it starts at the beginning of the window.
  unconstrained,
}

/// One task, with dates to accept or reject.
class ScheduleProposal {
  const ScheduleProposal({
    required this.taskId,
    required this.title,
    required this.start,
    required this.end,
    required this.basis,
    required this.reason,
    this.owner,
    this.dependsOn = const [],
    this.statedDue,
    this.inCycle = false,
  });

  final String taskId;
  final String title;

  /// Inclusive, both ends. A one-day task starts and ends on the same date, which is the
  /// convention the Gantt already stores for a milestone.
  final DateTime start;
  final DateTime end;

  final ScheduleBasis basis;

  /// One sentence, for the row the person reads before accepting.
  final String reason;

  final String? owner;
  final List<String> dependsOn;

  /// The deadline that was spoken, when there was one.
  final DateTime? statedDue;

  /// Whether this task's dependencies form a loop.
  ///
  /// A model asked for `dependsOn` will occasionally produce one. Scheduling still
  /// happens — refusing to propose anything because two of fifteen tasks cite each other
  /// helps nobody — but the proposal says so, because its order is arbitrary.
  final bool inCycle;

  /// Whether these dates miss a deadline that was actually spoken.
  ///
  /// Reported rather than fixed. Dependencies and a stated deadline can simply be
  /// incompatible, and quietly moving the deadline to make the arithmetic work would hide
  /// the one fact the person most needs: that the plan as discussed does not fit.
  bool get isLate => statedDue != null && end.isAfter(statedDue!);

  int get workingDays => WorkSchedule.workingDaysBetween(start, end);
}

/// Lays out a note's tasks.
class WorkSchedule {
  const WorkSchedule({
    this.hoursPerDay = 8,
    this.daysPerWeek = 5,
    this.defaultDays = 1,
    this.pointDays = 1,
  });

  /// For converting an estimate given in hours.
  final int hoursPerDay;

  /// For converting an estimate given in weeks. Five, not seven: a two-week estimate
  /// spoken in a meeting means ten working days, not fourteen calendar days.
  final int daysPerWeek;

  /// How long a task with no estimate is assumed to take.
  ///
  /// One day. Long enough to appear on a chart, short enough that a wrong guess is
  /// cheap to correct, and honest: the recording said nothing about how long this takes.
  final int defaultDays;

  /// Days per story point. One, documented rather than hidden: points are a team's own
  /// unit and no conversion is correct for everyone. Someone whose points mean something
  /// else will see the proposal and change it, which is the whole point of proposing.
  final int pointDays;

  /// Proposes dates for every task worth scheduling, in the order they will happen.
  ///
  /// [from] is the first day work may start, normally today. Tasks already reported done
  /// are skipped: a plan for work that has finished is noise on the chart.
  List<ScheduleProposal> propose(
    NoteDocument note, {
    required DateTime from,
  }) {
    final tasks = [
      for (final task in note.tasks)
        if (task.status != TaskStatus.done) task,
    ];
    if (tasks.isEmpty) return const [];

    final byId = {for (final task in tasks) task.id: task};
    final order = _ordered(tasks, byId);
    final cycles = _inCycles(tasks, byId);

    final finishedAt = <String, DateTime>{};
    final ownerFreeFrom = <String, DateTime>{};
    final start = _nextWorkingDay(_dateOnly(from));
    final proposals = <ScheduleProposal>[];

    for (final task in order) {
      final blockers = [
        for (final id in task.dependsOn)
          if (byId.containsKey(id) && finishedAt.containsKey(id)) id,
      ];

      var earliest = start;
      var basis = ScheduleBasis.unconstrained;

      for (final id in blockers) {
        final after = _nextWorkingDay(_addDays(finishedAt[id]!, 1));
        if (after.isAfter(earliest)) {
          earliest = after;
          basis = ScheduleBasis.afterBlockers;
        }
      }

      final owner = _ownerOf(task);
      if (owner != null) {
        final free = ownerFreeFrom[owner];
        if (free != null && free.isAfter(earliest)) {
          earliest = free;
          basis = ScheduleBasis.ownerFree;
        }
      }

      final length = _durationDays(task);
      final stated = _statedDue(task);

      DateTime begin;
      DateTime finish;
      if (task.dateBasis == DateBasis.explicit && stated != null) {
        // A spoken deadline anchors the finish. Work backwards, but never earlier than
        // the task is actually free to start — a proposal that begins before its
        // blockers are done is not a plan, it is a wish.
        final backwards = _subtractWorkingDays(stated, length - 1);
        begin = backwards.isBefore(earliest) ? earliest : backwards;
        finish = _addWorkingDays(begin, length - 1);
        basis = begin.isAfter(backwards)
            ? basis == ScheduleBasis.unconstrained
                ? ScheduleBasis.deadline
                : basis
            : ScheduleBasis.deadline;
      } else {
        begin = earliest;
        finish = _addWorkingDays(begin, length - 1);
        if (stated != null && basis == ScheduleBasis.unconstrained) {
          basis = ScheduleBasis.stated;
        }
      }

      finishedAt[task.id] = finish;
      if (owner != null) {
        ownerFreeFrom[owner] = _nextWorkingDay(_addDays(finish, 1));
      }

      final proposal = ScheduleProposal(
        taskId: task.id,
        title: task.title,
        start: begin,
        end: finish,
        basis: basis,
        owner: owner,
        dependsOn: blockers,
        statedDue: stated,
        inCycle: cycles.contains(task.id),
        reason: '',
      );
      proposals.add(_withReason(proposal, length, byId));
    }

    return proposals;
  }

  /// The sentence shown beside the dates.
  ///
  /// Built here rather than in the UI so the explanation and the arithmetic cannot drift
  /// apart: whatever decided the dates is what gets described.
  ScheduleProposal _withReason(
    ScheduleProposal p,
    int length,
    Map<String, NoteTask> byId,
  ) {
    final days = length == 1 ? 'a day' : '$length working days';
    final blockerNames = [
      for (final id in p.dependsOn) byId[id]?.title ?? id,
    ];
    final because = switch (p.basis) {
      ScheduleBasis.stated => 'A date for this was discussed.',
      ScheduleBasis.deadline =>
        'Worked back from the date that was given for it.',
      ScheduleBasis.afterBlockers => blockerNames.isEmpty
          ? 'Starts once what it depends on is finished.'
          : 'Starts after ${_list(blockerNames)}.',
      ScheduleBasis.ownerFree =>
        '${p.owner} is busy until then on earlier work here.',
      ScheduleBasis.unconstrained =>
        'Nothing it depends on, so it can start straight away.',
    };
    final late = p.isLate
        ? ' This misses the date that was given for it — the work it waits on '
            'does not leave room.'
        : '';
    final cycle = p.inCycle
        ? ' These tasks list each other as dependencies, so this order is a '
            'guess.'
        : '';
    return ScheduleProposal(
      taskId: p.taskId,
      title: p.title,
      start: p.start,
      end: p.end,
      basis: p.basis,
      owner: p.owner,
      dependsOn: p.dependsOn,
      statedDue: p.statedDue,
      inCycle: p.inCycle,
      reason: 'Takes $days. $because$late$cycle',
    );
  }

  static String _list(List<String> names) => switch (names.length) {
        0 => '',
        1 => names.single,
        2 => '${names[0]} and ${names[1]}',
        _ => '${names.take(names.length - 1).join(', ')} and ${names.last}',
      };

  /// How many working days a task is assumed to take, at least one.
  int _durationDays(NoteTask task) {
    final estimate = task.estimate;
    if (estimate == null) return defaultDays;
    final days = switch (estimate.unit) {
      EstimateUnit.hours => (estimate.value / hoursPerDay).ceil(),
      EstimateUnit.days => estimate.value.ceil(),
      EstimateUnit.weeks => (estimate.value * daysPerWeek).ceil(),
      EstimateUnit.points => (estimate.value * pointDays).ceil(),
    };
    return days < 1 ? 1 : days;
  }

  static String? _ownerOf(NoteTask task) => task.assigneeId ?? task.assigneeRaw;

  static DateTime? _statedDue(NoteTask task) {
    if (task.dateBasis == DateBasis.absent) return null;
    final raw = task.dueDate;
    if (raw == null) return null;
    final parsed = DateTime.tryParse(raw);
    return parsed == null ? null : _dateOnly(parsed);
  }

  /// Dependencies first, with ties broken by the order the note listed them.
  ///
  /// Kahn's algorithm, except that anything left over when it stalls is appended in note
  /// order rather than dropped. A cycle must not cost the person the tasks inside it.
  static List<NoteTask> _ordered(
    List<NoteTask> tasks,
    Map<String, NoteTask> byId,
  ) {
    final remaining = <String>{for (final t in tasks) t.id};
    final out = <NoteTask>[];
    final placed = <String>{};

    while (remaining.isNotEmpty) {
      final ready = [
        for (final task in tasks)
          if (remaining.contains(task.id) &&
              task.dependsOn.where(byId.containsKey).every(placed.contains))
            task,
      ];
      if (ready.isEmpty) {
        // Stalled: everything left is in or behind a cycle. Append in note order.
        for (final task in tasks) {
          if (remaining.contains(task.id)) {
            out.add(task);
            placed.add(task.id);
          }
        }
        break;
      }
      for (final task in ready) {
        out.add(task);
        placed.add(task.id);
        remaining.remove(task.id);
      }
    }
    return out;
  }

  /// Ids that cannot be reached in dependency order, i.e. are in or behind a loop.
  static Set<String> _inCycles(
    List<NoteTask> tasks,
    Map<String, NoteTask> byId,
  ) {
    final remaining = <String>{for (final t in tasks) t.id};
    final placed = <String>{};
    while (true) {
      final ready = [
        for (final id in remaining)
          if (byId[id]!
              .dependsOn
              .where(byId.containsKey)
              .every(placed.contains))
            id,
      ];
      if (ready.isEmpty) return remaining;
      remaining.removeAll(ready);
      placed.addAll(ready);
      if (remaining.isEmpty) return const {};
    }
  }

  // --- Calendar arithmetic ------------------------------------------------------
  //
  // Working days only. A chart that puts a one-day task on a Saturday is a chart nobody
  // believes, and the fix belongs here rather than in each caller.

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  static DateTime _addDays(DateTime d, int days) =>
      DateTime(d.year, d.month, d.day + days);

  static bool isWeekend(DateTime d) =>
      d.weekday == DateTime.saturday || d.weekday == DateTime.sunday;

  static DateTime _nextWorkingDay(DateTime d) {
    var out = _dateOnly(d);
    while (isWeekend(out)) {
      out = _addDays(out, 1);
    }
    return out;
  }

  static DateTime _addWorkingDays(DateTime from, int days) {
    var out = _nextWorkingDay(from);
    var left = days;
    while (left > 0) {
      out = _nextWorkingDay(_addDays(out, 1));
      left--;
    }
    return out;
  }

  static DateTime _subtractWorkingDays(DateTime from, int days) {
    var out = _dateOnly(from);
    while (isWeekend(out)) {
      out = _addDays(out, -1);
    }
    var left = days;
    while (left > 0) {
      out = _addDays(out, -1);
      while (isWeekend(out)) {
        out = _addDays(out, -1);
      }
      left--;
    }
    return out;
  }

  /// Inclusive count of working days from [start] to [end].
  static int workingDaysBetween(DateTime start, DateTime end) {
    if (end.isBefore(start)) return 0;
    var day = _dateOnly(start);
    final last = _dateOnly(end);
    var count = 0;
    while (!day.isAfter(last)) {
      if (!isWeekend(day)) count++;
      day = _addDays(day, 1);
    }
    return count;
  }
}
