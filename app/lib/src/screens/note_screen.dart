import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:transcript_core/transcript_core.dart';

import '../data/database.dart' as db;
import '../data/repository.dart';
import '../recording/desktop_playback.dart';
import '../recording/recording_controller.dart';
import 'package:intl/intl.dart';

import 'board_view.dart';
import 'export_sheet.dart';
import 'tag_sheet.dart';
import 'calendar_view.dart';
import 'gantt_entry_sheet.dart';
import 'timeline_view.dart';
import 'record_screen.dart';

/// One recording: its notes, its tasks, and the transcript underneath.
///
/// Three tabs rather than one scroll, because the three are read for different reasons —
/// the notes to catch up, the tasks to act, the transcript to check what was actually
/// said. Every item can be traced to the moment it came from.
class NoteScreen extends ConsumerWidget {
  const NoteScreen({super.key, required this.recordingId});

  final String recordingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recordings = ref.watch(recordingsProvider);

    return recordings.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('$e'))),
      data: (items) {
        final recording = items.where((r) => r.id == recordingId).firstOrNull;
        if (recording == null) {
          return const Scaffold(
            body: Center(child: Text('That recording is no longer here.')),
          );
        }
        return _NoteView(recording: recording);
      },
    );
  }
}

class _NoteView extends ConsumerWidget {
  const _NoteView({required this.recording});

  final db.Recording recording;

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete this recording?'),
            content: const Text(
                'The audio and its notes are removed from this device. This cannot '
                'be undone.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Keep'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Delete'),
              ),
            ],
          ),
        ) ??
        false;
    if (!confirmed || !context.mounted) return;

    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await ref.read(repositoryProvider).delete(recording.id);
    navigator.pop();
    messenger.showSnackBar(const SnackBar(content: Text('Recording deleted')));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final note = decodeNote(recording);
    // Off, the chart is gone everywhere rather than just from the tab bar: a
    // feature switch that leaves its buttons scattered through the notes has not
    // been switched off, it has been hidden.
    final gantt = ref.watch(settingsStoreProvider).workflowEnabled('ganttChart');

    final tabs = <String>[
      'Notes',
      'Tasks',
      if (gantt) 'Gantt',
      'Calendar',
      'Study',
      'Transcript',
    ];

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            recording.title.isEmpty ? 'Untitled recording' : recording.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          actions: [
            // Available whether or not a note exists: a recording still waiting to be
            // written is exactly the one worth filing before it gets lost in the list.
            IconButton(
              icon: const Icon(Icons.sell_outlined),
              tooltip: 'Tags and folder',
              onPressed: () => openTagSheet(context, ref, recording),
            ),
            if (note != null)
              IconButton(
                icon: const Icon(Icons.ios_share),
                tooltip: 'Export',
                onPressed: () => openExportSheet(
                  context,
                  note: note,
                  recording: recording,
                  recordedOn: DateFormat.yMMMd().format(recording.startedAt),
                ),
              ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Delete recording',
              onPressed: () => _confirmDelete(context, ref),
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [for (final tab in tabs) Tab(text: tab)],
          ),
        ),
        body: note == null
            ? const _NotStructuredYet()
            : LayoutBuilder(
                builder: (context, constraints) {
                  // A wide screen has room to read the notes and the plan at once, so
                  // the first tab becomes a split view there. Only the first: the wide
                  // layout used to replace the whole TabBarView, which left the tab bar
                  // rendered but inert — on a tablet, every tab after the first did
                  // nothing at all when tapped.
                  // A wide screen has room to read the notes and the plan at
                  // once, so the first tab becomes a split view there — but only
                  // when there is a plan to put beside them.
                  final wide = constraints.maxWidth >= 900 && gantt;
                  return TabBarView(children: [
                    if (wide)
                      _TabletOverview(note: note, recording: recording)
                    else
                      _NotesTab(note: note, recording: recording),
                    BoardView(recordingId: recording.id, note: note),
                    if (gantt)
                      TimelineView(recordingId: recording.id, note: note),
                    CalendarView(recordingId: recording.id, note: note),
                    _StudyTab(note: note, recordingId: recording.id),
                    _TranscriptTab(note: note, recording: recording),
                  ]);
                },
              ),
      ),
    );
  }
}

class _TabletOverview extends StatelessWidget {
  const _TabletOverview({required this.note, required this.recording});

  final NoteDocument note;
  final db.Recording recording;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(child: _NotesTab(note: note, recording: recording)),
          const VerticalDivider(width: 1),
          Expanded(
            child: TimelineView(recordingId: recording.id, note: note),
          ),
        ],
      );
}

class _NotStructuredYet extends StatelessWidget {
  const _NotStructuredYet();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.hourglass_empty,
                size: 40, color: theme.colorScheme.onSurfaceVariant),
            const SizedBox(height: 14),
            Text('No notes for this recording',
                style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              'The audio and any transcript are still saved. You can write notes from '
              'it again with a different service.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotesTab extends ConsumerWidget {
  const _NotesTab({required this.note, required this.recording});

  final NoteDocument note;
  final db.Recording recording;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
      children: [
        Text(note.meta.summary, style: theme.textTheme.bodyLarge),
        const SizedBox(height: 8),
        if (note.meta.extractionConfidence != ExtractionConfidence.high)
          _Caveat(
            text: note.meta.extractionConfidence == ExtractionConfidence.low
                ? 'The audio was hard to make out, so these notes may be incomplete.'
                : 'Parts of the audio were unclear.',
          ),
        for (final section in note.sections) ...[
          const SizedBox(height: 24),
          Text(section.heading, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final bullet in section.bullets)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('·  ', style: theme.textTheme.bodyLarge),
                  Expanded(
                      child: Text(bullet, style: theme.textTheme.bodyMedium)),
                  IconButton(
                    icon: const Icon(Icons.bookmark_add_outlined, size: 20),
                    tooltip: 'Save to Codex',
                    visualDensity: VisualDensity.compact,
                    onPressed: () async {
                      final messenger = ScaffoldMessenger.of(context);
                      await ref.read(repositoryProvider).createCodexNote(
                            bullet,
                            sourceRecordingId: recording.id,
                            sourceRecordingTitle: recording.title,
                          );
                      messenger.showSnackBar(
                        const SnackBar(content: Text('Saved to Codex')),
                      );
                    },
                  ),
                  // Beside the Codex button and deliberately the same shape: both turn
                  // a line of notes into something the user keeps, and neither happens
                  // on its own. The chart asks for more than the Codex does only
                  // because a bar cannot be drawn without dates.
                  if (ref
                      .watch(settingsStoreProvider)
                      .workflowEnabled('ganttChart'))
                    IconButton(
                    icon: const Icon(Icons.add_chart, size: 20),
                    tooltip: 'Add to Gantt',
                    visualDensity: VisualDensity.compact,
                    onPressed: () async {
                      final messenger = ScaffoldMessenger.of(context);
                      final added = await openGanttEntrySheet(
                        context,
                        ref,
                        recordingId: recording.id,
                        note: note,
                        initialTitle: bullet,
                      );
                      if (!added) return;
                      messenger.showSnackBar(
                        const SnackBar(content: Text('Added to the Gantt chart')),
                      );
                    },
                  ),
                ],
              ),
            ),
        ],
        if (note.decisions.isNotEmpty) ...[
          const SizedBox(height: 28),
          Text('Decisions', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final decision in note.decisions)
            _Cited(
              quote: decision.sourceRef.quote,
              child:
                  Text(decision.statement, style: theme.textTheme.bodyMedium),
            ),
        ],
        if (note.openQuestions.isNotEmpty) ...[
          const SizedBox(height: 28),
          Text('Open questions', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final question in note.openQuestions)
            _Cited(
              quote: question.sourceRef.quote,
              child: Text(question.question, style: theme.textTheme.bodyMedium),
            ),
        ],
        const SizedBox(height: 32),
        _PrivacyReport(recording: recording),
        _Provenance(recording: recording),
      ],
    );
  }
}

class _PrivacyReport extends StatelessWidget {
  const _PrivacyReport({required this.recording});

  final db.Recording recording;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final audio =
        recording.audioPath == null ? 'Not stored' : 'Stored on this device';
    final transcript =
        recording.transcriptText == null ? 'Not available' : 'Stored locally';
    final note =
        recording.noteJson == null ? 'Not generated' : 'Stored locally';
    final posture = recording.localOnly
        ? 'Local-only recording'
        : 'Provider configuration at recording time';
    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerHighest,
      child: ExpansionTile(
        leading: const Icon(Icons.privacy_tip_outlined),
        title: const Text('Privacy report'),
        subtitle: Text(posture),
        children: [
          ListTile(
            dense: true,
            title: const Text('Audio'),
            subtitle: Text(audio),
          ),
          ListTile(
            dense: true,
            title: const Text('Transcript'),
            subtitle: Text(transcript),
          ),
          ListTile(
            dense: true,
            title: const Text('Structured note'),
            subtitle: Text(note),
          ),
          ListTile(
            dense: true,
            title: const Text('Transcription provider'),
            subtitle: Text(recording.transcriptionProviderId ?? 'Unknown'),
          ),
          ListTile(
            dense: true,
            title: const Text('Note provider'),
            subtitle: Text(recording.structuringProviderId ?? 'Unknown'),
          ),
        ],
      ),
    );
  }
}

/// Key concepts, flashcards and a quiz — the study aids, when any were generated.
/// Study aids, with what has been reviewed and what is due.
///
/// Was a flat list of everything in note order, reset every time the tab was opened: a
/// person who answered twelve cards on Monday was shown the same twelve on Tuesday with
/// no record that Monday happened. The aids were being generated and then thrown away.
class _StudyTab extends ConsumerStatefulWidget {
  const _StudyTab({required this.note, required this.recordingId});

  final NoteDocument note;
  final String recordingId;

  @override
  ConsumerState<_StudyTab> createState() => _StudyTabState();
}

class _StudyTabState extends ConsumerState<_StudyTab> {
  /// Reviewing, rather than browsing. Off by default: opening the tab to read the key
  /// concepts is a different errand from sitting down to answer cards, and starting in
  /// review mode would ambush the first one with the second.
  bool _reviewing = false;

  /// What has been answered in this sitting, so a card graded "again" can come back
  /// without the list reshuffling under the finger that just tapped it.
  final List<String> _queue = [];
  int _position = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final note = widget.note;
    if (note.keyConcepts.isEmpty &&
        note.flashcards.isEmpty &&
        note.quiz.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.school_outlined,
                  size: 40, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(height: 14),
              Text('No study aids for this recording',
                  style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(
                'Turn on key concepts, flashcards or quizzes in Settings, then write '
                'the notes again.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ],
          ),
        ),
      );
    }

    final progress =
        ref.watch(studyProgressProvider(widget.recordingId)).valueOrNull ??
            const <String, StudyState>{};
    final keys = _answerableKeys(note);
    final tally = StudyTally.of(keys, progress, DateTime.now());

    if (_reviewing) {
      return _ReviewSession(
        note: note,
        recordingId: widget.recordingId,
        queue: _queue,
        position: _position,
        onAnswered: _onAnswered,
        onDone: () => setState(() => _reviewing = false),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
      children: [
        _StudyHeader(
          tally: tally,
          onReview: tally.due == 0
              ? null
              : () => setState(() {
                    _queue
                      ..clear()
                      ..addAll(keys.where((k) =>
                          (progress[k] ?? const StudyState())
                              .isDue(DateTime.now())));
                    _position = 0;
                    _reviewing = true;
                  }),
          onReset: tally.learned == 0 && tally.due == tally.total
              ? null
              : () => _confirmReset(context),
        ),
        const SizedBox(height: 20),
        if (note.keyConcepts.isNotEmpty) ...[
          Text('Key concepts', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final concept in note.keyConcepts)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(concept.term,
                      style: theme.textTheme.bodyLarge
                          ?.copyWith(fontWeight: FontWeight.w600)),
                  Text(concept.explanation, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
          const SizedBox(height: 20),
        ],
        if (note.flashcards.isNotEmpty) ...[
          Text('Flashcards', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final card in note.flashcards)
            _FlashcardTile(
              card: card,
              state: progress[StudyPlan.keyFor('flashcard', card.front)],
            ),
          const SizedBox(height: 20),
        ],
        if (note.quiz.isNotEmpty) ...[
          Text('Quiz', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (var i = 0; i < note.quiz.length; i++)
            _QuizTile(
              index: i + 1,
              question: note.quiz[i],
              state: progress[
                  StudyPlan.keyFor('quiz', note.quiz[i].question)],
            ),
        ],
      ],
    );
  }

  /// The items a review session can grade.
  ///
  /// Key concepts are excluded on purpose: there is no question to get right or wrong,
  /// so scheduling them would mean asking someone to self-grade a definition they are
  /// looking at. They stay as reference on this tab.
  static List<String> _answerableKeys(NoteDocument note) => [
        for (final card in note.flashcards)
          StudyPlan.keyFor('flashcard', card.front),
        for (final question in note.quiz)
          StudyPlan.keyFor('quiz', question.question),
      ];

  void _onAnswered(String key, StudyGrade grade) {
    unawaited(ref
        .read(repositoryProvider)
        .recordStudyReview(widget.recordingId, key, grade));
    setState(() {
      if (grade == StudyGrade.again) {
        // Back to the end of this sitting rather than straight back on screen: a card
        // answered wrong and immediately re-shown is answered from memory of the last
        // five seconds, which is the one thing spacing exists to prevent.
        _queue.add(key);
      }
      _position++;
      if (_position >= _queue.length) _reviewing = false;
    });
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Start this recording over?'),
        content: const Text(
            'Everything you have answered here is forgotten, and every card '
            'becomes due again. The cards themselves are not changed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Keep my progress'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Start over'),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      await ref.read(repositoryProvider).resetStudyProgress(widget.recordingId);
    }
  }
}

/// How much there is, how much is due, how much has stuck.
class _StudyHeader extends StatelessWidget {
  const _StudyHeader({
    required this.tally,
    required this.onReview,
    required this.onReset,
  });

  final StudyTally tally;
  final VoidCallback? onReview;
  final VoidCallback? onReset;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              // "You are up to date" and "there is nothing here" are different
              // sentences, and the empty case never reaches this widget.
              tally.nothingDue
                  ? 'Nothing due — you are up to date'
                  : '${tally.due} due of ${tally.total}',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              '${tally.learned} of ${tally.total} learned',
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                FilledButton.icon(
                  onPressed: onReview,
                  icon: const Icon(Icons.school_outlined),
                  label: Text(tally.due == 0
                      ? 'Nothing to review'
                      : 'Review ${tally.due}'),
                ),
                const Spacer(),
                if (onReset != null)
                  TextButton(
                    onPressed: onReset,
                    child: const Text('Start over'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// One card at a time, answered "Again" or "Got it".
class _ReviewSession extends StatefulWidget {
  const _ReviewSession({
    required this.note,
    required this.recordingId,
    required this.queue,
    required this.position,
    required this.onAnswered,
    required this.onDone,
  });

  final NoteDocument note;
  final String recordingId;
  final List<String> queue;
  final int position;
  final void Function(String key, StudyGrade grade) onAnswered;
  final VoidCallback onDone;

  @override
  State<_ReviewSession> createState() => _ReviewSessionState();
}

class _ReviewSessionState extends State<_ReviewSession> {
  bool _revealed = false;

  @override
  void didUpdateWidget(covariant _ReviewSession oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A new card starts hidden, or the answer to the next one is already on screen.
    if (oldWidget.position != widget.position) _revealed = false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (widget.position >= widget.queue.length) {
      return const SizedBox.shrink();
    }
    final key = widget.queue[widget.position];
    final prompt = _promptFor(key);
    final answer = _answerFor(key);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                '${widget.position + 1} of ${widget.queue.length}',
                style: theme.textTheme.labelMedium
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
              const Spacer(),
              TextButton(
                onPressed: widget.onDone,
                child: const Text('Stop'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(prompt, style: theme.textTheme.titleMedium),
                      if (_revealed) ...[
                        const Divider(height: 28),
                        Text(answer, style: theme.textTheme.bodyLarge),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (!_revealed)
            FilledButton(
              onPressed: () => setState(() => _revealed = true),
              child: const Text('Show the answer'),
            )
          else
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () =>
                        widget.onAnswered(key, StudyGrade.again),
                    child: const Text('Again'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () =>
                        widget.onAnswered(key, StudyGrade.gotIt),
                    child: const Text('Got it'),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  String _promptFor(String key) {
    for (final card in widget.note.flashcards) {
      if (StudyPlan.keyFor('flashcard', card.front) == key) return card.front;
    }
    for (final question in widget.note.quiz) {
      if (StudyPlan.keyFor('quiz', question.question) == key) {
        return question.question;
      }
    }
    return '';
  }

  String _answerFor(String key) {
    for (final card in widget.note.flashcards) {
      if (StudyPlan.keyFor('flashcard', card.front) == key) return card.back;
    }
    for (final question in widget.note.quiz) {
      if (StudyPlan.keyFor('quiz', question.question) == key) {
        final choices = question.choices;
        final correct = question.correctIndex;
        final chosen = correct >= 0 && correct < choices.length
            ? choices[correct]
            : '';
        return question.explanation == null
            ? chosen
            : '$chosen\n\n${question.explanation}';
      }
    }
    return '';
  }
}

class _FlashcardTile extends StatefulWidget {
  const _FlashcardTile({required this.card, this.state});

  final Flashcard card;

  /// What is known about this card, or null for one never answered. Shown so browsing
  /// the list says which cards have stuck — otherwise "learned" is a number in a header
  /// with nothing behind it.
  final StudyState? state;

  @override
  State<_FlashcardTile> createState() => _FlashcardTileState();
}

class _FlashcardTileState extends State<_FlashcardTile> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => setState(() => _revealed = !_revealed),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _revealed ? widget.card.back : widget.card.front,
                  style: theme.textTheme.bodyLarge,
                ),
              ),
              if (widget.state?.isLearned ?? false)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Tooltip(
                    message: 'Learned',
                    child: Icon(Icons.check_circle_outline,
                        size: 18, color: theme.colorScheme.primary),
                  ),
                ),
              Icon(_revealed ? Icons.visibility_off : Icons.visibility,
                  color: theme.colorScheme.onSurfaceVariant, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizTile extends StatefulWidget {
  const _QuizTile({required this.index, required this.question, this.state});

  final int index;
  final QuizQuestion question;
  final StudyState? state;

  @override
  State<_QuizTile> createState() => _QuizTileState();
}

class _QuizTileState extends State<_QuizTile> {
  int? _selected;
  bool _checked = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final correct = widget.question.correctIndex;

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text('${widget.index}. ${widget.question.question}',
                      style: theme.textTheme.bodyLarge),
                ),
                if (widget.state?.isLearned ?? false)
                  Tooltip(
                    message: 'Learned',
                    child: Icon(Icons.check_circle_outline,
                        size: 18, color: theme.colorScheme.primary),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            RadioGroup<int>(
              groupValue: _selected,
              onChanged:
                  _checked ? (_) {} : (v) => setState(() => _selected = v),
              child: Column(
                children: [
                  for (var i = 0; i < widget.question.choices.length; i++)
                    RadioListTile<int>(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      value: i,
                      title: Text(
                        widget.question.choices[i],
                        style: _checked
                            ? TextStyle(
                                color: i == correct
                                    ? theme.colorScheme.primary
                                    : (i == _selected
                                        ? theme.colorScheme.error
                                        : null),
                                fontWeight: i == correct
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              )
                            : null,
                      ),
                    ),
                ],
              ),
            ),
            if (!_checked)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _selected == null
                      ? null
                      : () => setState(() => _checked = true),
                  child: const Text('Check answer'),
                ),
              )
            else ...[
              const SizedBox(height: 4),
              Text(
                _selected == correct ? 'Correct.' : 'Not quite.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: _selected == correct
                      ? theme.colorScheme.primary
                      : theme.colorScheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (widget.question.explanation?.trim().isNotEmpty == true)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(widget.question.explanation!,
                      style: theme.textTheme.bodySmall),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TranscriptTab extends ConsumerStatefulWidget {
  const _TranscriptTab({required this.note, required this.recording});

  final NoteDocument note;
  final db.Recording recording;

  @override
  ConsumerState<_TranscriptTab> createState() => _TranscriptTabState();
}

class _TranscriptTabState extends ConsumerState<_TranscriptTab> {
  bool _showRaw = false;
  Map<String, String> _editedNames = const {};

  AudioPlayer? _player;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  bool _playing = false;
  StreamSubscription<Duration>? _positionSub;
  StreamSubscription<Duration?>? _durationSub;
  StreamSubscription<PlayerState>? _playerStateSub;

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  @override
  void didUpdateWidget(covariant _TranscriptTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A segment edit rewrites the recording row, which re-emits from the same watched
    // stream this widget rebuilds from — reload only if the audio itself changed, or a
    // routine correction would restart playback from zero every time.
    if (oldWidget.recording.audioPath != widget.recording.audioPath) {
      _teardownPlayer();
      _initPlayer();
    }
  }

  void _initPlayer() {
    final path = widget.recording.audioPath;
    if (path == null) return;
    // just_audio ships implementations for Android, iOS and macOS only. On Linux and
    // Windows, constructing the player reaches an unimplemented platform channel —
    // so the tab that shows the transcript would fail on the way in, taking the
    // readable transcript down with the playback nobody could have had anyway.
    if (audioPlaybackUnavailable() != null) return;
    final player = AudioPlayer();
    _player = player;
    _positionSub = player.positionStream.listen((position) {
      if (mounted) setState(() => _position = position);
    });
    _durationSub = player.durationStream.listen((duration) {
      if (mounted) setState(() => _duration = duration ?? Duration.zero);
    });
    _playerStateSub = player.playerStateStream.listen((state) {
      if (mounted) setState(() => _playing = state.playing);
    });
    unawaited(player.setFilePath(path).catchError((Object _, StackTrace __) {
      // The file may have been moved or deleted since the recording was made; the
      // transcript is still readable, it just cannot be played back or highlighted.
      return null;
    }));
  }

  void _teardownPlayer() {
    unawaited(_positionSub?.cancel());
    unawaited(_durationSub?.cancel());
    unawaited(_playerStateSub?.cancel());
    unawaited(_player?.dispose());
    _player = null;
    _position = Duration.zero;
    _duration = Duration.zero;
    _playing = false;
  }

  @override
  void dispose() {
    _teardownPlayer();
    super.dispose();
  }

  Future<void> _togglePlay() async {
    final player = _player;
    if (player == null) return;
    if (player.playing) {
      await player.pause();
    } else {
      await player.play();
    }
  }

  /// Jumps playback to a tapped segment and starts it — the natural gesture when
  /// listening back to check what was actually said around one line.
  Future<void> _seekTo(int ms) async {
    final player = _player;
    if (player == null) return;
    await player.seek(Duration(milliseconds: ms));
    if (!player.playing) await player.play();
  }

  int _activeSegmentIndex(List<_SpeakerSegment> segments) {
    if (_player == null) return -1;
    final ms = _position.inMilliseconds;
    for (var i = 0; i < segments.length; i++) {
      if (ms >= segments[i].startMs && ms < segments[i].endMs) return i;
    }
    return -1;
  }

  /// Corrects a single misheard word or line — typically caught while listening back,
  /// hence living right next to the playback controls rather than in a bulk editor.
  Future<void> _editSegment(int index, _SpeakerSegment segment) async {
    final controller = TextEditingController(text: segment.text);
    final text = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Correct this line'),
        content: TextField(
          controller: controller,
          maxLines: null,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.dispose());
    if (text == null || text.isEmpty || text == segment.text || !mounted) return;
    await ref
        .read(repositoryProvider)
        .updateTranscriptSegment(widget.recording.id, index, text);
  }

  List<_SpeakerSegment> get _segments {
    final raw = widget.recording.transcriptSegmentsJson;
    if (raw == null) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return decoded.whereType<Map>().map((item) {
        return _SpeakerSegment(
          startMs: item['startMs'] as int? ?? 0,
          endMs: item['endMs'] as int? ?? 0,
          text: item['text'] as String? ?? '',
          speaker: item['speaker'] as String?,
        );
      }).toList();
    } on Object {
      return const [];
    }
  }

  Map<String, String> get _speakerNames {
    final raw = widget.recording.speakerNamesJson;
    if (raw == null) return _editedNames;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return _editedNames;
      return {
        ...decoded.map((key, value) => MapEntry('$key', '$value')),
        ..._editedNames,
      };
    } on Object {
      return _editedNames;
    }
  }

  Future<void> _editSpeakerNames() async {
    final labels = _segments
        .map((segment) => segment.speaker)
        .whereType<String>()
        .toSet()
        .toList();
    if (labels.isEmpty) return;

    // Read before opening: the dialog should already know who has been named
    // before rather than popping suggestions in after it is on screen.
    final known = await ref.read(repositoryProvider).knownSpeakerNames();
    if (!mounted) return;

    final names = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) => _NameSpeakersDialog(
        labels: labels,
        current: _speakerNames,
        knownNames: known,
      ),
    );
    if (names == null || !mounted) return;
    setState(() => _editedNames = names);
    await ref
        .read(repositoryProvider)
        .saveSpeakerNames(widget.recording.id, names);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final raw = widget.recording.transcriptText;
    final cleaned = widget.recording.cleanedTranscriptText;

    if (raw == null && cleaned == null) {
      return _CitedTranscript(note: widget.note);
    }

    final showingRaw = _showRaw || cleaned == null;
    final text = (showingRaw ? raw : cleaned) ?? raw ?? '';
    final segments = showingRaw ? _segments : const <_SpeakerSegment>[];
    final hasSpeakerLabels = segments.any((segment) => segment.speaker != null);
    final activeIndex = _activeSegmentIndex(segments);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 12, 0),
          child: Row(
            children: [
              if (cleaned != null)
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: false, label: Text('Cleaned')),
                    ButtonSegment(value: true, label: Text('Raw')),
                  ],
                  selected: {showingRaw},
                  onSelectionChanged: (s) => setState(() => _showRaw = s.first),
                ),
              if (hasSpeakerLabels) ...[
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.people_outline),
                  tooltip: 'Edit speaker names',
                  onPressed: _editSpeakerNames,
                ),
              ],
            ],
          ),
        ),
        if (_player == null &&
            widget.recording.audioPath != null &&
            audioPlaybackUnavailable() != null)
          _NoPlaybackHere(reason: audioPlaybackUnavailable()!),
        if (_player != null)
          _PlaybackBar(
            position: _position,
            duration: _duration,
            playing: _playing,
            onTogglePlay: _togglePlay,
            onSeek: (d) => _seekTo(d.inMilliseconds),
          ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
            child: segments.isNotEmpty
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < segments.length; i++)
                        _SegmentTile(
                          segment: segments[i],
                          speakerLabel: segments[i].speaker == null
                              ? null
                              : _speakerNames[segments[i].speaker] ??
                                  segments[i].speaker,
                          active: i == activeIndex,
                          canPlay: _player != null,
                          onTap: _player == null
                              ? null
                              : () => _seekTo(segments[i].startMs),
                          onEdit: () => _editSegment(i, segments[i]),
                        ),
                    ],
                  )
                : SelectableText(
                    text.isEmpty ? 'No transcript was stored.' : text,
                    style: theme.textTheme.bodyMedium,
                  ),
          ),
        ),
      ],
    );
  }
}

class _SpeakerSegment {
  const _SpeakerSegment({
    required this.startMs,
    required this.endMs,
    required this.text,
    this.speaker,
  });

  final int startMs;
  final int endMs;
  final String text;
  final String? speaker;
}

/// Play/pause plus a scrub bar. Only shown once a player was actually created — a
/// recording missing its audio file still reads its transcript, it just cannot be
/// scrubbed or highlighted against it.
class _PlaybackBar extends StatelessWidget {
  const _PlaybackBar({
    required this.position,
    required this.duration,
    required this.playing,
    required this.onTogglePlay,
    required this.onSeek,
  });

  final Duration position;
  final Duration duration;
  final bool playing;
  final VoidCallback onTogglePlay;
  final ValueChanged<Duration> onSeek;

  @override
  Widget build(BuildContext context) {
    final totalMs = duration.inMilliseconds;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 20, 0),
      child: Row(
        children: [
          IconButton(
            icon: Icon(playing ? Icons.pause_circle_filled : Icons.play_circle_fill),
            iconSize: 32,
            tooltip: playing ? 'Pause' : 'Play',
            onPressed: onTogglePlay,
          ),
          Expanded(
            child: Slider(
              value: totalMs == 0
                  ? 0
                  : position.inMilliseconds.clamp(0, totalMs).toDouble(),
              max: totalMs == 0 ? 1 : totalMs.toDouble(),
              onChanged: totalMs == 0
                  ? null
                  : (value) => onSeek(Duration(milliseconds: value.round())),
            ),
          ),
          Text(
            '${formatDuration(position)} / ${formatDuration(duration)}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

/// One transcript line: highlighted while playback is inside it, tappable to jump
/// playback there, and editable in place to fix a misheard word without re-running
/// transcription.
class _SegmentTile extends StatelessWidget {
  const _SegmentTile({
    required this.segment,
    required this.speakerLabel,
    required this.active,
    required this.canPlay,
    required this.onTap,
    required this.onEdit,
  });

  final _SpeakerSegment segment;
  final String? speakerLabel;
  final bool active;
  final bool canPlay;
  final VoidCallback? onTap;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final timestamp = formatDuration(Duration(milliseconds: segment.startMs));

    return Semantics(
      label: 'Transcript segment at $timestamp',
      child: Material(
        color: active
            ? theme.colorScheme.primaryContainer
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SelectableText(
                    '$timestamp  '
                    '${speakerLabel == null ? '' : '$speakerLabel: '}'
                    '${segment.text}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  tooltip: 'Correct this line',
                  onPressed: onEdit,
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The pre-Phase-2 reading view: what could be reconstructed from the note's cited
/// spans, for a recording made before the full transcript was stored alongside it.
class _CitedTranscript extends StatelessWidget {
  const _CitedTranscript({required this.note});

  final NoteDocument note;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final refs = [
      ...note.sections.map((s) => (s.sourceRef, s.heading)),
      ...note.decisions.map((d) => (d.sourceRef, d.statement)),
      ...note.tasks.map((t) => (t.sourceRef, t.title)),
    ]..sort((a, b) => (a.$1.startMs ?? 0).compareTo(b.$1.startMs ?? 0));

    if (refs.isEmpty) {
      return const Center(child: Text('No transcript was stored.'));
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
      itemCount: refs.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, i) {
        final (ref, label) = refs[i];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _timestamp(ref.startMs),
              style: theme.textTheme.labelSmall
                  ?.copyWith(color: theme.colorScheme.primary),
            ),
            const SizedBox(height: 4),
            Text('“${ref.quote}”', style: theme.textTheme.bodyMedium),
            const SizedBox(height: 2),
            Text(label,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ],
        );
      },
    );
  }

  static String _timestamp(int? ms) =>
      ms == null ? '—' : formatDuration(Duration(milliseconds: ms));
}

/// Shows the words an item was drawn from. Provenance is the whole reason the schema
/// requires a quote, so the UI shows it rather than hiding it behind a tap.
class _Cited extends StatelessWidget {
  const _Cited({required this.quote, required this.child});

  final String quote;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          child,
          const SizedBox(height: 3),
          Text(
            '“$quote”',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}

class _Caveat extends StatelessWidget {
  const _Caveat({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.tertiaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(text, style: theme.textTheme.bodySmall),
    );
  }
}

/// Which services produced this note, and what it cost.
///
/// Users spending their own API credit are owed both. Token counts are always shown
/// because they are measured; a dollar figure appears only where a rate is actually
/// known, since a guessed price is believed and prices change without warning.
class _Provenance extends StatelessWidget {
  const _Provenance({required this.recording});

  final db.Recording recording;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final estimate = Pricing.withSeededRates().estimate(
      model: recording.structuringModel,
      inputTokens: recording.inputTokens ?? 0,
      outputTokens: recording.outputTokens ?? 0,
    );

    final services = [
      if (recording.transcriptionProviderId != null)
        'Transcribed by ${recording.transcriptionProviderId}',
      if (recording.structuringProviderId != null)
        'written by ${recording.structuringProviderId}',
    ].join(' · ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(color: theme.colorScheme.outlineVariant),
        const SizedBox(height: 10),
        Text(
          services,
          style: theme.textTheme.bodySmall
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        if (recording.inputTokens != null) ...[
          const SizedBox(height: 6),
          Row(
            children: [
              Text(
                estimate.formattedTokens,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              if (estimate.hasPrice) ...[
                Text(' · ',
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                Text(
                  estimate.formattedDollars,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.primary),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}


/// Names the voices in one recording, offering whoever has been named before.
///
/// Diarization labels are per-recording, so the same person is SPEAKER_01 in one
/// meeting and SPEAKER_02 in the next. The suggestions are what makes that bearable —
/// but they are only suggestions. Nothing is matched to a voice automatically: the app
/// has no idea whether this SPEAKER_01 is the same person as last week's, and guessing
/// would attribute decisions to people who never made them.
class _NameSpeakersDialog extends StatefulWidget {
  const _NameSpeakersDialog({
    required this.labels,
    required this.current,
    required this.knownNames,
  });

  final List<String> labels;
  final Map<String, String> current;
  final List<String> knownNames;

  @override
  State<_NameSpeakersDialog> createState() => _NameSpeakersDialogState();
}

class _NameSpeakersDialogState extends State<_NameSpeakersDialog> {
  late final Map<String, TextEditingController> _controllers = {
    for (final label in widget.labels)
      label: TextEditingController(text: widget.current[label] ?? label),
  };

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  /// Names still worth offering for [label].
  ///
  /// Excludes names already given to another voice — one person cannot be two of the
  /// speakers in the same conversation — and the name this voice already has, where
  /// the chip would do nothing but take up room.
  List<String> _availableFor(String label) {
    final taken = {
      for (final entry in _controllers.entries) entry.value.text.trim(),
    };
    return [
      for (final name in widget.knownNames)
        if (!taken.contains(name)) name,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      title: const Text('Name speakers'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final label in widget.labels) ...[
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: TextField(
                  controller: _controllers[label],
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(labelText: label),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              if (_availableFor(label).isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      for (final name in _availableFor(label).take(6))
                        ActionChip(
                          visualDensity: VisualDensity.compact,
                          label: Text(name, style: theme.textTheme.labelMedium),
                          onPressed: () => setState(() {
                            _controllers[label]!.text = name;
                          }),
                        ),
                    ],
                  ),
                )
              else
                const SizedBox(height: 8),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, {
            for (final label in widget.labels)
              label: _controllers[label]!.text.trim().isEmpty
                  ? label
                  : _controllers[label]!.text.trim(),
          }),
          child: const Text('Save'),
        ),
      ],
    );
  }
}


/// Says why there is no play button, rather than leaving a gap.
///
/// The audio is still on disk and still exported; only playing it back inside the app is
/// missing. A user who recorded something and then cannot find the play control is owed
/// that distinction — and, where there is something they can do about it, the sentence
/// that says what. The reason comes from [audioPlaybackUnavailable] rather than being
/// decided here, so this widget has no platform knowledge in it.
class _NoPlaybackHere extends StatelessWidget {
  const _NoPlaybackHere({required this.reason});

  final String reason;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
      child: Row(
        children: [
          Icon(Icons.volume_off_outlined,
              size: 16, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              reason,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}
