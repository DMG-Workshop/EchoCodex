/// When a study item should come back, and what counts as having learned it.
///
/// Pure arithmetic over a review history, with no storage and no Flutter, so the schedule
/// is testable in milliseconds and the app layer only has to remember what this returns.
library;

/// How well a card went.
///
/// Two answers, not five. Every spaced-repetition scheme with a five-point scale needs
/// the grades to mean something consistent, and a person reviewing twelve cards after a
/// lecture will not calibrate "hard" against "good" the same way twice. "I knew it" and
/// "I didn't" are answerable without thinking, which is the only reason anyone keeps
/// doing it.
enum StudyGrade {
  /// Didn't know it. Comes back in this session's next pass.
  again,

  /// Knew it. Moves up a box.
  gotIt,
}

/// What is known about one study item.
///
/// [dueAt] of null means never reviewed, which reads as due — a new card is a card to
/// look at, and the alternative is a first review the app has to invent a date for.
class StudyState {
  const StudyState({
    this.box = 0,
    this.reviews = 0,
    this.lapses = 0,
    this.lastReviewedAt,
    this.dueAt,
  });

  /// How many correct answers in a row, capped at the last interval. The index into
  /// [StudyPlan.intervals].
  final int box;

  /// Total reviews, right or wrong. The honest denominator for "how much work has this
  /// card cost", which is not the same question as whether it is learned.
  final int reviews;

  /// How many times a correct streak was broken. A card with ten reviews and six lapses
  /// is not a card that is nearly learned, however high its box happens to be today.
  final int lapses;

  final DateTime? lastReviewedAt;
  final DateTime? dueAt;

  bool isDue(DateTime now) => dueAt == null || !dueAt!.isAfter(now);

  /// Whether this has been held for long enough to call learned.
  ///
  /// Three correct reviews in a row, which by [StudyPlan.intervals] means it survived a
  /// gap of a week. Earlier than that and "learned" would mostly mean "seen twice in one
  /// sitting", which is the claim cramming makes and sleep disproves.
  bool get isLearned => box >= StudyPlan.learnedBox;

  StudyState copyWith({
    int? box,
    int? reviews,
    int? lapses,
    DateTime? lastReviewedAt,
    DateTime? dueAt,
  }) =>
      StudyState(
        box: box ?? this.box,
        reviews: reviews ?? this.reviews,
        lapses: lapses ?? this.lapses,
        lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
        dueAt: dueAt ?? this.dueAt,
      );
}

/// The review schedule.
class StudyPlan {
  const StudyPlan._();

  /// How long a card rests after each consecutive correct answer.
  ///
  /// A Leitner ladder rather than SM-2. SM-2's ease factors are tuned by thousands of
  /// reviews across hundreds of cards; a recording's worth of flashcards is a dozen cards
  /// reviewed a handful of times, where the ease factor never leaves its initial value and
  /// all the arithmetic buys is a number nobody can explain. Fixed steps are predictable,
  /// and a person can see why a card came back today.
  static const List<Duration> intervals = [
    Duration(days: 1),
    Duration(days: 3),
    Duration(days: 7),
    Duration(days: 14),
    Duration(days: 30),
    Duration(days: 90),
  ];

  /// The box at which an item counts as learned — a week's gap survived.
  static const int learnedBox = 3;

  /// The state after answering [grade] at [now].
  ///
  /// A lapse drops one box rather than resetting to zero. Resetting is the classic
  /// Leitner rule and it is demoralising on material someone has genuinely mostly
  /// learned: one slip on a card held for a month should not put it back with the cards
  /// first seen this morning.
  static StudyState review(StudyState state, StudyGrade grade, DateTime now) {
    final correct = grade == StudyGrade.gotIt;
    final box = (correct ? state.box + 1 : state.box - 1)
        .clamp(0, intervals.length - 1);
    return StudyState(
      box: box,
      reviews: state.reviews + 1,
      lapses: state.lapses + (correct ? 0 : 1),
      lastReviewedAt: now,
      // A card just got wrong belongs in this session's next pass, not tomorrow's.
      // Tomorrow is what the next correct answer buys.
      dueAt: correct ? now.add(intervals[box]) : now,
    );
  }

  /// How an item is identified, given that nothing in the note has an id.
  ///
  /// Flashcards and quiz questions carry no identifier in the NoteDocument schema, and
  /// re-running the structuring stage rewrites the whole note — so an index into the list
  /// would silently reattach a month of review history to a different card the first time
  /// the model reordered them. The item's own prompt text is the only stable handle
  /// available, normalized so punctuation and spacing changes do not count as a new card.
  ///
  /// The trade is explicit: edit a card's front and its history starts over. That is the
  /// safe direction — losing the history of a card that changed beats claiming a card
  /// nobody has seen is learned.
  static String keyFor(String kind, String prompt) {
    final normalized = prompt
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return '$kind:$normalized';
  }
}

/// What the Study tab says at the top.
class StudyTally {
  const StudyTally({
    required this.total,
    required this.due,
    required this.learned,
  });

  /// Everything there is to study for this recording.
  final int total;

  /// How many are due now, including ones never looked at.
  final int due;

  final int learned;

  /// Counts [states] against the items that exist, so an item whose text changed is
  /// counted as new rather than as missing progress.
  factory StudyTally.of(
    Iterable<String> keys,
    Map<String, StudyState> states,
    DateTime now,
  ) {
    var due = 0;
    var learned = 0;
    var total = 0;
    for (final key in keys) {
      total++;
      final state = states[key] ?? const StudyState();
      if (state.isDue(now)) due++;
      if (state.isLearned) learned++;
    }
    return StudyTally(total: total, due: due, learned: learned);
  }

  bool get nothingDue => due == 0 && total > 0;
}
