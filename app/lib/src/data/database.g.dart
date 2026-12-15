// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $RecordingsTable extends Recordings
    with TableInfo<$RecordingsTable, Recording> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecordingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
      'started_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _durationMsMeta =
      const VerificationMeta('durationMs');
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
      'duration_ms', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _audioPathMeta =
      const VerificationMeta('audioPath');
  @override
  late final GeneratedColumn<String> audioPath = GeneratedColumn<String>(
      'audio_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _transcriptionProviderIdMeta =
      const VerificationMeta('transcriptionProviderId');
  @override
  late final GeneratedColumn<String> transcriptionProviderId =
      GeneratedColumn<String>('transcription_provider_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _structuringProviderIdMeta =
      const VerificationMeta('structuringProviderId');
  @override
  late final GeneratedColumn<String> structuringProviderId =
      GeneratedColumn<String>('structuring_provider_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _structuringModelMeta =
      const VerificationMeta('structuringModel');
  @override
  late final GeneratedColumn<String> structuringModel = GeneratedColumn<String>(
      'structuring_model', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _noteJsonMeta =
      const VerificationMeta('noteJson');
  @override
  late final GeneratedColumn<String> noteJson = GeneratedColumn<String>(
      'note_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _noteSchemaVersionMeta =
      const VerificationMeta('noteSchemaVersion');
  @override
  late final GeneratedColumn<String> noteSchemaVersion =
      GeneratedColumn<String>('note_schema_version', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _promptVersionMeta =
      const VerificationMeta('promptVersion');
  @override
  late final GeneratedColumn<String> promptVersion = GeneratedColumn<String>(
      'prompt_version', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _inputTokensMeta =
      const VerificationMeta('inputTokens');
  @override
  late final GeneratedColumn<int> inputTokens = GeneratedColumn<int>(
      'input_tokens', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _outputTokensMeta =
      const VerificationMeta('outputTokens');
  @override
  late final GeneratedColumn<int> outputTokens = GeneratedColumn<int>(
      'output_tokens', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _transcriptTextMeta =
      const VerificationMeta('transcriptText');
  @override
  late final GeneratedColumn<String> transcriptText = GeneratedColumn<String>(
      'transcript_text', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _transcriptSegmentsJsonMeta =
      const VerificationMeta('transcriptSegmentsJson');
  @override
  late final GeneratedColumn<String> transcriptSegmentsJson =
      GeneratedColumn<String>('transcript_segments_json', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _speakerNamesJsonMeta =
      const VerificationMeta('speakerNamesJson');
  @override
  late final GeneratedColumn<String> speakerNamesJson = GeneratedColumn<String>(
      'speaker_names_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _cleanedTranscriptTextMeta =
      const VerificationMeta('cleanedTranscriptText');
  @override
  late final GeneratedColumn<String> cleanedTranscriptText =
      GeneratedColumn<String>('cleaned_transcript_text', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _priorityMeta =
      const VerificationMeta('priority');
  @override
  late final GeneratedColumn<bool> priority = GeneratedColumn<bool>(
      'priority', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("priority" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _localOnlyMeta =
      const VerificationMeta('localOnly');
  @override
  late final GeneratedColumn<bool> localOnly = GeneratedColumn<bool>(
      'local_only', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("local_only" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _templateIdMeta =
      const VerificationMeta('templateId');
  @override
  late final GeneratedColumn<String> templateId = GeneratedColumn<String>(
      'template_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _languageMeta =
      const VerificationMeta('language');
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
      'language', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _folderMeta = const VerificationMeta('folder');
  @override
  late final GeneratedColumn<String> folder = GeneratedColumn<String>(
      'folder', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        startedAt,
        durationMs,
        audioPath,
        transcriptionProviderId,
        structuringProviderId,
        structuringModel,
        noteJson,
        noteSchemaVersion,
        promptVersion,
        inputTokens,
        outputTokens,
        transcriptText,
        transcriptSegmentsJson,
        speakerNamesJson,
        cleanedTranscriptText,
        priority,
        localOnly,
        templateId,
        language,
        folder
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recordings';
  @override
  VerificationContext validateIntegrity(Insertable<Recording> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
          _durationMsMeta,
          durationMs.isAcceptableOrUnknown(
              data['duration_ms']!, _durationMsMeta));
    }
    if (data.containsKey('audio_path')) {
      context.handle(_audioPathMeta,
          audioPath.isAcceptableOrUnknown(data['audio_path']!, _audioPathMeta));
    }
    if (data.containsKey('transcription_provider_id')) {
      context.handle(
          _transcriptionProviderIdMeta,
          transcriptionProviderId.isAcceptableOrUnknown(
              data['transcription_provider_id']!,
              _transcriptionProviderIdMeta));
    }
    if (data.containsKey('structuring_provider_id')) {
      context.handle(
          _structuringProviderIdMeta,
          structuringProviderId.isAcceptableOrUnknown(
              data['structuring_provider_id']!, _structuringProviderIdMeta));
    }
    if (data.containsKey('structuring_model')) {
      context.handle(
          _structuringModelMeta,
          structuringModel.isAcceptableOrUnknown(
              data['structuring_model']!, _structuringModelMeta));
    }
    if (data.containsKey('note_json')) {
      context.handle(_noteJsonMeta,
          noteJson.isAcceptableOrUnknown(data['note_json']!, _noteJsonMeta));
    }
    if (data.containsKey('note_schema_version')) {
      context.handle(
          _noteSchemaVersionMeta,
          noteSchemaVersion.isAcceptableOrUnknown(
              data['note_schema_version']!, _noteSchemaVersionMeta));
    }
    if (data.containsKey('prompt_version')) {
      context.handle(
          _promptVersionMeta,
          promptVersion.isAcceptableOrUnknown(
              data['prompt_version']!, _promptVersionMeta));
    }
    if (data.containsKey('input_tokens')) {
      context.handle(
          _inputTokensMeta,
          inputTokens.isAcceptableOrUnknown(
              data['input_tokens']!, _inputTokensMeta));
    }
    if (data.containsKey('output_tokens')) {
      context.handle(
          _outputTokensMeta,
          outputTokens.isAcceptableOrUnknown(
              data['output_tokens']!, _outputTokensMeta));
    }
    if (data.containsKey('transcript_text')) {
      context.handle(
          _transcriptTextMeta,
          transcriptText.isAcceptableOrUnknown(
              data['transcript_text']!, _transcriptTextMeta));
    }
    if (data.containsKey('transcript_segments_json')) {
      context.handle(
          _transcriptSegmentsJsonMeta,
          transcriptSegmentsJson.isAcceptableOrUnknown(
              data['transcript_segments_json']!, _transcriptSegmentsJsonMeta));
    }
    if (data.containsKey('speaker_names_json')) {
      context.handle(
          _speakerNamesJsonMeta,
          speakerNamesJson.isAcceptableOrUnknown(
              data['speaker_names_json']!, _speakerNamesJsonMeta));
    }
    if (data.containsKey('cleaned_transcript_text')) {
      context.handle(
          _cleanedTranscriptTextMeta,
          cleanedTranscriptText.isAcceptableOrUnknown(
              data['cleaned_transcript_text']!, _cleanedTranscriptTextMeta));
    }
    if (data.containsKey('priority')) {
      context.handle(_priorityMeta,
          priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta));
    }
    if (data.containsKey('local_only')) {
      context.handle(_localOnlyMeta,
          localOnly.isAcceptableOrUnknown(data['local_only']!, _localOnlyMeta));
    }
    if (data.containsKey('template_id')) {
      context.handle(
          _templateIdMeta,
          templateId.isAcceptableOrUnknown(
              data['template_id']!, _templateIdMeta));
    }
    if (data.containsKey('language')) {
      context.handle(_languageMeta,
          language.isAcceptableOrUnknown(data['language']!, _languageMeta));
    }
    if (data.containsKey('folder')) {
      context.handle(_folderMeta,
          folder.isAcceptableOrUnknown(data['folder']!, _folderMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Recording map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Recording(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}started_at'])!,
      durationMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_ms'])!,
      audioPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}audio_path']),
      transcriptionProviderId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}transcription_provider_id']),
      structuringProviderId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}structuring_provider_id']),
      structuringModel: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}structuring_model']),
      noteJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note_json']),
      noteSchemaVersion: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}note_schema_version']),
      promptVersion: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}prompt_version']),
      inputTokens: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}input_tokens']),
      outputTokens: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}output_tokens']),
      transcriptText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}transcript_text']),
      transcriptSegmentsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}transcript_segments_json']),
      speakerNamesJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}speaker_names_json']),
      cleanedTranscriptText: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}cleaned_transcript_text']),
      priority: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}priority'])!,
      localOnly: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}local_only'])!,
      templateId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}template_id']),
      language: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}language']),
      folder: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}folder']),
    );
  }

  @override
  $RecordingsTable createAlias(String alias) {
    return $RecordingsTable(attachedDatabase, alias);
  }
}

class Recording extends DataClass implements Insertable<Recording> {
  final String id;
  final String title;
  final DateTime startedAt;
  final int durationMs;

  /// Path to the compressed copy kept for playback. The working PCM is deleted once
  /// every chunk reaches a terminal state.
  final String? audioPath;
  final String? transcriptionProviderId;
  final String? structuringProviderId;

  /// The model that actually produced the note, as the provider reported it. The
  /// provider id alone says nothing about the rate, so the cost meter prices on this.
  final String? structuringModel;

  /// The note document as returned, so a schema change never orphans an old note.
  final String? noteJson;
  final String? noteSchemaVersion;
  final String? promptVersion;
  final int? inputTokens;
  final int? outputTokens;

  /// The assembled transcript exactly as spoken, before any cleanup. Kept even when
  /// [cleanedTranscriptText] exists, so nothing the user said is ever only reachable
  /// through an edited version of it.
  final String? transcriptText;

  /// Timestamped transcript segments, including provider speaker labels.
  final String? transcriptSegmentsJson;

  /// User-edited names keyed by the provider's speaker label.
  final String? speakerNamesJson;

  /// [transcriptText] with filler words and stutters removed, when the punctuation and
  /// filler cleanup workflow feature is on. Null when the feature is off or cleanup has
  /// not run for this recording.
  final String? cleanedTranscriptText;

  /// Marked to jump the backlog when several recordings are waiting to be transcribed —
  /// see the priority transcription queue workflow feature.
  final bool priority;

  /// When true, this recording may only use on-device or user-owned local providers.
  final bool localOnly;

  /// The template used to structure this recording, if any.
  final String? templateId;

  /// BCP-47 override for this recording only, e.g. 'es-ES'. Null falls back to the
  /// global transcription language setting — set here when the auto-detected or
  /// default language turned out wrong for this particular recording.
  final String? language;

  /// Where the user filed this, as a path like `Work/Standups`, or null for unfiled.
  ///
  /// A path on the row rather than a folders table with parent ids. Folders here are
  /// exactly one thing — a place a recording sits, one at a time — and a string gives
  /// that plus nesting for nothing. The folder list is a `SELECT DISTINCT`, creating one
  /// is typing a name, and renaming one is an update over a prefix. A table would add
  /// three joins and an empty-folder lifecycle to maintain, for a feature whose whole job
  /// is being simpler than tags.
  final String? folder;
  const Recording(
      {required this.id,
      required this.title,
      required this.startedAt,
      required this.durationMs,
      this.audioPath,
      this.transcriptionProviderId,
      this.structuringProviderId,
      this.structuringModel,
      this.noteJson,
      this.noteSchemaVersion,
      this.promptVersion,
      this.inputTokens,
      this.outputTokens,
      this.transcriptText,
      this.transcriptSegmentsJson,
      this.speakerNamesJson,
      this.cleanedTranscriptText,
      required this.priority,
      required this.localOnly,
      this.templateId,
      this.language,
      this.folder});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['duration_ms'] = Variable<int>(durationMs);
    if (!nullToAbsent || audioPath != null) {
      map['audio_path'] = Variable<String>(audioPath);
    }
    if (!nullToAbsent || transcriptionProviderId != null) {
      map['transcription_provider_id'] =
          Variable<String>(transcriptionProviderId);
    }
    if (!nullToAbsent || structuringProviderId != null) {
      map['structuring_provider_id'] = Variable<String>(structuringProviderId);
    }
    if (!nullToAbsent || structuringModel != null) {
      map['structuring_model'] = Variable<String>(structuringModel);
    }
    if (!nullToAbsent || noteJson != null) {
      map['note_json'] = Variable<String>(noteJson);
    }
    if (!nullToAbsent || noteSchemaVersion != null) {
      map['note_schema_version'] = Variable<String>(noteSchemaVersion);
    }
    if (!nullToAbsent || promptVersion != null) {
      map['prompt_version'] = Variable<String>(promptVersion);
    }
    if (!nullToAbsent || inputTokens != null) {
      map['input_tokens'] = Variable<int>(inputTokens);
    }
    if (!nullToAbsent || outputTokens != null) {
      map['output_tokens'] = Variable<int>(outputTokens);
    }
    if (!nullToAbsent || transcriptText != null) {
      map['transcript_text'] = Variable<String>(transcriptText);
    }
    if (!nullToAbsent || transcriptSegmentsJson != null) {
      map['transcript_segments_json'] =
          Variable<String>(transcriptSegmentsJson);
    }
    if (!nullToAbsent || speakerNamesJson != null) {
      map['speaker_names_json'] = Variable<String>(speakerNamesJson);
    }
    if (!nullToAbsent || cleanedTranscriptText != null) {
      map['cleaned_transcript_text'] = Variable<String>(cleanedTranscriptText);
    }
    map['priority'] = Variable<bool>(priority);
    map['local_only'] = Variable<bool>(localOnly);
    if (!nullToAbsent || templateId != null) {
      map['template_id'] = Variable<String>(templateId);
    }
    if (!nullToAbsent || language != null) {
      map['language'] = Variable<String>(language);
    }
    if (!nullToAbsent || folder != null) {
      map['folder'] = Variable<String>(folder);
    }
    return map;
  }

  RecordingsCompanion toCompanion(bool nullToAbsent) {
    return RecordingsCompanion(
      id: Value(id),
      title: Value(title),
      startedAt: Value(startedAt),
      durationMs: Value(durationMs),
      audioPath: audioPath == null && nullToAbsent
          ? const Value.absent()
          : Value(audioPath),
      transcriptionProviderId: transcriptionProviderId == null && nullToAbsent
          ? const Value.absent()
          : Value(transcriptionProviderId),
      structuringProviderId: structuringProviderId == null && nullToAbsent
          ? const Value.absent()
          : Value(structuringProviderId),
      structuringModel: structuringModel == null && nullToAbsent
          ? const Value.absent()
          : Value(structuringModel),
      noteJson: noteJson == null && nullToAbsent
          ? const Value.absent()
          : Value(noteJson),
      noteSchemaVersion: noteSchemaVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(noteSchemaVersion),
      promptVersion: promptVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(promptVersion),
      inputTokens: inputTokens == null && nullToAbsent
          ? const Value.absent()
          : Value(inputTokens),
      outputTokens: outputTokens == null && nullToAbsent
          ? const Value.absent()
          : Value(outputTokens),
      transcriptText: transcriptText == null && nullToAbsent
          ? const Value.absent()
          : Value(transcriptText),
      transcriptSegmentsJson: transcriptSegmentsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(transcriptSegmentsJson),
      speakerNamesJson: speakerNamesJson == null && nullToAbsent
          ? const Value.absent()
          : Value(speakerNamesJson),
      cleanedTranscriptText: cleanedTranscriptText == null && nullToAbsent
          ? const Value.absent()
          : Value(cleanedTranscriptText),
      priority: Value(priority),
      localOnly: Value(localOnly),
      templateId: templateId == null && nullToAbsent
          ? const Value.absent()
          : Value(templateId),
      language: language == null && nullToAbsent
          ? const Value.absent()
          : Value(language),
      folder:
          folder == null && nullToAbsent ? const Value.absent() : Value(folder),
    );
  }

  factory Recording.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Recording(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      audioPath: serializer.fromJson<String?>(json['audioPath']),
      transcriptionProviderId:
          serializer.fromJson<String?>(json['transcriptionProviderId']),
      structuringProviderId:
          serializer.fromJson<String?>(json['structuringProviderId']),
      structuringModel: serializer.fromJson<String?>(json['structuringModel']),
      noteJson: serializer.fromJson<String?>(json['noteJson']),
      noteSchemaVersion:
          serializer.fromJson<String?>(json['noteSchemaVersion']),
      promptVersion: serializer.fromJson<String?>(json['promptVersion']),
      inputTokens: serializer.fromJson<int?>(json['inputTokens']),
      outputTokens: serializer.fromJson<int?>(json['outputTokens']),
      transcriptText: serializer.fromJson<String?>(json['transcriptText']),
      transcriptSegmentsJson:
          serializer.fromJson<String?>(json['transcriptSegmentsJson']),
      speakerNamesJson: serializer.fromJson<String?>(json['speakerNamesJson']),
      cleanedTranscriptText:
          serializer.fromJson<String?>(json['cleanedTranscriptText']),
      priority: serializer.fromJson<bool>(json['priority']),
      localOnly: serializer.fromJson<bool>(json['localOnly']),
      templateId: serializer.fromJson<String?>(json['templateId']),
      language: serializer.fromJson<String?>(json['language']),
      folder: serializer.fromJson<String?>(json['folder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'durationMs': serializer.toJson<int>(durationMs),
      'audioPath': serializer.toJson<String?>(audioPath),
      'transcriptionProviderId':
          serializer.toJson<String?>(transcriptionProviderId),
      'structuringProviderId':
          serializer.toJson<String?>(structuringProviderId),
      'structuringModel': serializer.toJson<String?>(structuringModel),
      'noteJson': serializer.toJson<String?>(noteJson),
      'noteSchemaVersion': serializer.toJson<String?>(noteSchemaVersion),
      'promptVersion': serializer.toJson<String?>(promptVersion),
      'inputTokens': serializer.toJson<int?>(inputTokens),
      'outputTokens': serializer.toJson<int?>(outputTokens),
      'transcriptText': serializer.toJson<String?>(transcriptText),
      'transcriptSegmentsJson':
          serializer.toJson<String?>(transcriptSegmentsJson),
      'speakerNamesJson': serializer.toJson<String?>(speakerNamesJson),
      'cleanedTranscriptText':
          serializer.toJson<String?>(cleanedTranscriptText),
      'priority': serializer.toJson<bool>(priority),
      'localOnly': serializer.toJson<bool>(localOnly),
      'templateId': serializer.toJson<String?>(templateId),
      'language': serializer.toJson<String?>(language),
      'folder': serializer.toJson<String?>(folder),
    };
  }

  Recording copyWith(
          {String? id,
          String? title,
          DateTime? startedAt,
          int? durationMs,
          Value<String?> audioPath = const Value.absent(),
          Value<String?> transcriptionProviderId = const Value.absent(),
          Value<String?> structuringProviderId = const Value.absent(),
          Value<String?> structuringModel = const Value.absent(),
          Value<String?> noteJson = const Value.absent(),
          Value<String?> noteSchemaVersion = const Value.absent(),
          Value<String?> promptVersion = const Value.absent(),
          Value<int?> inputTokens = const Value.absent(),
          Value<int?> outputTokens = const Value.absent(),
          Value<String?> transcriptText = const Value.absent(),
          Value<String?> transcriptSegmentsJson = const Value.absent(),
          Value<String?> speakerNamesJson = const Value.absent(),
          Value<String?> cleanedTranscriptText = const Value.absent(),
          bool? priority,
          bool? localOnly,
          Value<String?> templateId = const Value.absent(),
          Value<String?> language = const Value.absent(),
          Value<String?> folder = const Value.absent()}) =>
      Recording(
        id: id ?? this.id,
        title: title ?? this.title,
        startedAt: startedAt ?? this.startedAt,
        durationMs: durationMs ?? this.durationMs,
        audioPath: audioPath.present ? audioPath.value : this.audioPath,
        transcriptionProviderId: transcriptionProviderId.present
            ? transcriptionProviderId.value
            : this.transcriptionProviderId,
        structuringProviderId: structuringProviderId.present
            ? structuringProviderId.value
            : this.structuringProviderId,
        structuringModel: structuringModel.present
            ? structuringModel.value
            : this.structuringModel,
        noteJson: noteJson.present ? noteJson.value : this.noteJson,
        noteSchemaVersion: noteSchemaVersion.present
            ? noteSchemaVersion.value
            : this.noteSchemaVersion,
        promptVersion:
            promptVersion.present ? promptVersion.value : this.promptVersion,
        inputTokens: inputTokens.present ? inputTokens.value : this.inputTokens,
        outputTokens:
            outputTokens.present ? outputTokens.value : this.outputTokens,
        transcriptText:
            transcriptText.present ? transcriptText.value : this.transcriptText,
        transcriptSegmentsJson: transcriptSegmentsJson.present
            ? transcriptSegmentsJson.value
            : this.transcriptSegmentsJson,
        speakerNamesJson: speakerNamesJson.present
            ? speakerNamesJson.value
            : this.speakerNamesJson,
        cleanedTranscriptText: cleanedTranscriptText.present
            ? cleanedTranscriptText.value
            : this.cleanedTranscriptText,
        priority: priority ?? this.priority,
        localOnly: localOnly ?? this.localOnly,
        templateId: templateId.present ? templateId.value : this.templateId,
        language: language.present ? language.value : this.language,
        folder: folder.present ? folder.value : this.folder,
      );
  Recording copyWithCompanion(RecordingsCompanion data) {
    return Recording(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      durationMs:
          data.durationMs.present ? data.durationMs.value : this.durationMs,
      audioPath: data.audioPath.present ? data.audioPath.value : this.audioPath,
      transcriptionProviderId: data.transcriptionProviderId.present
          ? data.transcriptionProviderId.value
          : this.transcriptionProviderId,
      structuringProviderId: data.structuringProviderId.present
          ? data.structuringProviderId.value
          : this.structuringProviderId,
      structuringModel: data.structuringModel.present
          ? data.structuringModel.value
          : this.structuringModel,
      noteJson: data.noteJson.present ? data.noteJson.value : this.noteJson,
      noteSchemaVersion: data.noteSchemaVersion.present
          ? data.noteSchemaVersion.value
          : this.noteSchemaVersion,
      promptVersion: data.promptVersion.present
          ? data.promptVersion.value
          : this.promptVersion,
      inputTokens:
          data.inputTokens.present ? data.inputTokens.value : this.inputTokens,
      outputTokens: data.outputTokens.present
          ? data.outputTokens.value
          : this.outputTokens,
      transcriptText: data.transcriptText.present
          ? data.transcriptText.value
          : this.transcriptText,
      transcriptSegmentsJson: data.transcriptSegmentsJson.present
          ? data.transcriptSegmentsJson.value
          : this.transcriptSegmentsJson,
      speakerNamesJson: data.speakerNamesJson.present
          ? data.speakerNamesJson.value
          : this.speakerNamesJson,
      cleanedTranscriptText: data.cleanedTranscriptText.present
          ? data.cleanedTranscriptText.value
          : this.cleanedTranscriptText,
      priority: data.priority.present ? data.priority.value : this.priority,
      localOnly: data.localOnly.present ? data.localOnly.value : this.localOnly,
      templateId:
          data.templateId.present ? data.templateId.value : this.templateId,
      language: data.language.present ? data.language.value : this.language,
      folder: data.folder.present ? data.folder.value : this.folder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Recording(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('startedAt: $startedAt, ')
          ..write('durationMs: $durationMs, ')
          ..write('audioPath: $audioPath, ')
          ..write('transcriptionProviderId: $transcriptionProviderId, ')
          ..write('structuringProviderId: $structuringProviderId, ')
          ..write('structuringModel: $structuringModel, ')
          ..write('noteJson: $noteJson, ')
          ..write('noteSchemaVersion: $noteSchemaVersion, ')
          ..write('promptVersion: $promptVersion, ')
          ..write('inputTokens: $inputTokens, ')
          ..write('outputTokens: $outputTokens, ')
          ..write('transcriptText: $transcriptText, ')
          ..write('transcriptSegmentsJson: $transcriptSegmentsJson, ')
          ..write('speakerNamesJson: $speakerNamesJson, ')
          ..write('cleanedTranscriptText: $cleanedTranscriptText, ')
          ..write('priority: $priority, ')
          ..write('localOnly: $localOnly, ')
          ..write('templateId: $templateId, ')
          ..write('language: $language, ')
          ..write('folder: $folder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        title,
        startedAt,
        durationMs,
        audioPath,
        transcriptionProviderId,
        structuringProviderId,
        structuringModel,
        noteJson,
        noteSchemaVersion,
        promptVersion,
        inputTokens,
        outputTokens,
        transcriptText,
        transcriptSegmentsJson,
        speakerNamesJson,
        cleanedTranscriptText,
        priority,
        localOnly,
        templateId,
        language,
        folder
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Recording &&
          other.id == this.id &&
          other.title == this.title &&
          other.startedAt == this.startedAt &&
          other.durationMs == this.durationMs &&
          other.audioPath == this.audioPath &&
          other.transcriptionProviderId == this.transcriptionProviderId &&
          other.structuringProviderId == this.structuringProviderId &&
          other.structuringModel == this.structuringModel &&
          other.noteJson == this.noteJson &&
          other.noteSchemaVersion == this.noteSchemaVersion &&
          other.promptVersion == this.promptVersion &&
          other.inputTokens == this.inputTokens &&
          other.outputTokens == this.outputTokens &&
          other.transcriptText == this.transcriptText &&
          other.transcriptSegmentsJson == this.transcriptSegmentsJson &&
          other.speakerNamesJson == this.speakerNamesJson &&
          other.cleanedTranscriptText == this.cleanedTranscriptText &&
          other.priority == this.priority &&
          other.localOnly == this.localOnly &&
          other.templateId == this.templateId &&
          other.language == this.language &&
          other.folder == this.folder);
}

class RecordingsCompanion extends UpdateCompanion<Recording> {
  final Value<String> id;
  final Value<String> title;
  final Value<DateTime> startedAt;
  final Value<int> durationMs;
  final Value<String?> audioPath;
  final Value<String?> transcriptionProviderId;
  final Value<String?> structuringProviderId;
  final Value<String?> structuringModel;
  final Value<String?> noteJson;
  final Value<String?> noteSchemaVersion;
  final Value<String?> promptVersion;
  final Value<int?> inputTokens;
  final Value<int?> outputTokens;
  final Value<String?> transcriptText;
  final Value<String?> transcriptSegmentsJson;
  final Value<String?> speakerNamesJson;
  final Value<String?> cleanedTranscriptText;
  final Value<bool> priority;
  final Value<bool> localOnly;
  final Value<String?> templateId;
  final Value<String?> language;
  final Value<String?> folder;
  final Value<int> rowid;
  const RecordingsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.audioPath = const Value.absent(),
    this.transcriptionProviderId = const Value.absent(),
    this.structuringProviderId = const Value.absent(),
    this.structuringModel = const Value.absent(),
    this.noteJson = const Value.absent(),
    this.noteSchemaVersion = const Value.absent(),
    this.promptVersion = const Value.absent(),
    this.inputTokens = const Value.absent(),
    this.outputTokens = const Value.absent(),
    this.transcriptText = const Value.absent(),
    this.transcriptSegmentsJson = const Value.absent(),
    this.speakerNamesJson = const Value.absent(),
    this.cleanedTranscriptText = const Value.absent(),
    this.priority = const Value.absent(),
    this.localOnly = const Value.absent(),
    this.templateId = const Value.absent(),
    this.language = const Value.absent(),
    this.folder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecordingsCompanion.insert({
    required String id,
    this.title = const Value.absent(),
    required DateTime startedAt,
    this.durationMs = const Value.absent(),
    this.audioPath = const Value.absent(),
    this.transcriptionProviderId = const Value.absent(),
    this.structuringProviderId = const Value.absent(),
    this.structuringModel = const Value.absent(),
    this.noteJson = const Value.absent(),
    this.noteSchemaVersion = const Value.absent(),
    this.promptVersion = const Value.absent(),
    this.inputTokens = const Value.absent(),
    this.outputTokens = const Value.absent(),
    this.transcriptText = const Value.absent(),
    this.transcriptSegmentsJson = const Value.absent(),
    this.speakerNamesJson = const Value.absent(),
    this.cleanedTranscriptText = const Value.absent(),
    this.priority = const Value.absent(),
    this.localOnly = const Value.absent(),
    this.templateId = const Value.absent(),
    this.language = const Value.absent(),
    this.folder = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        startedAt = Value(startedAt);
  static Insertable<Recording> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<DateTime>? startedAt,
    Expression<int>? durationMs,
    Expression<String>? audioPath,
    Expression<String>? transcriptionProviderId,
    Expression<String>? structuringProviderId,
    Expression<String>? structuringModel,
    Expression<String>? noteJson,
    Expression<String>? noteSchemaVersion,
    Expression<String>? promptVersion,
    Expression<int>? inputTokens,
    Expression<int>? outputTokens,
    Expression<String>? transcriptText,
    Expression<String>? transcriptSegmentsJson,
    Expression<String>? speakerNamesJson,
    Expression<String>? cleanedTranscriptText,
    Expression<bool>? priority,
    Expression<bool>? localOnly,
    Expression<String>? templateId,
    Expression<String>? language,
    Expression<String>? folder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (startedAt != null) 'started_at': startedAt,
      if (durationMs != null) 'duration_ms': durationMs,
      if (audioPath != null) 'audio_path': audioPath,
      if (transcriptionProviderId != null)
        'transcription_provider_id': transcriptionProviderId,
      if (structuringProviderId != null)
        'structuring_provider_id': structuringProviderId,
      if (structuringModel != null) 'structuring_model': structuringModel,
      if (noteJson != null) 'note_json': noteJson,
      if (noteSchemaVersion != null) 'note_schema_version': noteSchemaVersion,
      if (promptVersion != null) 'prompt_version': promptVersion,
      if (inputTokens != null) 'input_tokens': inputTokens,
      if (outputTokens != null) 'output_tokens': outputTokens,
      if (transcriptText != null) 'transcript_text': transcriptText,
      if (transcriptSegmentsJson != null)
        'transcript_segments_json': transcriptSegmentsJson,
      if (speakerNamesJson != null) 'speaker_names_json': speakerNamesJson,
      if (cleanedTranscriptText != null)
        'cleaned_transcript_text': cleanedTranscriptText,
      if (priority != null) 'priority': priority,
      if (localOnly != null) 'local_only': localOnly,
      if (templateId != null) 'template_id': templateId,
      if (language != null) 'language': language,
      if (folder != null) 'folder': folder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecordingsCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<DateTime>? startedAt,
      Value<int>? durationMs,
      Value<String?>? audioPath,
      Value<String?>? transcriptionProviderId,
      Value<String?>? structuringProviderId,
      Value<String?>? structuringModel,
      Value<String?>? noteJson,
      Value<String?>? noteSchemaVersion,
      Value<String?>? promptVersion,
      Value<int?>? inputTokens,
      Value<int?>? outputTokens,
      Value<String?>? transcriptText,
      Value<String?>? transcriptSegmentsJson,
      Value<String?>? speakerNamesJson,
      Value<String?>? cleanedTranscriptText,
      Value<bool>? priority,
      Value<bool>? localOnly,
      Value<String?>? templateId,
      Value<String?>? language,
      Value<String?>? folder,
      Value<int>? rowid}) {
    return RecordingsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      startedAt: startedAt ?? this.startedAt,
      durationMs: durationMs ?? this.durationMs,
      audioPath: audioPath ?? this.audioPath,
      transcriptionProviderId:
          transcriptionProviderId ?? this.transcriptionProviderId,
      structuringProviderId:
          structuringProviderId ?? this.structuringProviderId,
      structuringModel: structuringModel ?? this.structuringModel,
      noteJson: noteJson ?? this.noteJson,
      noteSchemaVersion: noteSchemaVersion ?? this.noteSchemaVersion,
      promptVersion: promptVersion ?? this.promptVersion,
      inputTokens: inputTokens ?? this.inputTokens,
      outputTokens: outputTokens ?? this.outputTokens,
      transcriptText: transcriptText ?? this.transcriptText,
      transcriptSegmentsJson:
          transcriptSegmentsJson ?? this.transcriptSegmentsJson,
      speakerNamesJson: speakerNamesJson ?? this.speakerNamesJson,
      cleanedTranscriptText:
          cleanedTranscriptText ?? this.cleanedTranscriptText,
      priority: priority ?? this.priority,
      localOnly: localOnly ?? this.localOnly,
      templateId: templateId ?? this.templateId,
      language: language ?? this.language,
      folder: folder ?? this.folder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (audioPath.present) {
      map['audio_path'] = Variable<String>(audioPath.value);
    }
    if (transcriptionProviderId.present) {
      map['transcription_provider_id'] =
          Variable<String>(transcriptionProviderId.value);
    }
    if (structuringProviderId.present) {
      map['structuring_provider_id'] =
          Variable<String>(structuringProviderId.value);
    }
    if (structuringModel.present) {
      map['structuring_model'] = Variable<String>(structuringModel.value);
    }
    if (noteJson.present) {
      map['note_json'] = Variable<String>(noteJson.value);
    }
    if (noteSchemaVersion.present) {
      map['note_schema_version'] = Variable<String>(noteSchemaVersion.value);
    }
    if (promptVersion.present) {
      map['prompt_version'] = Variable<String>(promptVersion.value);
    }
    if (inputTokens.present) {
      map['input_tokens'] = Variable<int>(inputTokens.value);
    }
    if (outputTokens.present) {
      map['output_tokens'] = Variable<int>(outputTokens.value);
    }
    if (transcriptText.present) {
      map['transcript_text'] = Variable<String>(transcriptText.value);
    }
    if (transcriptSegmentsJson.present) {
      map['transcript_segments_json'] =
          Variable<String>(transcriptSegmentsJson.value);
    }
    if (speakerNamesJson.present) {
      map['speaker_names_json'] = Variable<String>(speakerNamesJson.value);
    }
    if (cleanedTranscriptText.present) {
      map['cleaned_transcript_text'] =
          Variable<String>(cleanedTranscriptText.value);
    }
    if (priority.present) {
      map['priority'] = Variable<bool>(priority.value);
    }
    if (localOnly.present) {
      map['local_only'] = Variable<bool>(localOnly.value);
    }
    if (templateId.present) {
      map['template_id'] = Variable<String>(templateId.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (folder.present) {
      map['folder'] = Variable<String>(folder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecordingsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('startedAt: $startedAt, ')
          ..write('durationMs: $durationMs, ')
          ..write('audioPath: $audioPath, ')
          ..write('transcriptionProviderId: $transcriptionProviderId, ')
          ..write('structuringProviderId: $structuringProviderId, ')
          ..write('structuringModel: $structuringModel, ')
          ..write('noteJson: $noteJson, ')
          ..write('noteSchemaVersion: $noteSchemaVersion, ')
          ..write('promptVersion: $promptVersion, ')
          ..write('inputTokens: $inputTokens, ')
          ..write('outputTokens: $outputTokens, ')
          ..write('transcriptText: $transcriptText, ')
          ..write('transcriptSegmentsJson: $transcriptSegmentsJson, ')
          ..write('speakerNamesJson: $speakerNamesJson, ')
          ..write('cleanedTranscriptText: $cleanedTranscriptText, ')
          ..write('priority: $priority, ')
          ..write('localOnly: $localOnly, ')
          ..write('templateId: $templateId, ')
          ..write('language: $language, ')
          ..write('folder: $folder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChunksTable extends Chunks with TableInfo<$ChunksTable, Chunk> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChunksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recordingIdMeta =
      const VerificationMeta('recordingId');
  @override
  late final GeneratedColumn<String> recordingId = GeneratedColumn<String>(
      'recording_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES recordings (id) ON DELETE CASCADE'));
  static const VerificationMeta _chunkIndexMeta =
      const VerificationMeta('chunkIndex');
  @override
  late final GeneratedColumn<int> chunkIndex = GeneratedColumn<int>(
      'index', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _startMsMeta =
      const VerificationMeta('startMs');
  @override
  late final GeneratedColumn<int> startMs = GeneratedColumn<int>(
      'start_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _contentStartMsMeta =
      const VerificationMeta('contentStartMs');
  @override
  late final GeneratedColumn<int> contentStartMs = GeneratedColumn<int>(
      'content_start_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _endMsMeta = const VerificationMeta('endMs');
  @override
  late final GeneratedColumn<int> endMs = GeneratedColumn<int>(
      'end_ms', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
      'path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bytesMeta = const VerificationMeta('bytes');
  @override
  late final GeneratedColumn<int> bytes = GeneratedColumn<int>(
      'bytes', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<ChunkState, String> state =
      GeneratedColumn<String>('state', aliasedName, false,
              type: DriftSqlType.string, requiredDuringInsert: true)
          .withConverter<ChunkState>($ChunksTable.$converterstate);
  static const VerificationMeta _attemptsMeta =
      const VerificationMeta('attempts');
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
      'attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _nextAttemptAtMeta =
      const VerificationMeta('nextAttemptAt');
  @override
  late final GeneratedColumn<DateTime> nextAttemptAt =
      GeneratedColumn<DateTime>('next_attempt_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _transcriptTextMeta =
      const VerificationMeta('transcriptText');
  @override
  late final GeneratedColumn<String> transcriptText = GeneratedColumn<String>(
      'text', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _segmentsJsonMeta =
      const VerificationMeta('segmentsJson');
  @override
  late final GeneratedColumn<String> segmentsJson = GeneratedColumn<String>(
      'segments_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _errorMeta = const VerificationMeta('error');
  @override
  late final GeneratedColumn<String> error = GeneratedColumn<String>(
      'error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        recordingId,
        chunkIndex,
        startMs,
        contentStartMs,
        endMs,
        path,
        bytes,
        state,
        attempts,
        nextAttemptAt,
        transcriptText,
        segmentsJson,
        error
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'chunks';
  @override
  VerificationContext validateIntegrity(Insertable<Chunk> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('recording_id')) {
      context.handle(
          _recordingIdMeta,
          recordingId.isAcceptableOrUnknown(
              data['recording_id']!, _recordingIdMeta));
    } else if (isInserting) {
      context.missing(_recordingIdMeta);
    }
    if (data.containsKey('index')) {
      context.handle(_chunkIndexMeta,
          chunkIndex.isAcceptableOrUnknown(data['index']!, _chunkIndexMeta));
    } else if (isInserting) {
      context.missing(_chunkIndexMeta);
    }
    if (data.containsKey('start_ms')) {
      context.handle(_startMsMeta,
          startMs.isAcceptableOrUnknown(data['start_ms']!, _startMsMeta));
    } else if (isInserting) {
      context.missing(_startMsMeta);
    }
    if (data.containsKey('content_start_ms')) {
      context.handle(
          _contentStartMsMeta,
          contentStartMs.isAcceptableOrUnknown(
              data['content_start_ms']!, _contentStartMsMeta));
    } else if (isInserting) {
      context.missing(_contentStartMsMeta);
    }
    if (data.containsKey('end_ms')) {
      context.handle(
          _endMsMeta, endMs.isAcceptableOrUnknown(data['end_ms']!, _endMsMeta));
    } else if (isInserting) {
      context.missing(_endMsMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
          _pathMeta, path.isAcceptableOrUnknown(data['path']!, _pathMeta));
    }
    if (data.containsKey('bytes')) {
      context.handle(
          _bytesMeta, bytes.isAcceptableOrUnknown(data['bytes']!, _bytesMeta));
    }
    if (data.containsKey('attempts')) {
      context.handle(_attemptsMeta,
          attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta));
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
          _nextAttemptAtMeta,
          nextAttemptAt.isAcceptableOrUnknown(
              data['next_attempt_at']!, _nextAttemptAtMeta));
    }
    if (data.containsKey('text')) {
      context.handle(
          _transcriptTextMeta,
          transcriptText.isAcceptableOrUnknown(
              data['text']!, _transcriptTextMeta));
    }
    if (data.containsKey('segments_json')) {
      context.handle(
          _segmentsJsonMeta,
          segmentsJson.isAcceptableOrUnknown(
              data['segments_json']!, _segmentsJsonMeta));
    }
    if (data.containsKey('error')) {
      context.handle(
          _errorMeta, error.isAcceptableOrUnknown(data['error']!, _errorMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Chunk map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Chunk(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      recordingId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recording_id'])!,
      chunkIndex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}index'])!,
      startMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}start_ms'])!,
      contentStartMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}content_start_ms'])!,
      endMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}end_ms'])!,
      path: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}path']),
      bytes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}bytes']),
      state: $ChunksTable.$converterstate.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state'])!),
      attempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempts'])!,
      nextAttemptAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}next_attempt_at']),
      transcriptText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}text']),
      segmentsJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}segments_json']),
      error: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}error']),
    );
  }

  @override
  $ChunksTable createAlias(String alias) {
    return $ChunksTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ChunkState, String, String> $converterstate =
      const EnumNameConverter<ChunkState>(ChunkState.values);
}

class Chunk extends DataClass implements Insertable<Chunk> {
  final String id;
  final String recordingId;

  /// Position in the recording. Reassembly is ordered by this, never by completion.
  /// `index` is a SQL keyword; drift quotes it, but the Dart-side name stays explicit.
  final int chunkIndex;
  final int startMs;

  /// Where this chunk's new content begins; everything before it repeats the previous
  /// chunk's tail and is de-duplicated on reassembly.
  final int contentStartMs;
  final int endMs;

  /// Audio is sliced out of the recording's WAV on demand, so a chunk owns no file of
  /// its own. Kept nullable for a future streaming recorder that writes chunks directly.
  final String? path;
  final int? bytes;
  final ChunkState state;
  final int attempts;
  final DateTime? nextAttemptAt;

  /// Named `transcriptText` rather than `text`: a column getter called `text` shadows
  /// drift's own `Table.text()` builder and breaks every other column in the table.
  final String? transcriptText;

  /// Segment timings as JSON, so absolute offsets survive a restart.
  final String? segmentsJson;
  final String? error;
  const Chunk(
      {required this.id,
      required this.recordingId,
      required this.chunkIndex,
      required this.startMs,
      required this.contentStartMs,
      required this.endMs,
      this.path,
      this.bytes,
      required this.state,
      required this.attempts,
      this.nextAttemptAt,
      this.transcriptText,
      this.segmentsJson,
      this.error});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['recording_id'] = Variable<String>(recordingId);
    map['index'] = Variable<int>(chunkIndex);
    map['start_ms'] = Variable<int>(startMs);
    map['content_start_ms'] = Variable<int>(contentStartMs);
    map['end_ms'] = Variable<int>(endMs);
    if (!nullToAbsent || path != null) {
      map['path'] = Variable<String>(path);
    }
    if (!nullToAbsent || bytes != null) {
      map['bytes'] = Variable<int>(bytes);
    }
    {
      map['state'] =
          Variable<String>($ChunksTable.$converterstate.toSql(state));
    }
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || nextAttemptAt != null) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt);
    }
    if (!nullToAbsent || transcriptText != null) {
      map['text'] = Variable<String>(transcriptText);
    }
    if (!nullToAbsent || segmentsJson != null) {
      map['segments_json'] = Variable<String>(segmentsJson);
    }
    if (!nullToAbsent || error != null) {
      map['error'] = Variable<String>(error);
    }
    return map;
  }

  ChunksCompanion toCompanion(bool nullToAbsent) {
    return ChunksCompanion(
      id: Value(id),
      recordingId: Value(recordingId),
      chunkIndex: Value(chunkIndex),
      startMs: Value(startMs),
      contentStartMs: Value(contentStartMs),
      endMs: Value(endMs),
      path: path == null && nullToAbsent ? const Value.absent() : Value(path),
      bytes:
          bytes == null && nullToAbsent ? const Value.absent() : Value(bytes),
      state: Value(state),
      attempts: Value(attempts),
      nextAttemptAt: nextAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAttemptAt),
      transcriptText: transcriptText == null && nullToAbsent
          ? const Value.absent()
          : Value(transcriptText),
      segmentsJson: segmentsJson == null && nullToAbsent
          ? const Value.absent()
          : Value(segmentsJson),
      error:
          error == null && nullToAbsent ? const Value.absent() : Value(error),
    );
  }

  factory Chunk.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Chunk(
      id: serializer.fromJson<String>(json['id']),
      recordingId: serializer.fromJson<String>(json['recordingId']),
      chunkIndex: serializer.fromJson<int>(json['chunkIndex']),
      startMs: serializer.fromJson<int>(json['startMs']),
      contentStartMs: serializer.fromJson<int>(json['contentStartMs']),
      endMs: serializer.fromJson<int>(json['endMs']),
      path: serializer.fromJson<String?>(json['path']),
      bytes: serializer.fromJson<int?>(json['bytes']),
      state: $ChunksTable.$converterstate
          .fromJson(serializer.fromJson<String>(json['state'])),
      attempts: serializer.fromJson<int>(json['attempts']),
      nextAttemptAt: serializer.fromJson<DateTime?>(json['nextAttemptAt']),
      transcriptText: serializer.fromJson<String?>(json['transcriptText']),
      segmentsJson: serializer.fromJson<String?>(json['segmentsJson']),
      error: serializer.fromJson<String?>(json['error']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recordingId': serializer.toJson<String>(recordingId),
      'chunkIndex': serializer.toJson<int>(chunkIndex),
      'startMs': serializer.toJson<int>(startMs),
      'contentStartMs': serializer.toJson<int>(contentStartMs),
      'endMs': serializer.toJson<int>(endMs),
      'path': serializer.toJson<String?>(path),
      'bytes': serializer.toJson<int?>(bytes),
      'state':
          serializer.toJson<String>($ChunksTable.$converterstate.toJson(state)),
      'attempts': serializer.toJson<int>(attempts),
      'nextAttemptAt': serializer.toJson<DateTime?>(nextAttemptAt),
      'transcriptText': serializer.toJson<String?>(transcriptText),
      'segmentsJson': serializer.toJson<String?>(segmentsJson),
      'error': serializer.toJson<String?>(error),
    };
  }

  Chunk copyWith(
          {String? id,
          String? recordingId,
          int? chunkIndex,
          int? startMs,
          int? contentStartMs,
          int? endMs,
          Value<String?> path = const Value.absent(),
          Value<int?> bytes = const Value.absent(),
          ChunkState? state,
          int? attempts,
          Value<DateTime?> nextAttemptAt = const Value.absent(),
          Value<String?> transcriptText = const Value.absent(),
          Value<String?> segmentsJson = const Value.absent(),
          Value<String?> error = const Value.absent()}) =>
      Chunk(
        id: id ?? this.id,
        recordingId: recordingId ?? this.recordingId,
        chunkIndex: chunkIndex ?? this.chunkIndex,
        startMs: startMs ?? this.startMs,
        contentStartMs: contentStartMs ?? this.contentStartMs,
        endMs: endMs ?? this.endMs,
        path: path.present ? path.value : this.path,
        bytes: bytes.present ? bytes.value : this.bytes,
        state: state ?? this.state,
        attempts: attempts ?? this.attempts,
        nextAttemptAt:
            nextAttemptAt.present ? nextAttemptAt.value : this.nextAttemptAt,
        transcriptText:
            transcriptText.present ? transcriptText.value : this.transcriptText,
        segmentsJson:
            segmentsJson.present ? segmentsJson.value : this.segmentsJson,
        error: error.present ? error.value : this.error,
      );
  Chunk copyWithCompanion(ChunksCompanion data) {
    return Chunk(
      id: data.id.present ? data.id.value : this.id,
      recordingId:
          data.recordingId.present ? data.recordingId.value : this.recordingId,
      chunkIndex:
          data.chunkIndex.present ? data.chunkIndex.value : this.chunkIndex,
      startMs: data.startMs.present ? data.startMs.value : this.startMs,
      contentStartMs: data.contentStartMs.present
          ? data.contentStartMs.value
          : this.contentStartMs,
      endMs: data.endMs.present ? data.endMs.value : this.endMs,
      path: data.path.present ? data.path.value : this.path,
      bytes: data.bytes.present ? data.bytes.value : this.bytes,
      state: data.state.present ? data.state.value : this.state,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      nextAttemptAt: data.nextAttemptAt.present
          ? data.nextAttemptAt.value
          : this.nextAttemptAt,
      transcriptText: data.transcriptText.present
          ? data.transcriptText.value
          : this.transcriptText,
      segmentsJson: data.segmentsJson.present
          ? data.segmentsJson.value
          : this.segmentsJson,
      error: data.error.present ? data.error.value : this.error,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Chunk(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('chunkIndex: $chunkIndex, ')
          ..write('startMs: $startMs, ')
          ..write('contentStartMs: $contentStartMs, ')
          ..write('endMs: $endMs, ')
          ..write('path: $path, ')
          ..write('bytes: $bytes, ')
          ..write('state: $state, ')
          ..write('attempts: $attempts, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('transcriptText: $transcriptText, ')
          ..write('segmentsJson: $segmentsJson, ')
          ..write('error: $error')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      recordingId,
      chunkIndex,
      startMs,
      contentStartMs,
      endMs,
      path,
      bytes,
      state,
      attempts,
      nextAttemptAt,
      transcriptText,
      segmentsJson,
      error);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Chunk &&
          other.id == this.id &&
          other.recordingId == this.recordingId &&
          other.chunkIndex == this.chunkIndex &&
          other.startMs == this.startMs &&
          other.contentStartMs == this.contentStartMs &&
          other.endMs == this.endMs &&
          other.path == this.path &&
          other.bytes == this.bytes &&
          other.state == this.state &&
          other.attempts == this.attempts &&
          other.nextAttemptAt == this.nextAttemptAt &&
          other.transcriptText == this.transcriptText &&
          other.segmentsJson == this.segmentsJson &&
          other.error == this.error);
}

class ChunksCompanion extends UpdateCompanion<Chunk> {
  final Value<String> id;
  final Value<String> recordingId;
  final Value<int> chunkIndex;
  final Value<int> startMs;
  final Value<int> contentStartMs;
  final Value<int> endMs;
  final Value<String?> path;
  final Value<int?> bytes;
  final Value<ChunkState> state;
  final Value<int> attempts;
  final Value<DateTime?> nextAttemptAt;
  final Value<String?> transcriptText;
  final Value<String?> segmentsJson;
  final Value<String?> error;
  final Value<int> rowid;
  const ChunksCompanion({
    this.id = const Value.absent(),
    this.recordingId = const Value.absent(),
    this.chunkIndex = const Value.absent(),
    this.startMs = const Value.absent(),
    this.contentStartMs = const Value.absent(),
    this.endMs = const Value.absent(),
    this.path = const Value.absent(),
    this.bytes = const Value.absent(),
    this.state = const Value.absent(),
    this.attempts = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.transcriptText = const Value.absent(),
    this.segmentsJson = const Value.absent(),
    this.error = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChunksCompanion.insert({
    required String id,
    required String recordingId,
    required int chunkIndex,
    required int startMs,
    required int contentStartMs,
    required int endMs,
    this.path = const Value.absent(),
    this.bytes = const Value.absent(),
    required ChunkState state,
    this.attempts = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.transcriptText = const Value.absent(),
    this.segmentsJson = const Value.absent(),
    this.error = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        recordingId = Value(recordingId),
        chunkIndex = Value(chunkIndex),
        startMs = Value(startMs),
        contentStartMs = Value(contentStartMs),
        endMs = Value(endMs),
        state = Value(state);
  static Insertable<Chunk> custom({
    Expression<String>? id,
    Expression<String>? recordingId,
    Expression<int>? chunkIndex,
    Expression<int>? startMs,
    Expression<int>? contentStartMs,
    Expression<int>? endMs,
    Expression<String>? path,
    Expression<int>? bytes,
    Expression<String>? state,
    Expression<int>? attempts,
    Expression<DateTime>? nextAttemptAt,
    Expression<String>? transcriptText,
    Expression<String>? segmentsJson,
    Expression<String>? error,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordingId != null) 'recording_id': recordingId,
      if (chunkIndex != null) 'index': chunkIndex,
      if (startMs != null) 'start_ms': startMs,
      if (contentStartMs != null) 'content_start_ms': contentStartMs,
      if (endMs != null) 'end_ms': endMs,
      if (path != null) 'path': path,
      if (bytes != null) 'bytes': bytes,
      if (state != null) 'state': state,
      if (attempts != null) 'attempts': attempts,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
      if (transcriptText != null) 'text': transcriptText,
      if (segmentsJson != null) 'segments_json': segmentsJson,
      if (error != null) 'error': error,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChunksCompanion copyWith(
      {Value<String>? id,
      Value<String>? recordingId,
      Value<int>? chunkIndex,
      Value<int>? startMs,
      Value<int>? contentStartMs,
      Value<int>? endMs,
      Value<String?>? path,
      Value<int?>? bytes,
      Value<ChunkState>? state,
      Value<int>? attempts,
      Value<DateTime?>? nextAttemptAt,
      Value<String?>? transcriptText,
      Value<String?>? segmentsJson,
      Value<String?>? error,
      Value<int>? rowid}) {
    return ChunksCompanion(
      id: id ?? this.id,
      recordingId: recordingId ?? this.recordingId,
      chunkIndex: chunkIndex ?? this.chunkIndex,
      startMs: startMs ?? this.startMs,
      contentStartMs: contentStartMs ?? this.contentStartMs,
      endMs: endMs ?? this.endMs,
      path: path ?? this.path,
      bytes: bytes ?? this.bytes,
      state: state ?? this.state,
      attempts: attempts ?? this.attempts,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      transcriptText: transcriptText ?? this.transcriptText,
      segmentsJson: segmentsJson ?? this.segmentsJson,
      error: error ?? this.error,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (recordingId.present) {
      map['recording_id'] = Variable<String>(recordingId.value);
    }
    if (chunkIndex.present) {
      map['index'] = Variable<int>(chunkIndex.value);
    }
    if (startMs.present) {
      map['start_ms'] = Variable<int>(startMs.value);
    }
    if (contentStartMs.present) {
      map['content_start_ms'] = Variable<int>(contentStartMs.value);
    }
    if (endMs.present) {
      map['end_ms'] = Variable<int>(endMs.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (bytes.present) {
      map['bytes'] = Variable<int>(bytes.value);
    }
    if (state.present) {
      map['state'] =
          Variable<String>($ChunksTable.$converterstate.toSql(state.value));
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt.value);
    }
    if (transcriptText.present) {
      map['text'] = Variable<String>(transcriptText.value);
    }
    if (segmentsJson.present) {
      map['segments_json'] = Variable<String>(segmentsJson.value);
    }
    if (error.present) {
      map['error'] = Variable<String>(error.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChunksCompanion(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('chunkIndex: $chunkIndex, ')
          ..write('startMs: $startMs, ')
          ..write('contentStartMs: $contentStartMs, ')
          ..write('endMs: $endMs, ')
          ..write('path: $path, ')
          ..write('bytes: $bytes, ')
          ..write('state: $state, ')
          ..write('attempts: $attempts, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('transcriptText: $transcriptText, ')
          ..write('segmentsJson: $segmentsJson, ')
          ..write('error: $error, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NoteTemplatesTable extends NoteTemplates
    with TableInfo<$NoteTemplatesTable, NoteTemplate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NoteTemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _instructionsMeta =
      const VerificationMeta('instructions');
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
      'instructions', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, instructions, createdAt, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'note_templates';
  @override
  VerificationContext validateIntegrity(Insertable<NoteTemplate> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('instructions')) {
      context.handle(
          _instructionsMeta,
          instructions.isAcceptableOrUnknown(
              data['instructions']!, _instructionsMeta));
    } else if (isInserting) {
      context.missing(_instructionsMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NoteTemplate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NoteTemplate(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      instructions: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}instructions'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $NoteTemplatesTable createAlias(String alias) {
    return $NoteTemplatesTable(attachedDatabase, alias);
  }
}

class NoteTemplate extends DataClass implements Insertable<NoteTemplate> {
  final String id;
  final String name;
  final String instructions;
  final DateTime createdAt;
  final DateTime updatedAt;
  const NoteTemplate(
      {required this.id,
      required this.name,
      required this.instructions,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['instructions'] = Variable<String>(instructions);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  NoteTemplatesCompanion toCompanion(bool nullToAbsent) {
    return NoteTemplatesCompanion(
      id: Value(id),
      name: Value(name),
      instructions: Value(instructions),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory NoteTemplate.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NoteTemplate(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      instructions: serializer.fromJson<String>(json['instructions']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'instructions': serializer.toJson<String>(instructions),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  NoteTemplate copyWith(
          {String? id,
          String? name,
          String? instructions,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      NoteTemplate(
        id: id ?? this.id,
        name: name ?? this.name,
        instructions: instructions ?? this.instructions,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  NoteTemplate copyWithCompanion(NoteTemplatesCompanion data) {
    return NoteTemplate(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NoteTemplate(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('instructions: $instructions, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, instructions, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NoteTemplate &&
          other.id == this.id &&
          other.name == this.name &&
          other.instructions == this.instructions &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class NoteTemplatesCompanion extends UpdateCompanion<NoteTemplate> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> instructions;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const NoteTemplatesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.instructions = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NoteTemplatesCompanion.insert({
    required String id,
    required String name,
    required String instructions,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        instructions = Value(instructions),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<NoteTemplate> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? instructions,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (instructions != null) 'instructions': instructions,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NoteTemplatesCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? instructions,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return NoteTemplatesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      instructions: instructions ?? this.instructions,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NoteTemplatesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('instructions: $instructions, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ActionRemindersTable extends ActionReminders
    with TableInfo<$ActionRemindersTable, ActionReminder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActionRemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recordingIdMeta =
      const VerificationMeta('recordingId');
  @override
  late final GeneratedColumn<String> recordingId = GeneratedColumn<String>(
      'recording_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES recordings (id) ON DELETE CASCADE'));
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<String> taskId = GeneratedColumn<String>(
      'task_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _remindAtMeta =
      const VerificationMeta('remindAt');
  @override
  late final GeneratedColumn<DateTime> remindAt = GeneratedColumn<DateTime>(
      'remind_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _enabledMeta =
      const VerificationMeta('enabled');
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
      'enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _completedMeta =
      const VerificationMeta('completed');
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
      'completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, recordingId, taskId, title, remindAt, enabled, completed];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'action_reminders';
  @override
  VerificationContext validateIntegrity(Insertable<ActionReminder> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('recording_id')) {
      context.handle(
          _recordingIdMeta,
          recordingId.isAcceptableOrUnknown(
              data['recording_id']!, _recordingIdMeta));
    } else if (isInserting) {
      context.missing(_recordingIdMeta);
    }
    if (data.containsKey('task_id')) {
      context.handle(_taskIdMeta,
          taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta));
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('remind_at')) {
      context.handle(_remindAtMeta,
          remindAt.isAcceptableOrUnknown(data['remind_at']!, _remindAtMeta));
    } else if (isInserting) {
      context.missing(_remindAtMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(_enabledMeta,
          enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta));
    }
    if (data.containsKey('completed')) {
      context.handle(_completedMeta,
          completed.isAcceptableOrUnknown(data['completed']!, _completedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActionReminder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActionReminder(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      recordingId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recording_id'])!,
      taskId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}task_id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      remindAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}remind_at'])!,
      enabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}enabled'])!,
      completed: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}completed'])!,
    );
  }

  @override
  $ActionRemindersTable createAlias(String alias) {
    return $ActionRemindersTable(attachedDatabase, alias);
  }
}

class ActionReminder extends DataClass implements Insertable<ActionReminder> {
  final String id;
  final String recordingId;
  final String taskId;
  final String title;
  final DateTime remindAt;
  final bool enabled;
  final bool completed;
  const ActionReminder(
      {required this.id,
      required this.recordingId,
      required this.taskId,
      required this.title,
      required this.remindAt,
      required this.enabled,
      required this.completed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['recording_id'] = Variable<String>(recordingId);
    map['task_id'] = Variable<String>(taskId);
    map['title'] = Variable<String>(title);
    map['remind_at'] = Variable<DateTime>(remindAt);
    map['enabled'] = Variable<bool>(enabled);
    map['completed'] = Variable<bool>(completed);
    return map;
  }

  ActionRemindersCompanion toCompanion(bool nullToAbsent) {
    return ActionRemindersCompanion(
      id: Value(id),
      recordingId: Value(recordingId),
      taskId: Value(taskId),
      title: Value(title),
      remindAt: Value(remindAt),
      enabled: Value(enabled),
      completed: Value(completed),
    );
  }

  factory ActionReminder.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActionReminder(
      id: serializer.fromJson<String>(json['id']),
      recordingId: serializer.fromJson<String>(json['recordingId']),
      taskId: serializer.fromJson<String>(json['taskId']),
      title: serializer.fromJson<String>(json['title']),
      remindAt: serializer.fromJson<DateTime>(json['remindAt']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      completed: serializer.fromJson<bool>(json['completed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recordingId': serializer.toJson<String>(recordingId),
      'taskId': serializer.toJson<String>(taskId),
      'title': serializer.toJson<String>(title),
      'remindAt': serializer.toJson<DateTime>(remindAt),
      'enabled': serializer.toJson<bool>(enabled),
      'completed': serializer.toJson<bool>(completed),
    };
  }

  ActionReminder copyWith(
          {String? id,
          String? recordingId,
          String? taskId,
          String? title,
          DateTime? remindAt,
          bool? enabled,
          bool? completed}) =>
      ActionReminder(
        id: id ?? this.id,
        recordingId: recordingId ?? this.recordingId,
        taskId: taskId ?? this.taskId,
        title: title ?? this.title,
        remindAt: remindAt ?? this.remindAt,
        enabled: enabled ?? this.enabled,
        completed: completed ?? this.completed,
      );
  ActionReminder copyWithCompanion(ActionRemindersCompanion data) {
    return ActionReminder(
      id: data.id.present ? data.id.value : this.id,
      recordingId:
          data.recordingId.present ? data.recordingId.value : this.recordingId,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      title: data.title.present ? data.title.value : this.title,
      remindAt: data.remindAt.present ? data.remindAt.value : this.remindAt,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      completed: data.completed.present ? data.completed.value : this.completed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActionReminder(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('taskId: $taskId, ')
          ..write('title: $title, ')
          ..write('remindAt: $remindAt, ')
          ..write('enabled: $enabled, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, recordingId, taskId, title, remindAt, enabled, completed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActionReminder &&
          other.id == this.id &&
          other.recordingId == this.recordingId &&
          other.taskId == this.taskId &&
          other.title == this.title &&
          other.remindAt == this.remindAt &&
          other.enabled == this.enabled &&
          other.completed == this.completed);
}

class ActionRemindersCompanion extends UpdateCompanion<ActionReminder> {
  final Value<String> id;
  final Value<String> recordingId;
  final Value<String> taskId;
  final Value<String> title;
  final Value<DateTime> remindAt;
  final Value<bool> enabled;
  final Value<bool> completed;
  final Value<int> rowid;
  const ActionRemindersCompanion({
    this.id = const Value.absent(),
    this.recordingId = const Value.absent(),
    this.taskId = const Value.absent(),
    this.title = const Value.absent(),
    this.remindAt = const Value.absent(),
    this.enabled = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActionRemindersCompanion.insert({
    required String id,
    required String recordingId,
    required String taskId,
    required String title,
    required DateTime remindAt,
    this.enabled = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        recordingId = Value(recordingId),
        taskId = Value(taskId),
        title = Value(title),
        remindAt = Value(remindAt);
  static Insertable<ActionReminder> custom({
    Expression<String>? id,
    Expression<String>? recordingId,
    Expression<String>? taskId,
    Expression<String>? title,
    Expression<DateTime>? remindAt,
    Expression<bool>? enabled,
    Expression<bool>? completed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordingId != null) 'recording_id': recordingId,
      if (taskId != null) 'task_id': taskId,
      if (title != null) 'title': title,
      if (remindAt != null) 'remind_at': remindAt,
      if (enabled != null) 'enabled': enabled,
      if (completed != null) 'completed': completed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActionRemindersCompanion copyWith(
      {Value<String>? id,
      Value<String>? recordingId,
      Value<String>? taskId,
      Value<String>? title,
      Value<DateTime>? remindAt,
      Value<bool>? enabled,
      Value<bool>? completed,
      Value<int>? rowid}) {
    return ActionRemindersCompanion(
      id: id ?? this.id,
      recordingId: recordingId ?? this.recordingId,
      taskId: taskId ?? this.taskId,
      title: title ?? this.title,
      remindAt: remindAt ?? this.remindAt,
      enabled: enabled ?? this.enabled,
      completed: completed ?? this.completed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (recordingId.present) {
      map['recording_id'] = Variable<String>(recordingId.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<String>(taskId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (remindAt.present) {
      map['remind_at'] = Variable<DateTime>(remindAt.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActionRemindersCompanion(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('taskId: $taskId, ')
          ..write('title: $title, ')
          ..write('remindAt: $remindAt, ')
          ..write('enabled: $enabled, ')
          ..write('completed: $completed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrivacyAuditsTable extends PrivacyAudits
    with TableInfo<$PrivacyAuditsTable, PrivacyAudit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrivacyAuditsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
      'action', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _detailMeta = const VerificationMeta('detail');
  @override
  late final GeneratedColumn<String> detail = GeneratedColumn<String>(
      'detail', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, createdAt, action, detail];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'privacy_audits';
  @override
  VerificationContext validateIntegrity(Insertable<PrivacyAudit> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('action')) {
      context.handle(_actionMeta,
          action.isAcceptableOrUnknown(data['action']!, _actionMeta));
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('detail')) {
      context.handle(_detailMeta,
          detail.isAcceptableOrUnknown(data['detail']!, _detailMeta));
    } else if (isInserting) {
      context.missing(_detailMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PrivacyAudit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrivacyAudit(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      action: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}action'])!,
      detail: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}detail'])!,
    );
  }

  @override
  $PrivacyAuditsTable createAlias(String alias) {
    return $PrivacyAuditsTable(attachedDatabase, alias);
  }
}

class PrivacyAudit extends DataClass implements Insertable<PrivacyAudit> {
  final String id;
  final DateTime createdAt;
  final String action;
  final String detail;
  const PrivacyAudit(
      {required this.id,
      required this.createdAt,
      required this.action,
      required this.detail});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['action'] = Variable<String>(action);
    map['detail'] = Variable<String>(detail);
    return map;
  }

  PrivacyAuditsCompanion toCompanion(bool nullToAbsent) {
    return PrivacyAuditsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      action: Value(action),
      detail: Value(detail),
    );
  }

  factory PrivacyAudit.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrivacyAudit(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      action: serializer.fromJson<String>(json['action']),
      detail: serializer.fromJson<String>(json['detail']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'action': serializer.toJson<String>(action),
      'detail': serializer.toJson<String>(detail),
    };
  }

  PrivacyAudit copyWith(
          {String? id, DateTime? createdAt, String? action, String? detail}) =>
      PrivacyAudit(
        id: id ?? this.id,
        createdAt: createdAt ?? this.createdAt,
        action: action ?? this.action,
        detail: detail ?? this.detail,
      );
  PrivacyAudit copyWithCompanion(PrivacyAuditsCompanion data) {
    return PrivacyAudit(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      action: data.action.present ? data.action.value : this.action,
      detail: data.detail.present ? data.detail.value : this.detail,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrivacyAudit(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('action: $action, ')
          ..write('detail: $detail')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, createdAt, action, detail);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrivacyAudit &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.action == this.action &&
          other.detail == this.detail);
}

class PrivacyAuditsCompanion extends UpdateCompanion<PrivacyAudit> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<String> action;
  final Value<String> detail;
  final Value<int> rowid;
  const PrivacyAuditsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.action = const Value.absent(),
    this.detail = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrivacyAuditsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required String action,
    required String detail,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        createdAt = Value(createdAt),
        action = Value(action),
        detail = Value(detail);
  static Insertable<PrivacyAudit> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<String>? action,
    Expression<String>? detail,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (action != null) 'action': action,
      if (detail != null) 'detail': detail,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrivacyAuditsCompanion copyWith(
      {Value<String>? id,
      Value<DateTime>? createdAt,
      Value<String>? action,
      Value<String>? detail,
      Value<int>? rowid}) {
    return PrivacyAuditsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      action: action ?? this.action,
      detail: detail ?? this.detail,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (detail.present) {
      map['detail'] = Variable<String>(detail.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrivacyAuditsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('action: $action, ')
          ..write('detail: $detail, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CodexNotesTable extends CodexNotes
    with TableInfo<$CodexNotesTable, CodexNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CodexNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _sourceRecordingIdMeta =
      const VerificationMeta('sourceRecordingId');
  @override
  late final GeneratedColumn<String> sourceRecordingId =
      GeneratedColumn<String>('source_recording_id', aliasedName, true,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultConstraints: GeneratedColumn.constraintIsAlways(
              'REFERENCES recordings (id) ON DELETE SET NULL'));
  static const VerificationMeta _sourceRecordingTitleMeta =
      const VerificationMeta('sourceRecordingTitle');
  @override
  late final GeneratedColumn<String> sourceRecordingTitle =
      GeneratedColumn<String>('source_recording_title', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, body, createdAt, updatedAt, sourceRecordingId, sourceRecordingTitle];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'codex_notes';
  @override
  VerificationContext validateIntegrity(Insertable<CodexNote> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('source_recording_id')) {
      context.handle(
          _sourceRecordingIdMeta,
          sourceRecordingId.isAcceptableOrUnknown(
              data['source_recording_id']!, _sourceRecordingIdMeta));
    }
    if (data.containsKey('source_recording_title')) {
      context.handle(
          _sourceRecordingTitleMeta,
          sourceRecordingTitle.isAcceptableOrUnknown(
              data['source_recording_title']!, _sourceRecordingTitleMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CodexNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CodexNote(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      sourceRecordingId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}source_recording_id']),
      sourceRecordingTitle: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source_recording_title']),
    );
  }

  @override
  $CodexNotesTable createAlias(String alias) {
    return $CodexNotesTable(attachedDatabase, alias);
  }
}

class CodexNote extends DataClass implements Insertable<CodexNote> {
  final String id;
  final String body;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? sourceRecordingId;
  final String? sourceRecordingTitle;
  const CodexNote(
      {required this.id,
      required this.body,
      required this.createdAt,
      required this.updatedAt,
      this.sourceRecordingId,
      this.sourceRecordingTitle});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['body'] = Variable<String>(body);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || sourceRecordingId != null) {
      map['source_recording_id'] = Variable<String>(sourceRecordingId);
    }
    if (!nullToAbsent || sourceRecordingTitle != null) {
      map['source_recording_title'] = Variable<String>(sourceRecordingTitle);
    }
    return map;
  }

  CodexNotesCompanion toCompanion(bool nullToAbsent) {
    return CodexNotesCompanion(
      id: Value(id),
      body: Value(body),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      sourceRecordingId: sourceRecordingId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceRecordingId),
      sourceRecordingTitle: sourceRecordingTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceRecordingTitle),
    );
  }

  factory CodexNote.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CodexNote(
      id: serializer.fromJson<String>(json['id']),
      body: serializer.fromJson<String>(json['body']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      sourceRecordingId:
          serializer.fromJson<String?>(json['sourceRecordingId']),
      sourceRecordingTitle:
          serializer.fromJson<String?>(json['sourceRecordingTitle']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'body': serializer.toJson<String>(body),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'sourceRecordingId': serializer.toJson<String?>(sourceRecordingId),
      'sourceRecordingTitle': serializer.toJson<String?>(sourceRecordingTitle),
    };
  }

  CodexNote copyWith(
          {String? id,
          String? body,
          DateTime? createdAt,
          DateTime? updatedAt,
          Value<String?> sourceRecordingId = const Value.absent(),
          Value<String?> sourceRecordingTitle = const Value.absent()}) =>
      CodexNote(
        id: id ?? this.id,
        body: body ?? this.body,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        sourceRecordingId: sourceRecordingId.present
            ? sourceRecordingId.value
            : this.sourceRecordingId,
        sourceRecordingTitle: sourceRecordingTitle.present
            ? sourceRecordingTitle.value
            : this.sourceRecordingTitle,
      );
  CodexNote copyWithCompanion(CodexNotesCompanion data) {
    return CodexNote(
      id: data.id.present ? data.id.value : this.id,
      body: data.body.present ? data.body.value : this.body,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      sourceRecordingId: data.sourceRecordingId.present
          ? data.sourceRecordingId.value
          : this.sourceRecordingId,
      sourceRecordingTitle: data.sourceRecordingTitle.present
          ? data.sourceRecordingTitle.value
          : this.sourceRecordingTitle,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CodexNote(')
          ..write('id: $id, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('sourceRecordingId: $sourceRecordingId, ')
          ..write('sourceRecordingTitle: $sourceRecordingTitle')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, body, createdAt, updatedAt, sourceRecordingId, sourceRecordingTitle);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CodexNote &&
          other.id == this.id &&
          other.body == this.body &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.sourceRecordingId == this.sourceRecordingId &&
          other.sourceRecordingTitle == this.sourceRecordingTitle);
}

class CodexNotesCompanion extends UpdateCompanion<CodexNote> {
  final Value<String> id;
  final Value<String> body;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> sourceRecordingId;
  final Value<String?> sourceRecordingTitle;
  final Value<int> rowid;
  const CodexNotesCompanion({
    this.id = const Value.absent(),
    this.body = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.sourceRecordingId = const Value.absent(),
    this.sourceRecordingTitle = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CodexNotesCompanion.insert({
    required String id,
    required String body,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.sourceRecordingId = const Value.absent(),
    this.sourceRecordingTitle = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        body = Value(body),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<CodexNote> custom({
    Expression<String>? id,
    Expression<String>? body,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? sourceRecordingId,
    Expression<String>? sourceRecordingTitle,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (body != null) 'body': body,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (sourceRecordingId != null) 'source_recording_id': sourceRecordingId,
      if (sourceRecordingTitle != null)
        'source_recording_title': sourceRecordingTitle,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CodexNotesCompanion copyWith(
      {Value<String>? id,
      Value<String>? body,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<String?>? sourceRecordingId,
      Value<String?>? sourceRecordingTitle,
      Value<int>? rowid}) {
    return CodexNotesCompanion(
      id: id ?? this.id,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      sourceRecordingId: sourceRecordingId ?? this.sourceRecordingId,
      sourceRecordingTitle: sourceRecordingTitle ?? this.sourceRecordingTitle,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (sourceRecordingId.present) {
      map['source_recording_id'] = Variable<String>(sourceRecordingId.value);
    }
    if (sourceRecordingTitle.present) {
      map['source_recording_title'] =
          Variable<String>(sourceRecordingTitle.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CodexNotesCompanion(')
          ..write('id: $id, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('sourceRecordingId: $sourceRecordingId, ')
          ..write('sourceRecordingTitle: $sourceRecordingTitle, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GanttEntriesTable extends GanttEntries
    with TableInfo<$GanttEntriesTable, GanttEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GanttEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recordingIdMeta =
      const VerificationMeta('recordingId');
  @override
  late final GeneratedColumn<String> recordingId = GeneratedColumn<String>(
      'recording_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES recordings (id) ON DELETE CASCADE'));
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startDateMeta =
      const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
      'start_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _endDateMeta =
      const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
      'end_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _ownerMeta = const VerificationMeta('owner');
  @override
  late final GeneratedColumn<String> owner = GeneratedColumn<String>(
      'owner', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _workstreamMeta =
      const VerificationMeta('workstream');
  @override
  late final GeneratedColumn<String> workstream = GeneratedColumn<String>(
      'workstream', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _percentCompleteMeta =
      const VerificationMeta('percentComplete');
  @override
  late final GeneratedColumn<int> percentComplete = GeneratedColumn<int>(
      'percent_complete', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _milestoneMeta =
      const VerificationMeta('milestone');
  @override
  late final GeneratedColumn<bool> milestone = GeneratedColumn<bool>(
      'milestone', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("milestone" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _dependsOnJsonMeta =
      const VerificationMeta('dependsOnJson');
  @override
  late final GeneratedColumn<String> dependsOnJson = GeneratedColumn<String>(
      'depends_on_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dateBasisMeta =
      const VerificationMeta('dateBasis');
  @override
  late final GeneratedColumn<String> dateBasis = GeneratedColumn<String>(
      'date_basis', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('explicit'));
  static const VerificationMeta _sourceTaskIdMeta =
      const VerificationMeta('sourceTaskId');
  @override
  late final GeneratedColumn<String> sourceTaskId = GeneratedColumn<String>(
      'source_task_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        recordingId,
        title,
        startDate,
        endDate,
        owner,
        workstream,
        percentComplete,
        milestone,
        dependsOnJson,
        dateBasis,
        sourceTaskId,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gantt_entries';
  @override
  VerificationContext validateIntegrity(Insertable<GanttEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('recording_id')) {
      context.handle(
          _recordingIdMeta,
          recordingId.isAcceptableOrUnknown(
              data['recording_id']!, _recordingIdMeta));
    } else if (isInserting) {
      context.missing(_recordingIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta,
          startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta,
          endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('owner')) {
      context.handle(
          _ownerMeta, owner.isAcceptableOrUnknown(data['owner']!, _ownerMeta));
    }
    if (data.containsKey('workstream')) {
      context.handle(
          _workstreamMeta,
          workstream.isAcceptableOrUnknown(
              data['workstream']!, _workstreamMeta));
    }
    if (data.containsKey('percent_complete')) {
      context.handle(
          _percentCompleteMeta,
          percentComplete.isAcceptableOrUnknown(
              data['percent_complete']!, _percentCompleteMeta));
    }
    if (data.containsKey('milestone')) {
      context.handle(_milestoneMeta,
          milestone.isAcceptableOrUnknown(data['milestone']!, _milestoneMeta));
    }
    if (data.containsKey('depends_on_json')) {
      context.handle(
          _dependsOnJsonMeta,
          dependsOnJson.isAcceptableOrUnknown(
              data['depends_on_json']!, _dependsOnJsonMeta));
    }
    if (data.containsKey('date_basis')) {
      context.handle(_dateBasisMeta,
          dateBasis.isAcceptableOrUnknown(data['date_basis']!, _dateBasisMeta));
    }
    if (data.containsKey('source_task_id')) {
      context.handle(
          _sourceTaskIdMeta,
          sourceTaskId.isAcceptableOrUnknown(
              data['source_task_id']!, _sourceTaskIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GanttEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GanttEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      recordingId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recording_id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      startDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      endDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}end_date'])!,
      owner: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}owner']),
      workstream: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workstream']),
      percentComplete: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}percent_complete'])!,
      milestone: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}milestone'])!,
      dependsOnJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}depends_on_json']),
      dateBasis: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_basis'])!,
      sourceTaskId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_task_id']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $GanttEntriesTable createAlias(String alias) {
    return $GanttEntriesTable(attachedDatabase, alias);
  }
}

class GanttEntry extends DataClass implements Insertable<GanttEntry> {
  final String id;
  final String recordingId;
  final String title;

  /// Inclusive start and finish. A milestone stores the same date in both, so the
  /// zero-duration convention needs no special case anywhere downstream.
  final DateTime startDate;
  final DateTime endDate;

  /// Who is doing it, and which phase or workstream it belongs to. Free text: no two
  /// teams name their swimlanes the same way, and a picker would only be a worse
  /// version of typing.
  final String? owner;
  final String? workstream;

  /// 0-100, as reported. Never derived from the calendar — a bar whose dates have
  /// passed is late, not finished.
  final int percentComplete;
  final bool milestone;

  /// Other [GanttEntries.id] values that must finish first, as a JSON array. A join
  /// table would buy referential integrity the chart does not need: a dependency on an
  /// entry that has since been deleted is simply not drawn.
  final String? dependsOnJson;

  /// 'explicit' or 'inferred', matching DateBasis. An entry the user placed from a
  /// model's own guess without correcting it stays marked as inferred, because
  /// accepting a prefilled form does not turn a guess into something that was said.
  final String dateBasis;

  /// The note task this was placed from, when it came from one, so the tray beside the
  /// chart can stop offering work that is already on it.
  final String? sourceTaskId;
  final DateTime createdAt;
  final DateTime updatedAt;
  const GanttEntry(
      {required this.id,
      required this.recordingId,
      required this.title,
      required this.startDate,
      required this.endDate,
      this.owner,
      this.workstream,
      required this.percentComplete,
      required this.milestone,
      this.dependsOnJson,
      required this.dateBasis,
      this.sourceTaskId,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['recording_id'] = Variable<String>(recordingId);
    map['title'] = Variable<String>(title);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    if (!nullToAbsent || owner != null) {
      map['owner'] = Variable<String>(owner);
    }
    if (!nullToAbsent || workstream != null) {
      map['workstream'] = Variable<String>(workstream);
    }
    map['percent_complete'] = Variable<int>(percentComplete);
    map['milestone'] = Variable<bool>(milestone);
    if (!nullToAbsent || dependsOnJson != null) {
      map['depends_on_json'] = Variable<String>(dependsOnJson);
    }
    map['date_basis'] = Variable<String>(dateBasis);
    if (!nullToAbsent || sourceTaskId != null) {
      map['source_task_id'] = Variable<String>(sourceTaskId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  GanttEntriesCompanion toCompanion(bool nullToAbsent) {
    return GanttEntriesCompanion(
      id: Value(id),
      recordingId: Value(recordingId),
      title: Value(title),
      startDate: Value(startDate),
      endDate: Value(endDate),
      owner:
          owner == null && nullToAbsent ? const Value.absent() : Value(owner),
      workstream: workstream == null && nullToAbsent
          ? const Value.absent()
          : Value(workstream),
      percentComplete: Value(percentComplete),
      milestone: Value(milestone),
      dependsOnJson: dependsOnJson == null && nullToAbsent
          ? const Value.absent()
          : Value(dependsOnJson),
      dateBasis: Value(dateBasis),
      sourceTaskId: sourceTaskId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceTaskId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory GanttEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GanttEntry(
      id: serializer.fromJson<String>(json['id']),
      recordingId: serializer.fromJson<String>(json['recordingId']),
      title: serializer.fromJson<String>(json['title']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      owner: serializer.fromJson<String?>(json['owner']),
      workstream: serializer.fromJson<String?>(json['workstream']),
      percentComplete: serializer.fromJson<int>(json['percentComplete']),
      milestone: serializer.fromJson<bool>(json['milestone']),
      dependsOnJson: serializer.fromJson<String?>(json['dependsOnJson']),
      dateBasis: serializer.fromJson<String>(json['dateBasis']),
      sourceTaskId: serializer.fromJson<String?>(json['sourceTaskId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recordingId': serializer.toJson<String>(recordingId),
      'title': serializer.toJson<String>(title),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'owner': serializer.toJson<String?>(owner),
      'workstream': serializer.toJson<String?>(workstream),
      'percentComplete': serializer.toJson<int>(percentComplete),
      'milestone': serializer.toJson<bool>(milestone),
      'dependsOnJson': serializer.toJson<String?>(dependsOnJson),
      'dateBasis': serializer.toJson<String>(dateBasis),
      'sourceTaskId': serializer.toJson<String?>(sourceTaskId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  GanttEntry copyWith(
          {String? id,
          String? recordingId,
          String? title,
          DateTime? startDate,
          DateTime? endDate,
          Value<String?> owner = const Value.absent(),
          Value<String?> workstream = const Value.absent(),
          int? percentComplete,
          bool? milestone,
          Value<String?> dependsOnJson = const Value.absent(),
          String? dateBasis,
          Value<String?> sourceTaskId = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      GanttEntry(
        id: id ?? this.id,
        recordingId: recordingId ?? this.recordingId,
        title: title ?? this.title,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        owner: owner.present ? owner.value : this.owner,
        workstream: workstream.present ? workstream.value : this.workstream,
        percentComplete: percentComplete ?? this.percentComplete,
        milestone: milestone ?? this.milestone,
        dependsOnJson:
            dependsOnJson.present ? dependsOnJson.value : this.dependsOnJson,
        dateBasis: dateBasis ?? this.dateBasis,
        sourceTaskId:
            sourceTaskId.present ? sourceTaskId.value : this.sourceTaskId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  GanttEntry copyWithCompanion(GanttEntriesCompanion data) {
    return GanttEntry(
      id: data.id.present ? data.id.value : this.id,
      recordingId:
          data.recordingId.present ? data.recordingId.value : this.recordingId,
      title: data.title.present ? data.title.value : this.title,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      owner: data.owner.present ? data.owner.value : this.owner,
      workstream:
          data.workstream.present ? data.workstream.value : this.workstream,
      percentComplete: data.percentComplete.present
          ? data.percentComplete.value
          : this.percentComplete,
      milestone: data.milestone.present ? data.milestone.value : this.milestone,
      dependsOnJson: data.dependsOnJson.present
          ? data.dependsOnJson.value
          : this.dependsOnJson,
      dateBasis: data.dateBasis.present ? data.dateBasis.value : this.dateBasis,
      sourceTaskId: data.sourceTaskId.present
          ? data.sourceTaskId.value
          : this.sourceTaskId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GanttEntry(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('title: $title, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('owner: $owner, ')
          ..write('workstream: $workstream, ')
          ..write('percentComplete: $percentComplete, ')
          ..write('milestone: $milestone, ')
          ..write('dependsOnJson: $dependsOnJson, ')
          ..write('dateBasis: $dateBasis, ')
          ..write('sourceTaskId: $sourceTaskId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      recordingId,
      title,
      startDate,
      endDate,
      owner,
      workstream,
      percentComplete,
      milestone,
      dependsOnJson,
      dateBasis,
      sourceTaskId,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GanttEntry &&
          other.id == this.id &&
          other.recordingId == this.recordingId &&
          other.title == this.title &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.owner == this.owner &&
          other.workstream == this.workstream &&
          other.percentComplete == this.percentComplete &&
          other.milestone == this.milestone &&
          other.dependsOnJson == this.dependsOnJson &&
          other.dateBasis == this.dateBasis &&
          other.sourceTaskId == this.sourceTaskId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class GanttEntriesCompanion extends UpdateCompanion<GanttEntry> {
  final Value<String> id;
  final Value<String> recordingId;
  final Value<String> title;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<String?> owner;
  final Value<String?> workstream;
  final Value<int> percentComplete;
  final Value<bool> milestone;
  final Value<String?> dependsOnJson;
  final Value<String> dateBasis;
  final Value<String?> sourceTaskId;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const GanttEntriesCompanion({
    this.id = const Value.absent(),
    this.recordingId = const Value.absent(),
    this.title = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.owner = const Value.absent(),
    this.workstream = const Value.absent(),
    this.percentComplete = const Value.absent(),
    this.milestone = const Value.absent(),
    this.dependsOnJson = const Value.absent(),
    this.dateBasis = const Value.absent(),
    this.sourceTaskId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GanttEntriesCompanion.insert({
    required String id,
    required String recordingId,
    required String title,
    required DateTime startDate,
    required DateTime endDate,
    this.owner = const Value.absent(),
    this.workstream = const Value.absent(),
    this.percentComplete = const Value.absent(),
    this.milestone = const Value.absent(),
    this.dependsOnJson = const Value.absent(),
    this.dateBasis = const Value.absent(),
    this.sourceTaskId = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        recordingId = Value(recordingId),
        title = Value(title),
        startDate = Value(startDate),
        endDate = Value(endDate),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<GanttEntry> custom({
    Expression<String>? id,
    Expression<String>? recordingId,
    Expression<String>? title,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? owner,
    Expression<String>? workstream,
    Expression<int>? percentComplete,
    Expression<bool>? milestone,
    Expression<String>? dependsOnJson,
    Expression<String>? dateBasis,
    Expression<String>? sourceTaskId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordingId != null) 'recording_id': recordingId,
      if (title != null) 'title': title,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (owner != null) 'owner': owner,
      if (workstream != null) 'workstream': workstream,
      if (percentComplete != null) 'percent_complete': percentComplete,
      if (milestone != null) 'milestone': milestone,
      if (dependsOnJson != null) 'depends_on_json': dependsOnJson,
      if (dateBasis != null) 'date_basis': dateBasis,
      if (sourceTaskId != null) 'source_task_id': sourceTaskId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GanttEntriesCompanion copyWith(
      {Value<String>? id,
      Value<String>? recordingId,
      Value<String>? title,
      Value<DateTime>? startDate,
      Value<DateTime>? endDate,
      Value<String?>? owner,
      Value<String?>? workstream,
      Value<int>? percentComplete,
      Value<bool>? milestone,
      Value<String?>? dependsOnJson,
      Value<String>? dateBasis,
      Value<String?>? sourceTaskId,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return GanttEntriesCompanion(
      id: id ?? this.id,
      recordingId: recordingId ?? this.recordingId,
      title: title ?? this.title,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      owner: owner ?? this.owner,
      workstream: workstream ?? this.workstream,
      percentComplete: percentComplete ?? this.percentComplete,
      milestone: milestone ?? this.milestone,
      dependsOnJson: dependsOnJson ?? this.dependsOnJson,
      dateBasis: dateBasis ?? this.dateBasis,
      sourceTaskId: sourceTaskId ?? this.sourceTaskId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (recordingId.present) {
      map['recording_id'] = Variable<String>(recordingId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (owner.present) {
      map['owner'] = Variable<String>(owner.value);
    }
    if (workstream.present) {
      map['workstream'] = Variable<String>(workstream.value);
    }
    if (percentComplete.present) {
      map['percent_complete'] = Variable<int>(percentComplete.value);
    }
    if (milestone.present) {
      map['milestone'] = Variable<bool>(milestone.value);
    }
    if (dependsOnJson.present) {
      map['depends_on_json'] = Variable<String>(dependsOnJson.value);
    }
    if (dateBasis.present) {
      map['date_basis'] = Variable<String>(dateBasis.value);
    }
    if (sourceTaskId.present) {
      map['source_task_id'] = Variable<String>(sourceTaskId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GanttEntriesCompanion(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('title: $title, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('owner: $owner, ')
          ..write('workstream: $workstream, ')
          ..write('percentComplete: $percentComplete, ')
          ..write('milestone: $milestone, ')
          ..write('dependsOnJson: $dependsOnJson, ')
          ..write('dateBasis: $dateBasis, ')
          ..write('sourceTaskId: $sourceTaskId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecallChunksTable extends RecallChunks
    with TableInfo<$RecallChunksTable, RecallChunkRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecallChunksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _recordingIdMeta =
      const VerificationMeta('recordingId');
  @override
  late final GeneratedColumn<String> recordingId = GeneratedColumn<String>(
      'recording_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES recordings (id) ON DELETE CASCADE'));
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startMsMeta =
      const VerificationMeta('startMs');
  @override
  late final GeneratedColumn<int> startMs = GeneratedColumn<int>(
      'start_ms', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _endMsMeta = const VerificationMeta('endMs');
  @override
  late final GeneratedColumn<int> endMs = GeneratedColumn<int>(
      'end_ms', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _vectorMeta = const VerificationMeta('vector');
  @override
  late final GeneratedColumn<Uint8List> vector = GeneratedColumn<Uint8List>(
      'vector', aliasedName, false,
      type: DriftSqlType.blob, requiredDuringInsert: true);
  static const VerificationMeta _dimensionsMeta =
      const VerificationMeta('dimensions');
  @override
  late final GeneratedColumn<int> dimensions = GeneratedColumn<int>(
      'dimensions', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _embeddingModelMeta =
      const VerificationMeta('embeddingModel');
  @override
  late final GeneratedColumn<String> embeddingModel = GeneratedColumn<String>(
      'embedding_model', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _indexedAtMeta =
      const VerificationMeta('indexedAt');
  @override
  late final GeneratedColumn<DateTime> indexedAt = GeneratedColumn<DateTime>(
      'indexed_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        recordingId,
        kind,
        body,
        startMs,
        endMs,
        vector,
        dimensions,
        embeddingModel,
        indexedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recall_chunks';
  @override
  VerificationContext validateIntegrity(Insertable<RecallChunkRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('recording_id')) {
      context.handle(
          _recordingIdMeta,
          recordingId.isAcceptableOrUnknown(
              data['recording_id']!, _recordingIdMeta));
    } else if (isInserting) {
      context.missing(_recordingIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('start_ms')) {
      context.handle(_startMsMeta,
          startMs.isAcceptableOrUnknown(data['start_ms']!, _startMsMeta));
    }
    if (data.containsKey('end_ms')) {
      context.handle(
          _endMsMeta, endMs.isAcceptableOrUnknown(data['end_ms']!, _endMsMeta));
    }
    if (data.containsKey('vector')) {
      context.handle(_vectorMeta,
          vector.isAcceptableOrUnknown(data['vector']!, _vectorMeta));
    } else if (isInserting) {
      context.missing(_vectorMeta);
    }
    if (data.containsKey('dimensions')) {
      context.handle(
          _dimensionsMeta,
          dimensions.isAcceptableOrUnknown(
              data['dimensions']!, _dimensionsMeta));
    } else if (isInserting) {
      context.missing(_dimensionsMeta);
    }
    if (data.containsKey('embedding_model')) {
      context.handle(
          _embeddingModelMeta,
          embeddingModel.isAcceptableOrUnknown(
              data['embedding_model']!, _embeddingModelMeta));
    } else if (isInserting) {
      context.missing(_embeddingModelMeta);
    }
    if (data.containsKey('indexed_at')) {
      context.handle(_indexedAtMeta,
          indexedAt.isAcceptableOrUnknown(data['indexed_at']!, _indexedAtMeta));
    } else if (isInserting) {
      context.missing(_indexedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecallChunkRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecallChunkRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      recordingId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recording_id'])!,
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
      startMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}start_ms']),
      endMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}end_ms']),
      vector: attachedDatabase.typeMapping
          .read(DriftSqlType.blob, data['${effectivePrefix}vector'])!,
      dimensions: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}dimensions'])!,
      embeddingModel: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}embedding_model'])!,
      indexedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}indexed_at'])!,
    );
  }

  @override
  $RecallChunksTable createAlias(String alias) {
    return $RecallChunksTable(attachedDatabase, alias);
  }
}

class RecallChunkRow extends DataClass implements Insertable<RecallChunkRow> {
  /// Minted by RecallChunker as `<recordingId>:t3` or `<recordingId>:n12`, and stable
  /// for the same input — so re-indexing replaces rather than duplicates.
  final String id;
  final String recordingId;

  /// A RecallKind name: transcript, summary, extract or codex.
  final String kind;
  final String body;

  /// Where in the recording this was said. Null for note-derived passages that belong
  /// to the recording rather than to a moment in it.
  final int? startMs;
  final int? endMs;

  /// The vector, as little-endian float32. A blob rather than JSON: a 768-dimension
  /// vector is 3KB here against roughly 9KB of decimal text, and a few thousand
  /// passages make that the difference between a small file and a silly one.
  final Uint8List vector;

  /// Stored so a mismatch is noticed rather than silently returning nothing. Changing
  /// either invalidates every row.
  final int dimensions;
  final String embeddingModel;
  final DateTime indexedAt;
  const RecallChunkRow(
      {required this.id,
      required this.recordingId,
      required this.kind,
      required this.body,
      this.startMs,
      this.endMs,
      required this.vector,
      required this.dimensions,
      required this.embeddingModel,
      required this.indexedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['recording_id'] = Variable<String>(recordingId);
    map['kind'] = Variable<String>(kind);
    map['body'] = Variable<String>(body);
    if (!nullToAbsent || startMs != null) {
      map['start_ms'] = Variable<int>(startMs);
    }
    if (!nullToAbsent || endMs != null) {
      map['end_ms'] = Variable<int>(endMs);
    }
    map['vector'] = Variable<Uint8List>(vector);
    map['dimensions'] = Variable<int>(dimensions);
    map['embedding_model'] = Variable<String>(embeddingModel);
    map['indexed_at'] = Variable<DateTime>(indexedAt);
    return map;
  }

  RecallChunksCompanion toCompanion(bool nullToAbsent) {
    return RecallChunksCompanion(
      id: Value(id),
      recordingId: Value(recordingId),
      kind: Value(kind),
      body: Value(body),
      startMs: startMs == null && nullToAbsent
          ? const Value.absent()
          : Value(startMs),
      endMs:
          endMs == null && nullToAbsent ? const Value.absent() : Value(endMs),
      vector: Value(vector),
      dimensions: Value(dimensions),
      embeddingModel: Value(embeddingModel),
      indexedAt: Value(indexedAt),
    );
  }

  factory RecallChunkRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecallChunkRow(
      id: serializer.fromJson<String>(json['id']),
      recordingId: serializer.fromJson<String>(json['recordingId']),
      kind: serializer.fromJson<String>(json['kind']),
      body: serializer.fromJson<String>(json['body']),
      startMs: serializer.fromJson<int?>(json['startMs']),
      endMs: serializer.fromJson<int?>(json['endMs']),
      vector: serializer.fromJson<Uint8List>(json['vector']),
      dimensions: serializer.fromJson<int>(json['dimensions']),
      embeddingModel: serializer.fromJson<String>(json['embeddingModel']),
      indexedAt: serializer.fromJson<DateTime>(json['indexedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recordingId': serializer.toJson<String>(recordingId),
      'kind': serializer.toJson<String>(kind),
      'body': serializer.toJson<String>(body),
      'startMs': serializer.toJson<int?>(startMs),
      'endMs': serializer.toJson<int?>(endMs),
      'vector': serializer.toJson<Uint8List>(vector),
      'dimensions': serializer.toJson<int>(dimensions),
      'embeddingModel': serializer.toJson<String>(embeddingModel),
      'indexedAt': serializer.toJson<DateTime>(indexedAt),
    };
  }

  RecallChunkRow copyWith(
          {String? id,
          String? recordingId,
          String? kind,
          String? body,
          Value<int?> startMs = const Value.absent(),
          Value<int?> endMs = const Value.absent(),
          Uint8List? vector,
          int? dimensions,
          String? embeddingModel,
          DateTime? indexedAt}) =>
      RecallChunkRow(
        id: id ?? this.id,
        recordingId: recordingId ?? this.recordingId,
        kind: kind ?? this.kind,
        body: body ?? this.body,
        startMs: startMs.present ? startMs.value : this.startMs,
        endMs: endMs.present ? endMs.value : this.endMs,
        vector: vector ?? this.vector,
        dimensions: dimensions ?? this.dimensions,
        embeddingModel: embeddingModel ?? this.embeddingModel,
        indexedAt: indexedAt ?? this.indexedAt,
      );
  RecallChunkRow copyWithCompanion(RecallChunksCompanion data) {
    return RecallChunkRow(
      id: data.id.present ? data.id.value : this.id,
      recordingId:
          data.recordingId.present ? data.recordingId.value : this.recordingId,
      kind: data.kind.present ? data.kind.value : this.kind,
      body: data.body.present ? data.body.value : this.body,
      startMs: data.startMs.present ? data.startMs.value : this.startMs,
      endMs: data.endMs.present ? data.endMs.value : this.endMs,
      vector: data.vector.present ? data.vector.value : this.vector,
      dimensions:
          data.dimensions.present ? data.dimensions.value : this.dimensions,
      embeddingModel: data.embeddingModel.present
          ? data.embeddingModel.value
          : this.embeddingModel,
      indexedAt: data.indexedAt.present ? data.indexedAt.value : this.indexedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecallChunkRow(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('kind: $kind, ')
          ..write('body: $body, ')
          ..write('startMs: $startMs, ')
          ..write('endMs: $endMs, ')
          ..write('vector: $vector, ')
          ..write('dimensions: $dimensions, ')
          ..write('embeddingModel: $embeddingModel, ')
          ..write('indexedAt: $indexedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, recordingId, kind, body, startMs, endMs,
      $driftBlobEquality.hash(vector), dimensions, embeddingModel, indexedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecallChunkRow &&
          other.id == this.id &&
          other.recordingId == this.recordingId &&
          other.kind == this.kind &&
          other.body == this.body &&
          other.startMs == this.startMs &&
          other.endMs == this.endMs &&
          $driftBlobEquality.equals(other.vector, this.vector) &&
          other.dimensions == this.dimensions &&
          other.embeddingModel == this.embeddingModel &&
          other.indexedAt == this.indexedAt);
}

class RecallChunksCompanion extends UpdateCompanion<RecallChunkRow> {
  final Value<String> id;
  final Value<String> recordingId;
  final Value<String> kind;
  final Value<String> body;
  final Value<int?> startMs;
  final Value<int?> endMs;
  final Value<Uint8List> vector;
  final Value<int> dimensions;
  final Value<String> embeddingModel;
  final Value<DateTime> indexedAt;
  final Value<int> rowid;
  const RecallChunksCompanion({
    this.id = const Value.absent(),
    this.recordingId = const Value.absent(),
    this.kind = const Value.absent(),
    this.body = const Value.absent(),
    this.startMs = const Value.absent(),
    this.endMs = const Value.absent(),
    this.vector = const Value.absent(),
    this.dimensions = const Value.absent(),
    this.embeddingModel = const Value.absent(),
    this.indexedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecallChunksCompanion.insert({
    required String id,
    required String recordingId,
    required String kind,
    required String body,
    this.startMs = const Value.absent(),
    this.endMs = const Value.absent(),
    required Uint8List vector,
    required int dimensions,
    required String embeddingModel,
    required DateTime indexedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        recordingId = Value(recordingId),
        kind = Value(kind),
        body = Value(body),
        vector = Value(vector),
        dimensions = Value(dimensions),
        embeddingModel = Value(embeddingModel),
        indexedAt = Value(indexedAt);
  static Insertable<RecallChunkRow> custom({
    Expression<String>? id,
    Expression<String>? recordingId,
    Expression<String>? kind,
    Expression<String>? body,
    Expression<int>? startMs,
    Expression<int>? endMs,
    Expression<Uint8List>? vector,
    Expression<int>? dimensions,
    Expression<String>? embeddingModel,
    Expression<DateTime>? indexedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordingId != null) 'recording_id': recordingId,
      if (kind != null) 'kind': kind,
      if (body != null) 'body': body,
      if (startMs != null) 'start_ms': startMs,
      if (endMs != null) 'end_ms': endMs,
      if (vector != null) 'vector': vector,
      if (dimensions != null) 'dimensions': dimensions,
      if (embeddingModel != null) 'embedding_model': embeddingModel,
      if (indexedAt != null) 'indexed_at': indexedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecallChunksCompanion copyWith(
      {Value<String>? id,
      Value<String>? recordingId,
      Value<String>? kind,
      Value<String>? body,
      Value<int?>? startMs,
      Value<int?>? endMs,
      Value<Uint8List>? vector,
      Value<int>? dimensions,
      Value<String>? embeddingModel,
      Value<DateTime>? indexedAt,
      Value<int>? rowid}) {
    return RecallChunksCompanion(
      id: id ?? this.id,
      recordingId: recordingId ?? this.recordingId,
      kind: kind ?? this.kind,
      body: body ?? this.body,
      startMs: startMs ?? this.startMs,
      endMs: endMs ?? this.endMs,
      vector: vector ?? this.vector,
      dimensions: dimensions ?? this.dimensions,
      embeddingModel: embeddingModel ?? this.embeddingModel,
      indexedAt: indexedAt ?? this.indexedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (recordingId.present) {
      map['recording_id'] = Variable<String>(recordingId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (startMs.present) {
      map['start_ms'] = Variable<int>(startMs.value);
    }
    if (endMs.present) {
      map['end_ms'] = Variable<int>(endMs.value);
    }
    if (vector.present) {
      map['vector'] = Variable<Uint8List>(vector.value);
    }
    if (dimensions.present) {
      map['dimensions'] = Variable<int>(dimensions.value);
    }
    if (embeddingModel.present) {
      map['embedding_model'] = Variable<String>(embeddingModel.value);
    }
    if (indexedAt.present) {
      map['indexed_at'] = Variable<DateTime>(indexedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecallChunksCompanion(')
          ..write('id: $id, ')
          ..write('recordingId: $recordingId, ')
          ..write('kind: $kind, ')
          ..write('body: $body, ')
          ..write('startMs: $startMs, ')
          ..write('endMs: $endMs, ')
          ..write('vector: $vector, ')
          ..write('dimensions: $dimensions, ')
          ..write('embeddingModel: $embeddingModel, ')
          ..write('indexedAt: $indexedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TagsTable extends Tags with TableInfo<$TagsTable, TagRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _normalizedMeta =
      const VerificationMeta('normalized');
  @override
  late final GeneratedColumn<String> normalized = GeneratedColumn<String>(
      'normalized', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, name, normalized, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tags';
  @override
  VerificationContext validateIntegrity(Insertable<TagRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('normalized')) {
      context.handle(
          _normalizedMeta,
          normalized.isAcceptableOrUnknown(
              data['normalized']!, _normalizedMeta));
    } else if (isInserting) {
      context.missing(_normalizedMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {normalized},
      ];
  @override
  TagRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TagRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      normalized: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}normalized'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $TagsTable createAlias(String alias) {
    return $TagsTable(attachedDatabase, alias);
  }
}

class TagRow extends DataClass implements Insertable<TagRow> {
  final String id;

  /// As typed, and shown as typed.
  final String name;

  /// Lower-cased, trimmed, whitespace collapsed. "Work", "work" and " Work " are one
  /// tag: a filter that silently splits across three spellings of the same word is worse
  /// than no filter, because the missing recordings look deleted.
  final String normalized;
  final DateTime createdAt;
  const TagRow(
      {required this.id,
      required this.name,
      required this.normalized,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['normalized'] = Variable<String>(normalized);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TagsCompanion toCompanion(bool nullToAbsent) {
    return TagsCompanion(
      id: Value(id),
      name: Value(name),
      normalized: Value(normalized),
      createdAt: Value(createdAt),
    );
  }

  factory TagRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TagRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      normalized: serializer.fromJson<String>(json['normalized']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'normalized': serializer.toJson<String>(normalized),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  TagRow copyWith(
          {String? id,
          String? name,
          String? normalized,
          DateTime? createdAt}) =>
      TagRow(
        id: id ?? this.id,
        name: name ?? this.name,
        normalized: normalized ?? this.normalized,
        createdAt: createdAt ?? this.createdAt,
      );
  TagRow copyWithCompanion(TagsCompanion data) {
    return TagRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      normalized:
          data.normalized.present ? data.normalized.value : this.normalized,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TagRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('normalized: $normalized, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, normalized, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TagRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.normalized == this.normalized &&
          other.createdAt == this.createdAt);
}

class TagsCompanion extends UpdateCompanion<TagRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> normalized;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const TagsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.normalized = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TagsCompanion.insert({
    required String id,
    required String name,
    required String normalized,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        normalized = Value(normalized),
        createdAt = Value(createdAt);
  static Insertable<TagRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? normalized,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (normalized != null) 'normalized': normalized,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TagsCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? normalized,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return TagsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      normalized: normalized ?? this.normalized,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (normalized.present) {
      map['normalized'] = Variable<String>(normalized.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TagsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('normalized: $normalized, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecordingTagsTable extends RecordingTags
    with TableInfo<$RecordingTagsTable, RecordingTagRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecordingTagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _recordingIdMeta =
      const VerificationMeta('recordingId');
  @override
  late final GeneratedColumn<String> recordingId = GeneratedColumn<String>(
      'recording_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES recordings (id) ON DELETE CASCADE'));
  static const VerificationMeta _tagIdMeta = const VerificationMeta('tagId');
  @override
  late final GeneratedColumn<String> tagId = GeneratedColumn<String>(
      'tag_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES tags (id) ON DELETE CASCADE'));
  @override
  List<GeneratedColumn> get $columns => [recordingId, tagId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recording_tags';
  @override
  VerificationContext validateIntegrity(Insertable<RecordingTagRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('recording_id')) {
      context.handle(
          _recordingIdMeta,
          recordingId.isAcceptableOrUnknown(
              data['recording_id']!, _recordingIdMeta));
    } else if (isInserting) {
      context.missing(_recordingIdMeta);
    }
    if (data.containsKey('tag_id')) {
      context.handle(
          _tagIdMeta, tagId.isAcceptableOrUnknown(data['tag_id']!, _tagIdMeta));
    } else if (isInserting) {
      context.missing(_tagIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {recordingId, tagId};
  @override
  RecordingTagRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecordingTagRow(
      recordingId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recording_id'])!,
      tagId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}tag_id'])!,
    );
  }

  @override
  $RecordingTagsTable createAlias(String alias) {
    return $RecordingTagsTable(attachedDatabase, alias);
  }
}

class RecordingTagRow extends DataClass implements Insertable<RecordingTagRow> {
  final String recordingId;
  final String tagId;
  const RecordingTagRow({required this.recordingId, required this.tagId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['recording_id'] = Variable<String>(recordingId);
    map['tag_id'] = Variable<String>(tagId);
    return map;
  }

  RecordingTagsCompanion toCompanion(bool nullToAbsent) {
    return RecordingTagsCompanion(
      recordingId: Value(recordingId),
      tagId: Value(tagId),
    );
  }

  factory RecordingTagRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecordingTagRow(
      recordingId: serializer.fromJson<String>(json['recordingId']),
      tagId: serializer.fromJson<String>(json['tagId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'recordingId': serializer.toJson<String>(recordingId),
      'tagId': serializer.toJson<String>(tagId),
    };
  }

  RecordingTagRow copyWith({String? recordingId, String? tagId}) =>
      RecordingTagRow(
        recordingId: recordingId ?? this.recordingId,
        tagId: tagId ?? this.tagId,
      );
  RecordingTagRow copyWithCompanion(RecordingTagsCompanion data) {
    return RecordingTagRow(
      recordingId:
          data.recordingId.present ? data.recordingId.value : this.recordingId,
      tagId: data.tagId.present ? data.tagId.value : this.tagId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecordingTagRow(')
          ..write('recordingId: $recordingId, ')
          ..write('tagId: $tagId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(recordingId, tagId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecordingTagRow &&
          other.recordingId == this.recordingId &&
          other.tagId == this.tagId);
}

class RecordingTagsCompanion extends UpdateCompanion<RecordingTagRow> {
  final Value<String> recordingId;
  final Value<String> tagId;
  final Value<int> rowid;
  const RecordingTagsCompanion({
    this.recordingId = const Value.absent(),
    this.tagId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecordingTagsCompanion.insert({
    required String recordingId,
    required String tagId,
    this.rowid = const Value.absent(),
  })  : recordingId = Value(recordingId),
        tagId = Value(tagId);
  static Insertable<RecordingTagRow> custom({
    Expression<String>? recordingId,
    Expression<String>? tagId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (recordingId != null) 'recording_id': recordingId,
      if (tagId != null) 'tag_id': tagId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecordingTagsCompanion copyWith(
      {Value<String>? recordingId, Value<String>? tagId, Value<int>? rowid}) {
    return RecordingTagsCompanion(
      recordingId: recordingId ?? this.recordingId,
      tagId: tagId ?? this.tagId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (recordingId.present) {
      map['recording_id'] = Variable<String>(recordingId.value);
    }
    if (tagId.present) {
      map['tag_id'] = Variable<String>(tagId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecordingTagsCompanion(')
          ..write('recordingId: $recordingId, ')
          ..write('tagId: $tagId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudyProgressEntriesTable extends StudyProgressEntries
    with TableInfo<$StudyProgressEntriesTable, StudyProgressRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudyProgressEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _recordingIdMeta =
      const VerificationMeta('recordingId');
  @override
  late final GeneratedColumn<String> recordingId = GeneratedColumn<String>(
      'recording_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES recordings (id) ON DELETE CASCADE'));
  static const VerificationMeta _itemKeyMeta =
      const VerificationMeta('itemKey');
  @override
  late final GeneratedColumn<String> itemKey = GeneratedColumn<String>(
      'item_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _boxMeta = const VerificationMeta('box');
  @override
  late final GeneratedColumn<int> box = GeneratedColumn<int>(
      'box', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _reviewsMeta =
      const VerificationMeta('reviews');
  @override
  late final GeneratedColumn<int> reviews = GeneratedColumn<int>(
      'reviews', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lapsesMeta = const VerificationMeta('lapses');
  @override
  late final GeneratedColumn<int> lapses = GeneratedColumn<int>(
      'lapses', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastReviewedAtMeta =
      const VerificationMeta('lastReviewedAt');
  @override
  late final GeneratedColumn<DateTime> lastReviewedAt =
      GeneratedColumn<DateTime>('last_reviewed_at', aliasedName, true,
          type: DriftSqlType.dateTime, requiredDuringInsert: false);
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
      'due_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [recordingId, itemKey, box, reviews, lapses, lastReviewedAt, dueAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'study_progress_entries';
  @override
  VerificationContext validateIntegrity(Insertable<StudyProgressRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('recording_id')) {
      context.handle(
          _recordingIdMeta,
          recordingId.isAcceptableOrUnknown(
              data['recording_id']!, _recordingIdMeta));
    } else if (isInserting) {
      context.missing(_recordingIdMeta);
    }
    if (data.containsKey('item_key')) {
      context.handle(_itemKeyMeta,
          itemKey.isAcceptableOrUnknown(data['item_key']!, _itemKeyMeta));
    } else if (isInserting) {
      context.missing(_itemKeyMeta);
    }
    if (data.containsKey('box')) {
      context.handle(
          _boxMeta, box.isAcceptableOrUnknown(data['box']!, _boxMeta));
    }
    if (data.containsKey('reviews')) {
      context.handle(_reviewsMeta,
          reviews.isAcceptableOrUnknown(data['reviews']!, _reviewsMeta));
    }
    if (data.containsKey('lapses')) {
      context.handle(_lapsesMeta,
          lapses.isAcceptableOrUnknown(data['lapses']!, _lapsesMeta));
    }
    if (data.containsKey('last_reviewed_at')) {
      context.handle(
          _lastReviewedAtMeta,
          lastReviewedAt.isAcceptableOrUnknown(
              data['last_reviewed_at']!, _lastReviewedAtMeta));
    }
    if (data.containsKey('due_at')) {
      context.handle(
          _dueAtMeta, dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {recordingId, itemKey};
  @override
  StudyProgressRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudyProgressRow(
      recordingId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}recording_id'])!,
      itemKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}item_key'])!,
      box: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}box'])!,
      reviews: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reviews'])!,
      lapses: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}lapses'])!,
      lastReviewedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_reviewed_at']),
      dueAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_at']),
    );
  }

  @override
  $StudyProgressEntriesTable createAlias(String alias) {
    return $StudyProgressEntriesTable(attachedDatabase, alias);
  }
}

class StudyProgressRow extends DataClass
    implements Insertable<StudyProgressRow> {
  final String recordingId;
  final String itemKey;
  final int box;
  final int reviews;
  final int lapses;
  final DateTime? lastReviewedAt;
  final DateTime? dueAt;
  const StudyProgressRow(
      {required this.recordingId,
      required this.itemKey,
      required this.box,
      required this.reviews,
      required this.lapses,
      this.lastReviewedAt,
      this.dueAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['recording_id'] = Variable<String>(recordingId);
    map['item_key'] = Variable<String>(itemKey);
    map['box'] = Variable<int>(box);
    map['reviews'] = Variable<int>(reviews);
    map['lapses'] = Variable<int>(lapses);
    if (!nullToAbsent || lastReviewedAt != null) {
      map['last_reviewed_at'] = Variable<DateTime>(lastReviewedAt);
    }
    if (!nullToAbsent || dueAt != null) {
      map['due_at'] = Variable<DateTime>(dueAt);
    }
    return map;
  }

  StudyProgressEntriesCompanion toCompanion(bool nullToAbsent) {
    return StudyProgressEntriesCompanion(
      recordingId: Value(recordingId),
      itemKey: Value(itemKey),
      box: Value(box),
      reviews: Value(reviews),
      lapses: Value(lapses),
      lastReviewedAt: lastReviewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReviewedAt),
      dueAt:
          dueAt == null && nullToAbsent ? const Value.absent() : Value(dueAt),
    );
  }

  factory StudyProgressRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudyProgressRow(
      recordingId: serializer.fromJson<String>(json['recordingId']),
      itemKey: serializer.fromJson<String>(json['itemKey']),
      box: serializer.fromJson<int>(json['box']),
      reviews: serializer.fromJson<int>(json['reviews']),
      lapses: serializer.fromJson<int>(json['lapses']),
      lastReviewedAt: serializer.fromJson<DateTime?>(json['lastReviewedAt']),
      dueAt: serializer.fromJson<DateTime?>(json['dueAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'recordingId': serializer.toJson<String>(recordingId),
      'itemKey': serializer.toJson<String>(itemKey),
      'box': serializer.toJson<int>(box),
      'reviews': serializer.toJson<int>(reviews),
      'lapses': serializer.toJson<int>(lapses),
      'lastReviewedAt': serializer.toJson<DateTime?>(lastReviewedAt),
      'dueAt': serializer.toJson<DateTime?>(dueAt),
    };
  }

  StudyProgressRow copyWith(
          {String? recordingId,
          String? itemKey,
          int? box,
          int? reviews,
          int? lapses,
          Value<DateTime?> lastReviewedAt = const Value.absent(),
          Value<DateTime?> dueAt = const Value.absent()}) =>
      StudyProgressRow(
        recordingId: recordingId ?? this.recordingId,
        itemKey: itemKey ?? this.itemKey,
        box: box ?? this.box,
        reviews: reviews ?? this.reviews,
        lapses: lapses ?? this.lapses,
        lastReviewedAt:
            lastReviewedAt.present ? lastReviewedAt.value : this.lastReviewedAt,
        dueAt: dueAt.present ? dueAt.value : this.dueAt,
      );
  StudyProgressRow copyWithCompanion(StudyProgressEntriesCompanion data) {
    return StudyProgressRow(
      recordingId:
          data.recordingId.present ? data.recordingId.value : this.recordingId,
      itemKey: data.itemKey.present ? data.itemKey.value : this.itemKey,
      box: data.box.present ? data.box.value : this.box,
      reviews: data.reviews.present ? data.reviews.value : this.reviews,
      lapses: data.lapses.present ? data.lapses.value : this.lapses,
      lastReviewedAt: data.lastReviewedAt.present
          ? data.lastReviewedAt.value
          : this.lastReviewedAt,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudyProgressRow(')
          ..write('recordingId: $recordingId, ')
          ..write('itemKey: $itemKey, ')
          ..write('box: $box, ')
          ..write('reviews: $reviews, ')
          ..write('lapses: $lapses, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('dueAt: $dueAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      recordingId, itemKey, box, reviews, lapses, lastReviewedAt, dueAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudyProgressRow &&
          other.recordingId == this.recordingId &&
          other.itemKey == this.itemKey &&
          other.box == this.box &&
          other.reviews == this.reviews &&
          other.lapses == this.lapses &&
          other.lastReviewedAt == this.lastReviewedAt &&
          other.dueAt == this.dueAt);
}

class StudyProgressEntriesCompanion extends UpdateCompanion<StudyProgressRow> {
  final Value<String> recordingId;
  final Value<String> itemKey;
  final Value<int> box;
  final Value<int> reviews;
  final Value<int> lapses;
  final Value<DateTime?> lastReviewedAt;
  final Value<DateTime?> dueAt;
  final Value<int> rowid;
  const StudyProgressEntriesCompanion({
    this.recordingId = const Value.absent(),
    this.itemKey = const Value.absent(),
    this.box = const Value.absent(),
    this.reviews = const Value.absent(),
    this.lapses = const Value.absent(),
    this.lastReviewedAt = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudyProgressEntriesCompanion.insert({
    required String recordingId,
    required String itemKey,
    this.box = const Value.absent(),
    this.reviews = const Value.absent(),
    this.lapses = const Value.absent(),
    this.lastReviewedAt = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : recordingId = Value(recordingId),
        itemKey = Value(itemKey);
  static Insertable<StudyProgressRow> custom({
    Expression<String>? recordingId,
    Expression<String>? itemKey,
    Expression<int>? box,
    Expression<int>? reviews,
    Expression<int>? lapses,
    Expression<DateTime>? lastReviewedAt,
    Expression<DateTime>? dueAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (recordingId != null) 'recording_id': recordingId,
      if (itemKey != null) 'item_key': itemKey,
      if (box != null) 'box': box,
      if (reviews != null) 'reviews': reviews,
      if (lapses != null) 'lapses': lapses,
      if (lastReviewedAt != null) 'last_reviewed_at': lastReviewedAt,
      if (dueAt != null) 'due_at': dueAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudyProgressEntriesCompanion copyWith(
      {Value<String>? recordingId,
      Value<String>? itemKey,
      Value<int>? box,
      Value<int>? reviews,
      Value<int>? lapses,
      Value<DateTime?>? lastReviewedAt,
      Value<DateTime?>? dueAt,
      Value<int>? rowid}) {
    return StudyProgressEntriesCompanion(
      recordingId: recordingId ?? this.recordingId,
      itemKey: itemKey ?? this.itemKey,
      box: box ?? this.box,
      reviews: reviews ?? this.reviews,
      lapses: lapses ?? this.lapses,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      dueAt: dueAt ?? this.dueAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (recordingId.present) {
      map['recording_id'] = Variable<String>(recordingId.value);
    }
    if (itemKey.present) {
      map['item_key'] = Variable<String>(itemKey.value);
    }
    if (box.present) {
      map['box'] = Variable<int>(box.value);
    }
    if (reviews.present) {
      map['reviews'] = Variable<int>(reviews.value);
    }
    if (lapses.present) {
      map['lapses'] = Variable<int>(lapses.value);
    }
    if (lastReviewedAt.present) {
      map['last_reviewed_at'] = Variable<DateTime>(lastReviewedAt.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudyProgressEntriesCompanion(')
          ..write('recordingId: $recordingId, ')
          ..write('itemKey: $itemKey, ')
          ..write('box: $box, ')
          ..write('reviews: $reviews, ')
          ..write('lapses: $lapses, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('dueAt: $dueAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$TranscriptDatabase extends GeneratedDatabase {
  _$TranscriptDatabase(QueryExecutor e) : super(e);
  $TranscriptDatabaseManager get managers => $TranscriptDatabaseManager(this);
  late final $RecordingsTable recordings = $RecordingsTable(this);
  late final $ChunksTable chunks = $ChunksTable(this);
  late final $NoteTemplatesTable noteTemplates = $NoteTemplatesTable(this);
  late final $ActionRemindersTable actionReminders =
      $ActionRemindersTable(this);
  late final $PrivacyAuditsTable privacyAudits = $PrivacyAuditsTable(this);
  late final $CodexNotesTable codexNotes = $CodexNotesTable(this);
  late final $GanttEntriesTable ganttEntries = $GanttEntriesTable(this);
  late final $RecallChunksTable recallChunks = $RecallChunksTable(this);
  late final $TagsTable tags = $TagsTable(this);
  late final $RecordingTagsTable recordingTags = $RecordingTagsTable(this);
  late final $StudyProgressEntriesTable studyProgressEntries =
      $StudyProgressEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        recordings,
        chunks,
        noteTemplates,
        actionReminders,
        privacyAudits,
        codexNotes,
        ganttEntries,
        recallChunks,
        tags,
        recordingTags,
        studyProgressEntries
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('recordings',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('chunks', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('recordings',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('action_reminders', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('recordings',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('codex_notes', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('recordings',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('gantt_entries', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('recordings',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('recall_chunks', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('recordings',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('recording_tags', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('tags',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('recording_tags', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('recordings',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('study_progress_entries', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$RecordingsTableCreateCompanionBuilder = RecordingsCompanion Function({
  required String id,
  Value<String> title,
  required DateTime startedAt,
  Value<int> durationMs,
  Value<String?> audioPath,
  Value<String?> transcriptionProviderId,
  Value<String?> structuringProviderId,
  Value<String?> structuringModel,
  Value<String?> noteJson,
  Value<String?> noteSchemaVersion,
  Value<String?> promptVersion,
  Value<int?> inputTokens,
  Value<int?> outputTokens,
  Value<String?> transcriptText,
  Value<String?> transcriptSegmentsJson,
  Value<String?> speakerNamesJson,
  Value<String?> cleanedTranscriptText,
  Value<bool> priority,
  Value<bool> localOnly,
  Value<String?> templateId,
  Value<String?> language,
  Value<String?> folder,
  Value<int> rowid,
});
typedef $$RecordingsTableUpdateCompanionBuilder = RecordingsCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<DateTime> startedAt,
  Value<int> durationMs,
  Value<String?> audioPath,
  Value<String?> transcriptionProviderId,
  Value<String?> structuringProviderId,
  Value<String?> structuringModel,
  Value<String?> noteJson,
  Value<String?> noteSchemaVersion,
  Value<String?> promptVersion,
  Value<int?> inputTokens,
  Value<int?> outputTokens,
  Value<String?> transcriptText,
  Value<String?> transcriptSegmentsJson,
  Value<String?> speakerNamesJson,
  Value<String?> cleanedTranscriptText,
  Value<bool> priority,
  Value<bool> localOnly,
  Value<String?> templateId,
  Value<String?> language,
  Value<String?> folder,
  Value<int> rowid,
});

final class $$RecordingsTableReferences
    extends BaseReferences<_$TranscriptDatabase, $RecordingsTable, Recording> {
  $$RecordingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ChunksTable, List<Chunk>> _chunksRefsTable(
          _$TranscriptDatabase db) =>
      MultiTypedResultKey.fromTable(db.chunks,
          aliasName: 'recordings__id__chunks__recording_id');

  $$ChunksTableProcessedTableManager get chunksRefs {
    final manager = $$ChunksTableTableManager($_db, $_db.chunks)
        .filter((f) => f.recordingId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_chunksRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ActionRemindersTable, List<ActionReminder>>
      _actionRemindersRefsTable(_$TranscriptDatabase db) =>
          MultiTypedResultKey.fromTable(db.actionReminders,
              aliasName: 'recordings__id__action_reminders__recording_id');

  $$ActionRemindersTableProcessedTableManager get actionRemindersRefs {
    final manager = $$ActionRemindersTableTableManager(
            $_db, $_db.actionReminders)
        .filter((f) => f.recordingId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_actionRemindersRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$CodexNotesTable, List<CodexNote>>
      _codexNotesRefsTable(_$TranscriptDatabase db) =>
          MultiTypedResultKey.fromTable(db.codexNotes,
              aliasName: 'recordings__id__codex_notes__source_recording_id');

  $$CodexNotesTableProcessedTableManager get codexNotesRefs {
    final manager = $$CodexNotesTableTableManager($_db, $_db.codexNotes).filter(
        (f) => f.sourceRecordingId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_codexNotesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$GanttEntriesTable, List<GanttEntry>>
      _ganttEntriesRefsTable(_$TranscriptDatabase db) =>
          MultiTypedResultKey.fromTable(db.ganttEntries,
              aliasName: 'recordings__id__gantt_entries__recording_id');

  $$GanttEntriesTableProcessedTableManager get ganttEntriesRefs {
    final manager = $$GanttEntriesTableTableManager($_db, $_db.ganttEntries)
        .filter((f) => f.recordingId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ganttEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$RecallChunksTable, List<RecallChunkRow>>
      _recallChunksRefsTable(_$TranscriptDatabase db) =>
          MultiTypedResultKey.fromTable(db.recallChunks,
              aliasName: 'recordings__id__recall_chunks__recording_id');

  $$RecallChunksTableProcessedTableManager get recallChunksRefs {
    final manager = $$RecallChunksTableTableManager($_db, $_db.recallChunks)
        .filter((f) => f.recordingId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_recallChunksRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$RecordingTagsTable, List<RecordingTagRow>>
      _recordingTagsRefsTable(_$TranscriptDatabase db) =>
          MultiTypedResultKey.fromTable(db.recordingTags,
              aliasName: 'recordings__id__recording_tags__recording_id');

  $$RecordingTagsTableProcessedTableManager get recordingTagsRefs {
    final manager = $$RecordingTagsTableTableManager($_db, $_db.recordingTags)
        .filter((f) => f.recordingId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_recordingTagsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$StudyProgressEntriesTable, List<StudyProgressRow>>
      _studyProgressEntriesRefsTable(_$TranscriptDatabase db) =>
          MultiTypedResultKey.fromTable(db.studyProgressEntries,
              aliasName:
                  'recordings__id__study_progress_entries__recording_id');

  $$StudyProgressEntriesTableProcessedTableManager
      get studyProgressEntriesRefs {
    final manager = $$StudyProgressEntriesTableTableManager(
            $_db, $_db.studyProgressEntries)
        .filter((f) => f.recordingId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_studyProgressEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$RecordingsTableFilterComposer
    extends Composer<_$TranscriptDatabase, $RecordingsTable> {
  $$RecordingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get audioPath => $composableBuilder(
      column: $table.audioPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transcriptionProviderId => $composableBuilder(
      column: $table.transcriptionProviderId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get structuringProviderId => $composableBuilder(
      column: $table.structuringProviderId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get structuringModel => $composableBuilder(
      column: $table.structuringModel,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get noteJson => $composableBuilder(
      column: $table.noteJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get noteSchemaVersion => $composableBuilder(
      column: $table.noteSchemaVersion,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get promptVersion => $composableBuilder(
      column: $table.promptVersion, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get inputTokens => $composableBuilder(
      column: $table.inputTokens, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get outputTokens => $composableBuilder(
      column: $table.outputTokens, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transcriptText => $composableBuilder(
      column: $table.transcriptText,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transcriptSegmentsJson => $composableBuilder(
      column: $table.transcriptSegmentsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get speakerNamesJson => $composableBuilder(
      column: $table.speakerNamesJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cleanedTranscriptText => $composableBuilder(
      column: $table.cleanedTranscriptText,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get priority => $composableBuilder(
      column: $table.priority, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get localOnly => $composableBuilder(
      column: $table.localOnly, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get templateId => $composableBuilder(
      column: $table.templateId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get language => $composableBuilder(
      column: $table.language, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get folder => $composableBuilder(
      column: $table.folder, builder: (column) => ColumnFilters(column));

  Expression<bool> chunksRefs(
      Expression<bool> Function($$ChunksTableFilterComposer f) f) {
    final $$ChunksTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.chunks,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChunksTableFilterComposer(
              $db: $db,
              $table: $db.chunks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> actionRemindersRefs(
      Expression<bool> Function($$ActionRemindersTableFilterComposer f) f) {
    final $$ActionRemindersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.actionReminders,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ActionRemindersTableFilterComposer(
              $db: $db,
              $table: $db.actionReminders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> codexNotesRefs(
      Expression<bool> Function($$CodexNotesTableFilterComposer f) f) {
    final $$CodexNotesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.codexNotes,
        getReferencedColumn: (t) => t.sourceRecordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CodexNotesTableFilterComposer(
              $db: $db,
              $table: $db.codexNotes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> ganttEntriesRefs(
      Expression<bool> Function($$GanttEntriesTableFilterComposer f) f) {
    final $$GanttEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ganttEntries,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GanttEntriesTableFilterComposer(
              $db: $db,
              $table: $db.ganttEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> recallChunksRefs(
      Expression<bool> Function($$RecallChunksTableFilterComposer f) f) {
    final $$RecallChunksTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.recallChunks,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecallChunksTableFilterComposer(
              $db: $db,
              $table: $db.recallChunks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> recordingTagsRefs(
      Expression<bool> Function($$RecordingTagsTableFilterComposer f) f) {
    final $$RecordingTagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.recordingTags,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingTagsTableFilterComposer(
              $db: $db,
              $table: $db.recordingTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> studyProgressEntriesRefs(
      Expression<bool> Function($$StudyProgressEntriesTableFilterComposer f)
          f) {
    final $$StudyProgressEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.studyProgressEntries,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$StudyProgressEntriesTableFilterComposer(
              $db: $db,
              $table: $db.studyProgressEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$RecordingsTableOrderingComposer
    extends Composer<_$TranscriptDatabase, $RecordingsTable> {
  $$RecordingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get audioPath => $composableBuilder(
      column: $table.audioPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transcriptionProviderId => $composableBuilder(
      column: $table.transcriptionProviderId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get structuringProviderId => $composableBuilder(
      column: $table.structuringProviderId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get structuringModel => $composableBuilder(
      column: $table.structuringModel,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get noteJson => $composableBuilder(
      column: $table.noteJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get noteSchemaVersion => $composableBuilder(
      column: $table.noteSchemaVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get promptVersion => $composableBuilder(
      column: $table.promptVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get inputTokens => $composableBuilder(
      column: $table.inputTokens, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get outputTokens => $composableBuilder(
      column: $table.outputTokens,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transcriptText => $composableBuilder(
      column: $table.transcriptText,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transcriptSegmentsJson => $composableBuilder(
      column: $table.transcriptSegmentsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get speakerNamesJson => $composableBuilder(
      column: $table.speakerNamesJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cleanedTranscriptText => $composableBuilder(
      column: $table.cleanedTranscriptText,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get priority => $composableBuilder(
      column: $table.priority, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get localOnly => $composableBuilder(
      column: $table.localOnly, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get templateId => $composableBuilder(
      column: $table.templateId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get language => $composableBuilder(
      column: $table.language, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get folder => $composableBuilder(
      column: $table.folder, builder: (column) => ColumnOrderings(column));
}

class $$RecordingsTableAnnotationComposer
    extends Composer<_$TranscriptDatabase, $RecordingsTable> {
  $$RecordingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => column);

  GeneratedColumn<String> get audioPath =>
      $composableBuilder(column: $table.audioPath, builder: (column) => column);

  GeneratedColumn<String> get transcriptionProviderId => $composableBuilder(
      column: $table.transcriptionProviderId, builder: (column) => column);

  GeneratedColumn<String> get structuringProviderId => $composableBuilder(
      column: $table.structuringProviderId, builder: (column) => column);

  GeneratedColumn<String> get structuringModel => $composableBuilder(
      column: $table.structuringModel, builder: (column) => column);

  GeneratedColumn<String> get noteJson =>
      $composableBuilder(column: $table.noteJson, builder: (column) => column);

  GeneratedColumn<String> get noteSchemaVersion => $composableBuilder(
      column: $table.noteSchemaVersion, builder: (column) => column);

  GeneratedColumn<String> get promptVersion => $composableBuilder(
      column: $table.promptVersion, builder: (column) => column);

  GeneratedColumn<int> get inputTokens => $composableBuilder(
      column: $table.inputTokens, builder: (column) => column);

  GeneratedColumn<int> get outputTokens => $composableBuilder(
      column: $table.outputTokens, builder: (column) => column);

  GeneratedColumn<String> get transcriptText => $composableBuilder(
      column: $table.transcriptText, builder: (column) => column);

  GeneratedColumn<String> get transcriptSegmentsJson => $composableBuilder(
      column: $table.transcriptSegmentsJson, builder: (column) => column);

  GeneratedColumn<String> get speakerNamesJson => $composableBuilder(
      column: $table.speakerNamesJson, builder: (column) => column);

  GeneratedColumn<String> get cleanedTranscriptText => $composableBuilder(
      column: $table.cleanedTranscriptText, builder: (column) => column);

  GeneratedColumn<bool> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<bool> get localOnly =>
      $composableBuilder(column: $table.localOnly, builder: (column) => column);

  GeneratedColumn<String> get templateId => $composableBuilder(
      column: $table.templateId, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get folder =>
      $composableBuilder(column: $table.folder, builder: (column) => column);

  Expression<T> chunksRefs<T extends Object>(
      Expression<T> Function($$ChunksTableAnnotationComposer a) f) {
    final $$ChunksTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.chunks,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ChunksTableAnnotationComposer(
              $db: $db,
              $table: $db.chunks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> actionRemindersRefs<T extends Object>(
      Expression<T> Function($$ActionRemindersTableAnnotationComposer a) f) {
    final $$ActionRemindersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.actionReminders,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ActionRemindersTableAnnotationComposer(
              $db: $db,
              $table: $db.actionReminders,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> codexNotesRefs<T extends Object>(
      Expression<T> Function($$CodexNotesTableAnnotationComposer a) f) {
    final $$CodexNotesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.codexNotes,
        getReferencedColumn: (t) => t.sourceRecordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CodexNotesTableAnnotationComposer(
              $db: $db,
              $table: $db.codexNotes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> ganttEntriesRefs<T extends Object>(
      Expression<T> Function($$GanttEntriesTableAnnotationComposer a) f) {
    final $$GanttEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.ganttEntries,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$GanttEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.ganttEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> recallChunksRefs<T extends Object>(
      Expression<T> Function($$RecallChunksTableAnnotationComposer a) f) {
    final $$RecallChunksTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.recallChunks,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecallChunksTableAnnotationComposer(
              $db: $db,
              $table: $db.recallChunks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> recordingTagsRefs<T extends Object>(
      Expression<T> Function($$RecordingTagsTableAnnotationComposer a) f) {
    final $$RecordingTagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.recordingTags,
        getReferencedColumn: (t) => t.recordingId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingTagsTableAnnotationComposer(
              $db: $db,
              $table: $db.recordingTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> studyProgressEntriesRefs<T extends Object>(
      Expression<T> Function($$StudyProgressEntriesTableAnnotationComposer a)
          f) {
    final $$StudyProgressEntriesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.studyProgressEntries,
            getReferencedColumn: (t) => t.recordingId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$StudyProgressEntriesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.studyProgressEntries,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$RecordingsTableTableManager extends RootTableManager<
    _$TranscriptDatabase,
    $RecordingsTable,
    Recording,
    $$RecordingsTableFilterComposer,
    $$RecordingsTableOrderingComposer,
    $$RecordingsTableAnnotationComposer,
    $$RecordingsTableCreateCompanionBuilder,
    $$RecordingsTableUpdateCompanionBuilder,
    (Recording, $$RecordingsTableReferences),
    Recording,
    PrefetchHooks Function(
        {bool chunksRefs,
        bool actionRemindersRefs,
        bool codexNotesRefs,
        bool ganttEntriesRefs,
        bool recallChunksRefs,
        bool recordingTagsRefs,
        bool studyProgressEntriesRefs})> {
  $$RecordingsTableTableManager(_$TranscriptDatabase db, $RecordingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecordingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecordingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecordingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<DateTime> startedAt = const Value.absent(),
            Value<int> durationMs = const Value.absent(),
            Value<String?> audioPath = const Value.absent(),
            Value<String?> transcriptionProviderId = const Value.absent(),
            Value<String?> structuringProviderId = const Value.absent(),
            Value<String?> structuringModel = const Value.absent(),
            Value<String?> noteJson = const Value.absent(),
            Value<String?> noteSchemaVersion = const Value.absent(),
            Value<String?> promptVersion = const Value.absent(),
            Value<int?> inputTokens = const Value.absent(),
            Value<int?> outputTokens = const Value.absent(),
            Value<String?> transcriptText = const Value.absent(),
            Value<String?> transcriptSegmentsJson = const Value.absent(),
            Value<String?> speakerNamesJson = const Value.absent(),
            Value<String?> cleanedTranscriptText = const Value.absent(),
            Value<bool> priority = const Value.absent(),
            Value<bool> localOnly = const Value.absent(),
            Value<String?> templateId = const Value.absent(),
            Value<String?> language = const Value.absent(),
            Value<String?> folder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RecordingsCompanion(
            id: id,
            title: title,
            startedAt: startedAt,
            durationMs: durationMs,
            audioPath: audioPath,
            transcriptionProviderId: transcriptionProviderId,
            structuringProviderId: structuringProviderId,
            structuringModel: structuringModel,
            noteJson: noteJson,
            noteSchemaVersion: noteSchemaVersion,
            promptVersion: promptVersion,
            inputTokens: inputTokens,
            outputTokens: outputTokens,
            transcriptText: transcriptText,
            transcriptSegmentsJson: transcriptSegmentsJson,
            speakerNamesJson: speakerNamesJson,
            cleanedTranscriptText: cleanedTranscriptText,
            priority: priority,
            localOnly: localOnly,
            templateId: templateId,
            language: language,
            folder: folder,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String> title = const Value.absent(),
            required DateTime startedAt,
            Value<int> durationMs = const Value.absent(),
            Value<String?> audioPath = const Value.absent(),
            Value<String?> transcriptionProviderId = const Value.absent(),
            Value<String?> structuringProviderId = const Value.absent(),
            Value<String?> structuringModel = const Value.absent(),
            Value<String?> noteJson = const Value.absent(),
            Value<String?> noteSchemaVersion = const Value.absent(),
            Value<String?> promptVersion = const Value.absent(),
            Value<int?> inputTokens = const Value.absent(),
            Value<int?> outputTokens = const Value.absent(),
            Value<String?> transcriptText = const Value.absent(),
            Value<String?> transcriptSegmentsJson = const Value.absent(),
            Value<String?> speakerNamesJson = const Value.absent(),
            Value<String?> cleanedTranscriptText = const Value.absent(),
            Value<bool> priority = const Value.absent(),
            Value<bool> localOnly = const Value.absent(),
            Value<String?> templateId = const Value.absent(),
            Value<String?> language = const Value.absent(),
            Value<String?> folder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RecordingsCompanion.insert(
            id: id,
            title: title,
            startedAt: startedAt,
            durationMs: durationMs,
            audioPath: audioPath,
            transcriptionProviderId: transcriptionProviderId,
            structuringProviderId: structuringProviderId,
            structuringModel: structuringModel,
            noteJson: noteJson,
            noteSchemaVersion: noteSchemaVersion,
            promptVersion: promptVersion,
            inputTokens: inputTokens,
            outputTokens: outputTokens,
            transcriptText: transcriptText,
            transcriptSegmentsJson: transcriptSegmentsJson,
            speakerNamesJson: speakerNamesJson,
            cleanedTranscriptText: cleanedTranscriptText,
            priority: priority,
            localOnly: localOnly,
            templateId: templateId,
            language: language,
            folder: folder,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$RecordingsTable, Recording>(table),
                    $$RecordingsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {chunksRefs = false,
              actionRemindersRefs = false,
              codexNotesRefs = false,
              ganttEntriesRefs = false,
              recallChunksRefs = false,
              recordingTagsRefs = false,
              studyProgressEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (chunksRefs) db.chunks,
                if (actionRemindersRefs) db.actionReminders,
                if (codexNotesRefs) db.codexNotes,
                if (ganttEntriesRefs) db.ganttEntries,
                if (recallChunksRefs) db.recallChunks,
                if (recordingTagsRefs) db.recordingTags,
                if (studyProgressEntriesRefs) db.studyProgressEntries
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (chunksRefs)
                    await $_getPrefetchedData<Recording, $RecordingsTable,
                            Chunk>(
                        currentTable: table,
                        referencedTable:
                            $$RecordingsTableReferences._chunksRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RecordingsTableReferences(db, table, p0)
                                .chunksRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.recordingId == item.id),
                        typedResults: items),
                  if (actionRemindersRefs)
                    await $_getPrefetchedData<Recording, $RecordingsTable,
                            ActionReminder>(
                        currentTable: table,
                        referencedTable: $$RecordingsTableReferences
                            ._actionRemindersRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RecordingsTableReferences(db, table, p0)
                                .actionRemindersRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.recordingId == item.id),
                        typedResults: items),
                  if (codexNotesRefs)
                    await $_getPrefetchedData<Recording, $RecordingsTable,
                            CodexNote>(
                        currentTable: table,
                        referencedTable: $$RecordingsTableReferences
                            ._codexNotesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RecordingsTableReferences(db, table, p0)
                                .codexNotesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.sourceRecordingId == item.id),
                        typedResults: items),
                  if (ganttEntriesRefs)
                    await $_getPrefetchedData<Recording, $RecordingsTable,
                            GanttEntry>(
                        currentTable: table,
                        referencedTable: $$RecordingsTableReferences
                            ._ganttEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RecordingsTableReferences(db, table, p0)
                                .ganttEntriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.recordingId == item.id),
                        typedResults: items),
                  if (recallChunksRefs)
                    await $_getPrefetchedData<Recording, $RecordingsTable,
                            RecallChunkRow>(
                        currentTable: table,
                        referencedTable: $$RecordingsTableReferences
                            ._recallChunksRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RecordingsTableReferences(db, table, p0)
                                .recallChunksRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.recordingId == item.id),
                        typedResults: items),
                  if (recordingTagsRefs)
                    await $_getPrefetchedData<Recording, $RecordingsTable,
                            RecordingTagRow>(
                        currentTable: table,
                        referencedTable: $$RecordingsTableReferences
                            ._recordingTagsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RecordingsTableReferences(db, table, p0)
                                .recordingTagsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.recordingId == item.id),
                        typedResults: items),
                  if (studyProgressEntriesRefs)
                    await $_getPrefetchedData<Recording, $RecordingsTable,
                            StudyProgressRow>(
                        currentTable: table,
                        referencedTable: $$RecordingsTableReferences
                            ._studyProgressEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$RecordingsTableReferences(db, table, p0)
                                .studyProgressEntriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.recordingId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$RecordingsTableProcessedTableManager = ProcessedTableManager<
    _$TranscriptDatabase,
    $RecordingsTable,
    Recording,
    $$RecordingsTableFilterComposer,
    $$RecordingsTableOrderingComposer,
    $$RecordingsTableAnnotationComposer,
    $$RecordingsTableCreateCompanionBuilder,
    $$RecordingsTableUpdateCompanionBuilder,
    (Recording, $$RecordingsTableReferences),
    Recording,
    PrefetchHooks Function(
        {bool chunksRefs,
        bool actionRemindersRefs,
        bool codexNotesRefs,
        bool ganttEntriesRefs,
        bool recallChunksRefs,
        bool recordingTagsRefs,
        bool studyProgressEntriesRefs})>;
typedef $$ChunksTableCreateCompanionBuilder = ChunksCompanion Function({
  required String id,
  required String recordingId,
  required int chunkIndex,
  required int startMs,
  required int contentStartMs,
  required int endMs,
  Value<String?> path,
  Value<int?> bytes,
  required ChunkState state,
  Value<int> attempts,
  Value<DateTime?> nextAttemptAt,
  Value<String?> transcriptText,
  Value<String?> segmentsJson,
  Value<String?> error,
  Value<int> rowid,
});
typedef $$ChunksTableUpdateCompanionBuilder = ChunksCompanion Function({
  Value<String> id,
  Value<String> recordingId,
  Value<int> chunkIndex,
  Value<int> startMs,
  Value<int> contentStartMs,
  Value<int> endMs,
  Value<String?> path,
  Value<int?> bytes,
  Value<ChunkState> state,
  Value<int> attempts,
  Value<DateTime?> nextAttemptAt,
  Value<String?> transcriptText,
  Value<String?> segmentsJson,
  Value<String?> error,
  Value<int> rowid,
});

final class $$ChunksTableReferences
    extends BaseReferences<_$TranscriptDatabase, $ChunksTable, Chunk> {
  $$ChunksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RecordingsTable _recordingIdTable(_$TranscriptDatabase db) =>
      db.recordings.createAlias('chunks__recording_id__recordings__id');

  $$RecordingsTableProcessedTableManager get recordingId {
    final $_column = $_itemColumn<String>('recording_id')!;

    final manager = $$RecordingsTableTableManager($_db, $_db.recordings)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recordingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ChunksTableFilterComposer
    extends Composer<_$TranscriptDatabase, $ChunksTable> {
  $$ChunksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get chunkIndex => $composableBuilder(
      column: $table.chunkIndex, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get startMs => $composableBuilder(
      column: $table.startMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get contentStartMs => $composableBuilder(
      column: $table.contentStartMs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get endMs => $composableBuilder(
      column: $table.endMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get path => $composableBuilder(
      column: $table.path, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get bytes => $composableBuilder(
      column: $table.bytes, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<ChunkState, ChunkState, String> get state =>
      $composableBuilder(
          column: $table.state,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get nextAttemptAt => $composableBuilder(
      column: $table.nextAttemptAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get transcriptText => $composableBuilder(
      column: $table.transcriptText,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get segmentsJson => $composableBuilder(
      column: $table.segmentsJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get error => $composableBuilder(
      column: $table.error, builder: (column) => ColumnFilters(column));

  $$RecordingsTableFilterComposer get recordingId {
    final $$RecordingsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableFilterComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ChunksTableOrderingComposer
    extends Composer<_$TranscriptDatabase, $ChunksTable> {
  $$ChunksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get chunkIndex => $composableBuilder(
      column: $table.chunkIndex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get startMs => $composableBuilder(
      column: $table.startMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get contentStartMs => $composableBuilder(
      column: $table.contentStartMs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get endMs => $composableBuilder(
      column: $table.endMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get path => $composableBuilder(
      column: $table.path, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get bytes => $composableBuilder(
      column: $table.bytes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get nextAttemptAt => $composableBuilder(
      column: $table.nextAttemptAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get transcriptText => $composableBuilder(
      column: $table.transcriptText,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get segmentsJson => $composableBuilder(
      column: $table.segmentsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get error => $composableBuilder(
      column: $table.error, builder: (column) => ColumnOrderings(column));

  $$RecordingsTableOrderingComposer get recordingId {
    final $$RecordingsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableOrderingComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ChunksTableAnnotationComposer
    extends Composer<_$TranscriptDatabase, $ChunksTable> {
  $$ChunksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get chunkIndex => $composableBuilder(
      column: $table.chunkIndex, builder: (column) => column);

  GeneratedColumn<int> get startMs =>
      $composableBuilder(column: $table.startMs, builder: (column) => column);

  GeneratedColumn<int> get contentStartMs => $composableBuilder(
      column: $table.contentStartMs, builder: (column) => column);

  GeneratedColumn<int> get endMs =>
      $composableBuilder(column: $table.endMs, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<int> get bytes =>
      $composableBuilder(column: $table.bytes, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ChunkState, String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<DateTime> get nextAttemptAt => $composableBuilder(
      column: $table.nextAttemptAt, builder: (column) => column);

  GeneratedColumn<String> get transcriptText => $composableBuilder(
      column: $table.transcriptText, builder: (column) => column);

  GeneratedColumn<String> get segmentsJson => $composableBuilder(
      column: $table.segmentsJson, builder: (column) => column);

  GeneratedColumn<String> get error =>
      $composableBuilder(column: $table.error, builder: (column) => column);

  $$RecordingsTableAnnotationComposer get recordingId {
    final $$RecordingsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableAnnotationComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ChunksTableTableManager extends RootTableManager<
    _$TranscriptDatabase,
    $ChunksTable,
    Chunk,
    $$ChunksTableFilterComposer,
    $$ChunksTableOrderingComposer,
    $$ChunksTableAnnotationComposer,
    $$ChunksTableCreateCompanionBuilder,
    $$ChunksTableUpdateCompanionBuilder,
    (Chunk, $$ChunksTableReferences),
    Chunk,
    PrefetchHooks Function({bool recordingId})> {
  $$ChunksTableTableManager(_$TranscriptDatabase db, $ChunksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChunksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChunksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChunksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> recordingId = const Value.absent(),
            Value<int> chunkIndex = const Value.absent(),
            Value<int> startMs = const Value.absent(),
            Value<int> contentStartMs = const Value.absent(),
            Value<int> endMs = const Value.absent(),
            Value<String?> path = const Value.absent(),
            Value<int?> bytes = const Value.absent(),
            Value<ChunkState> state = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<DateTime?> nextAttemptAt = const Value.absent(),
            Value<String?> transcriptText = const Value.absent(),
            Value<String?> segmentsJson = const Value.absent(),
            Value<String?> error = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ChunksCompanion(
            id: id,
            recordingId: recordingId,
            chunkIndex: chunkIndex,
            startMs: startMs,
            contentStartMs: contentStartMs,
            endMs: endMs,
            path: path,
            bytes: bytes,
            state: state,
            attempts: attempts,
            nextAttemptAt: nextAttemptAt,
            transcriptText: transcriptText,
            segmentsJson: segmentsJson,
            error: error,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String recordingId,
            required int chunkIndex,
            required int startMs,
            required int contentStartMs,
            required int endMs,
            Value<String?> path = const Value.absent(),
            Value<int?> bytes = const Value.absent(),
            required ChunkState state,
            Value<int> attempts = const Value.absent(),
            Value<DateTime?> nextAttemptAt = const Value.absent(),
            Value<String?> transcriptText = const Value.absent(),
            Value<String?> segmentsJson = const Value.absent(),
            Value<String?> error = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ChunksCompanion.insert(
            id: id,
            recordingId: recordingId,
            chunkIndex: chunkIndex,
            startMs: startMs,
            contentStartMs: contentStartMs,
            endMs: endMs,
            path: path,
            bytes: bytes,
            state: state,
            attempts: attempts,
            nextAttemptAt: nextAttemptAt,
            transcriptText: transcriptText,
            segmentsJson: segmentsJson,
            error: error,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ChunksTable, Chunk>(table),
                    $$ChunksTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({recordingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (recordingId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recordingId,
                    referencedTable:
                        $$ChunksTableReferences._recordingIdTable(db),
                    referencedColumn:
                        $$ChunksTableReferences._recordingIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ChunksTableProcessedTableManager = ProcessedTableManager<
    _$TranscriptDatabase,
    $ChunksTable,
    Chunk,
    $$ChunksTableFilterComposer,
    $$ChunksTableOrderingComposer,
    $$ChunksTableAnnotationComposer,
    $$ChunksTableCreateCompanionBuilder,
    $$ChunksTableUpdateCompanionBuilder,
    (Chunk, $$ChunksTableReferences),
    Chunk,
    PrefetchHooks Function({bool recordingId})>;
typedef $$NoteTemplatesTableCreateCompanionBuilder = NoteTemplatesCompanion
    Function({
  required String id,
  required String name,
  required String instructions,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$NoteTemplatesTableUpdateCompanionBuilder = NoteTemplatesCompanion
    Function({
  Value<String> id,
  Value<String> name,
  Value<String> instructions,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$NoteTemplatesTableFilterComposer
    extends Composer<_$TranscriptDatabase, $NoteTemplatesTable> {
  $$NoteTemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get instructions => $composableBuilder(
      column: $table.instructions, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$NoteTemplatesTableOrderingComposer
    extends Composer<_$TranscriptDatabase, $NoteTemplatesTable> {
  $$NoteTemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get instructions => $composableBuilder(
      column: $table.instructions,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$NoteTemplatesTableAnnotationComposer
    extends Composer<_$TranscriptDatabase, $NoteTemplatesTable> {
  $$NoteTemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get instructions => $composableBuilder(
      column: $table.instructions, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$NoteTemplatesTableTableManager extends RootTableManager<
    _$TranscriptDatabase,
    $NoteTemplatesTable,
    NoteTemplate,
    $$NoteTemplatesTableFilterComposer,
    $$NoteTemplatesTableOrderingComposer,
    $$NoteTemplatesTableAnnotationComposer,
    $$NoteTemplatesTableCreateCompanionBuilder,
    $$NoteTemplatesTableUpdateCompanionBuilder,
    (
      NoteTemplate,
      BaseReferences<_$TranscriptDatabase, $NoteTemplatesTable, NoteTemplate>
    ),
    NoteTemplate,
    PrefetchHooks Function()> {
  $$NoteTemplatesTableTableManager(
      _$TranscriptDatabase db, $NoteTemplatesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NoteTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NoteTemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NoteTemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> instructions = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NoteTemplatesCompanion(
            id: id,
            name: name,
            instructions: instructions,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String instructions,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              NoteTemplatesCompanion.insert(
            id: id,
            name: name,
            instructions: instructions,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$NoteTemplatesTable, NoteTemplate>(table),
                    BaseReferences<_$TranscriptDatabase, $NoteTemplatesTable,
                        NoteTemplate>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$NoteTemplatesTableProcessedTableManager = ProcessedTableManager<
    _$TranscriptDatabase,
    $NoteTemplatesTable,
    NoteTemplate,
    $$NoteTemplatesTableFilterComposer,
    $$NoteTemplatesTableOrderingComposer,
    $$NoteTemplatesTableAnnotationComposer,
    $$NoteTemplatesTableCreateCompanionBuilder,
    $$NoteTemplatesTableUpdateCompanionBuilder,
    (
      NoteTemplate,
      BaseReferences<_$TranscriptDatabase, $NoteTemplatesTable, NoteTemplate>
    ),
    NoteTemplate,
    PrefetchHooks Function()>;
typedef $$ActionRemindersTableCreateCompanionBuilder = ActionRemindersCompanion
    Function({
  required String id,
  required String recordingId,
  required String taskId,
  required String title,
  required DateTime remindAt,
  Value<bool> enabled,
  Value<bool> completed,
  Value<int> rowid,
});
typedef $$ActionRemindersTableUpdateCompanionBuilder = ActionRemindersCompanion
    Function({
  Value<String> id,
  Value<String> recordingId,
  Value<String> taskId,
  Value<String> title,
  Value<DateTime> remindAt,
  Value<bool> enabled,
  Value<bool> completed,
  Value<int> rowid,
});

final class $$ActionRemindersTableReferences extends BaseReferences<
    _$TranscriptDatabase, $ActionRemindersTable, ActionReminder> {
  $$ActionRemindersTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $RecordingsTable _recordingIdTable(_$TranscriptDatabase db) =>
      db.recordings
          .createAlias('action_reminders__recording_id__recordings__id');

  $$RecordingsTableProcessedTableManager get recordingId {
    final $_column = $_itemColumn<String>('recording_id')!;

    final manager = $$RecordingsTableTableManager($_db, $_db.recordings)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recordingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ActionRemindersTableFilterComposer
    extends Composer<_$TranscriptDatabase, $ActionRemindersTable> {
  $$ActionRemindersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get taskId => $composableBuilder(
      column: $table.taskId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get remindAt => $composableBuilder(
      column: $table.remindAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get enabled => $composableBuilder(
      column: $table.enabled, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get completed => $composableBuilder(
      column: $table.completed, builder: (column) => ColumnFilters(column));

  $$RecordingsTableFilterComposer get recordingId {
    final $$RecordingsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableFilterComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ActionRemindersTableOrderingComposer
    extends Composer<_$TranscriptDatabase, $ActionRemindersTable> {
  $$ActionRemindersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get taskId => $composableBuilder(
      column: $table.taskId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get remindAt => $composableBuilder(
      column: $table.remindAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get enabled => $composableBuilder(
      column: $table.enabled, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get completed => $composableBuilder(
      column: $table.completed, builder: (column) => ColumnOrderings(column));

  $$RecordingsTableOrderingComposer get recordingId {
    final $$RecordingsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableOrderingComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ActionRemindersTableAnnotationComposer
    extends Composer<_$TranscriptDatabase, $ActionRemindersTable> {
  $$ActionRemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get taskId =>
      $composableBuilder(column: $table.taskId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get remindAt =>
      $composableBuilder(column: $table.remindAt, builder: (column) => column);

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  $$RecordingsTableAnnotationComposer get recordingId {
    final $$RecordingsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableAnnotationComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ActionRemindersTableTableManager extends RootTableManager<
    _$TranscriptDatabase,
    $ActionRemindersTable,
    ActionReminder,
    $$ActionRemindersTableFilterComposer,
    $$ActionRemindersTableOrderingComposer,
    $$ActionRemindersTableAnnotationComposer,
    $$ActionRemindersTableCreateCompanionBuilder,
    $$ActionRemindersTableUpdateCompanionBuilder,
    (ActionReminder, $$ActionRemindersTableReferences),
    ActionReminder,
    PrefetchHooks Function({bool recordingId})> {
  $$ActionRemindersTableTableManager(
      _$TranscriptDatabase db, $ActionRemindersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActionRemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActionRemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActionRemindersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> recordingId = const Value.absent(),
            Value<String> taskId = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<DateTime> remindAt = const Value.absent(),
            Value<bool> enabled = const Value.absent(),
            Value<bool> completed = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ActionRemindersCompanion(
            id: id,
            recordingId: recordingId,
            taskId: taskId,
            title: title,
            remindAt: remindAt,
            enabled: enabled,
            completed: completed,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String recordingId,
            required String taskId,
            required String title,
            required DateTime remindAt,
            Value<bool> enabled = const Value.absent(),
            Value<bool> completed = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ActionRemindersCompanion.insert(
            id: id,
            recordingId: recordingId,
            taskId: taskId,
            title: title,
            remindAt: remindAt,
            enabled: enabled,
            completed: completed,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$ActionRemindersTable, ActionReminder>(table),
                    $$ActionRemindersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({recordingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (recordingId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recordingId,
                    referencedTable:
                        $$ActionRemindersTableReferences._recordingIdTable(db),
                    referencedColumn: $$ActionRemindersTableReferences
                        ._recordingIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ActionRemindersTableProcessedTableManager = ProcessedTableManager<
    _$TranscriptDatabase,
    $ActionRemindersTable,
    ActionReminder,
    $$ActionRemindersTableFilterComposer,
    $$ActionRemindersTableOrderingComposer,
    $$ActionRemindersTableAnnotationComposer,
    $$ActionRemindersTableCreateCompanionBuilder,
    $$ActionRemindersTableUpdateCompanionBuilder,
    (ActionReminder, $$ActionRemindersTableReferences),
    ActionReminder,
    PrefetchHooks Function({bool recordingId})>;
typedef $$PrivacyAuditsTableCreateCompanionBuilder = PrivacyAuditsCompanion
    Function({
  required String id,
  required DateTime createdAt,
  required String action,
  required String detail,
  Value<int> rowid,
});
typedef $$PrivacyAuditsTableUpdateCompanionBuilder = PrivacyAuditsCompanion
    Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<String> action,
  Value<String> detail,
  Value<int> rowid,
});

class $$PrivacyAuditsTableFilterComposer
    extends Composer<_$TranscriptDatabase, $PrivacyAuditsTable> {
  $$PrivacyAuditsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get detail => $composableBuilder(
      column: $table.detail, builder: (column) => ColumnFilters(column));
}

class $$PrivacyAuditsTableOrderingComposer
    extends Composer<_$TranscriptDatabase, $PrivacyAuditsTable> {
  $$PrivacyAuditsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get action => $composableBuilder(
      column: $table.action, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get detail => $composableBuilder(
      column: $table.detail, builder: (column) => ColumnOrderings(column));
}

class $$PrivacyAuditsTableAnnotationComposer
    extends Composer<_$TranscriptDatabase, $PrivacyAuditsTable> {
  $$PrivacyAuditsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => column);
}

class $$PrivacyAuditsTableTableManager extends RootTableManager<
    _$TranscriptDatabase,
    $PrivacyAuditsTable,
    PrivacyAudit,
    $$PrivacyAuditsTableFilterComposer,
    $$PrivacyAuditsTableOrderingComposer,
    $$PrivacyAuditsTableAnnotationComposer,
    $$PrivacyAuditsTableCreateCompanionBuilder,
    $$PrivacyAuditsTableUpdateCompanionBuilder,
    (
      PrivacyAudit,
      BaseReferences<_$TranscriptDatabase, $PrivacyAuditsTable, PrivacyAudit>
    ),
    PrivacyAudit,
    PrefetchHooks Function()> {
  $$PrivacyAuditsTableTableManager(
      _$TranscriptDatabase db, $PrivacyAuditsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrivacyAuditsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrivacyAuditsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrivacyAuditsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<String> action = const Value.absent(),
            Value<String> detail = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PrivacyAuditsCompanion(
            id: id,
            createdAt: createdAt,
            action: action,
            detail: detail,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required DateTime createdAt,
            required String action,
            required String detail,
            Value<int> rowid = const Value.absent(),
          }) =>
              PrivacyAuditsCompanion.insert(
            id: id,
            createdAt: createdAt,
            action: action,
            detail: detail,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$PrivacyAuditsTable, PrivacyAudit>(table),
                    BaseReferences<_$TranscriptDatabase, $PrivacyAuditsTable,
                        PrivacyAudit>(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PrivacyAuditsTableProcessedTableManager = ProcessedTableManager<
    _$TranscriptDatabase,
    $PrivacyAuditsTable,
    PrivacyAudit,
    $$PrivacyAuditsTableFilterComposer,
    $$PrivacyAuditsTableOrderingComposer,
    $$PrivacyAuditsTableAnnotationComposer,
    $$PrivacyAuditsTableCreateCompanionBuilder,
    $$PrivacyAuditsTableUpdateCompanionBuilder,
    (
      PrivacyAudit,
      BaseReferences<_$TranscriptDatabase, $PrivacyAuditsTable, PrivacyAudit>
    ),
    PrivacyAudit,
    PrefetchHooks Function()>;
typedef $$CodexNotesTableCreateCompanionBuilder = CodexNotesCompanion Function({
  required String id,
  required String body,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<String?> sourceRecordingId,
  Value<String?> sourceRecordingTitle,
  Value<int> rowid,
});
typedef $$CodexNotesTableUpdateCompanionBuilder = CodexNotesCompanion Function({
  Value<String> id,
  Value<String> body,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String?> sourceRecordingId,
  Value<String?> sourceRecordingTitle,
  Value<int> rowid,
});

final class $$CodexNotesTableReferences
    extends BaseReferences<_$TranscriptDatabase, $CodexNotesTable, CodexNote> {
  $$CodexNotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RecordingsTable _sourceRecordingIdTable(_$TranscriptDatabase db) =>
      db.recordings
          .createAlias('codex_notes__source_recording_id__recordings__id');

  $$RecordingsTableProcessedTableManager? get sourceRecordingId {
    final $_column = $_itemColumn<String>('source_recording_id');
    if ($_column == null) return null;
    final manager = $$RecordingsTableTableManager($_db, $_db.recordings)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceRecordingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$CodexNotesTableFilterComposer
    extends Composer<_$TranscriptDatabase, $CodexNotesTable> {
  $$CodexNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceRecordingTitle => $composableBuilder(
      column: $table.sourceRecordingTitle,
      builder: (column) => ColumnFilters(column));

  $$RecordingsTableFilterComposer get sourceRecordingId {
    final $$RecordingsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sourceRecordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableFilterComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CodexNotesTableOrderingComposer
    extends Composer<_$TranscriptDatabase, $CodexNotesTable> {
  $$CodexNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceRecordingTitle => $composableBuilder(
      column: $table.sourceRecordingTitle,
      builder: (column) => ColumnOrderings(column));

  $$RecordingsTableOrderingComposer get sourceRecordingId {
    final $$RecordingsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sourceRecordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableOrderingComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CodexNotesTableAnnotationComposer
    extends Composer<_$TranscriptDatabase, $CodexNotesTable> {
  $$CodexNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get sourceRecordingTitle => $composableBuilder(
      column: $table.sourceRecordingTitle, builder: (column) => column);

  $$RecordingsTableAnnotationComposer get sourceRecordingId {
    final $$RecordingsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sourceRecordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableAnnotationComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CodexNotesTableTableManager extends RootTableManager<
    _$TranscriptDatabase,
    $CodexNotesTable,
    CodexNote,
    $$CodexNotesTableFilterComposer,
    $$CodexNotesTableOrderingComposer,
    $$CodexNotesTableAnnotationComposer,
    $$CodexNotesTableCreateCompanionBuilder,
    $$CodexNotesTableUpdateCompanionBuilder,
    (CodexNote, $$CodexNotesTableReferences),
    CodexNote,
    PrefetchHooks Function({bool sourceRecordingId})> {
  $$CodexNotesTableTableManager(_$TranscriptDatabase db, $CodexNotesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CodexNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CodexNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CodexNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> sourceRecordingId = const Value.absent(),
            Value<String?> sourceRecordingTitle = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CodexNotesCompanion(
            id: id,
            body: body,
            createdAt: createdAt,
            updatedAt: updatedAt,
            sourceRecordingId: sourceRecordingId,
            sourceRecordingTitle: sourceRecordingTitle,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String body,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<String?> sourceRecordingId = const Value.absent(),
            Value<String?> sourceRecordingTitle = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CodexNotesCompanion.insert(
            id: id,
            body: body,
            createdAt: createdAt,
            updatedAt: updatedAt,
            sourceRecordingId: sourceRecordingId,
            sourceRecordingTitle: sourceRecordingTitle,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$CodexNotesTable, CodexNote>(table),
                    $$CodexNotesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({sourceRecordingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (sourceRecordingId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sourceRecordingId,
                    referencedTable:
                        $$CodexNotesTableReferences._sourceRecordingIdTable(db),
                    referencedColumn: $$CodexNotesTableReferences
                        ._sourceRecordingIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$CodexNotesTableProcessedTableManager = ProcessedTableManager<
    _$TranscriptDatabase,
    $CodexNotesTable,
    CodexNote,
    $$CodexNotesTableFilterComposer,
    $$CodexNotesTableOrderingComposer,
    $$CodexNotesTableAnnotationComposer,
    $$CodexNotesTableCreateCompanionBuilder,
    $$CodexNotesTableUpdateCompanionBuilder,
    (CodexNote, $$CodexNotesTableReferences),
    CodexNote,
    PrefetchHooks Function({bool sourceRecordingId})>;
typedef $$GanttEntriesTableCreateCompanionBuilder = GanttEntriesCompanion
    Function({
  required String id,
  required String recordingId,
  required String title,
  required DateTime startDate,
  required DateTime endDate,
  Value<String?> owner,
  Value<String?> workstream,
  Value<int> percentComplete,
  Value<bool> milestone,
  Value<String?> dependsOnJson,
  Value<String> dateBasis,
  Value<String?> sourceTaskId,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$GanttEntriesTableUpdateCompanionBuilder = GanttEntriesCompanion
    Function({
  Value<String> id,
  Value<String> recordingId,
  Value<String> title,
  Value<DateTime> startDate,
  Value<DateTime> endDate,
  Value<String?> owner,
  Value<String?> workstream,
  Value<int> percentComplete,
  Value<bool> milestone,
  Value<String?> dependsOnJson,
  Value<String> dateBasis,
  Value<String?> sourceTaskId,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$GanttEntriesTableReferences extends BaseReferences<
    _$TranscriptDatabase, $GanttEntriesTable, GanttEntry> {
  $$GanttEntriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RecordingsTable _recordingIdTable(_$TranscriptDatabase db) =>
      db.recordings.createAlias('gantt_entries__recording_id__recordings__id');

  $$RecordingsTableProcessedTableManager get recordingId {
    final $_column = $_itemColumn<String>('recording_id')!;

    final manager = $$RecordingsTableTableManager($_db, $_db.recordings)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recordingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$GanttEntriesTableFilterComposer
    extends Composer<_$TranscriptDatabase, $GanttEntriesTable> {
  $$GanttEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get owner => $composableBuilder(
      column: $table.owner, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workstream => $composableBuilder(
      column: $table.workstream, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get percentComplete => $composableBuilder(
      column: $table.percentComplete,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get milestone => $composableBuilder(
      column: $table.milestone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dependsOnJson => $composableBuilder(
      column: $table.dependsOnJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateBasis => $composableBuilder(
      column: $table.dateBasis, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceTaskId => $composableBuilder(
      column: $table.sourceTaskId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$RecordingsTableFilterComposer get recordingId {
    final $$RecordingsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableFilterComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$GanttEntriesTableOrderingComposer
    extends Composer<_$TranscriptDatabase, $GanttEntriesTable> {
  $$GanttEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
      column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
      column: $table.endDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get owner => $composableBuilder(
      column: $table.owner, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workstream => $composableBuilder(
      column: $table.workstream, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get percentComplete => $composableBuilder(
      column: $table.percentComplete,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get milestone => $composableBuilder(
      column: $table.milestone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dependsOnJson => $composableBuilder(
      column: $table.dependsOnJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateBasis => $composableBuilder(
      column: $table.dateBasis, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceTaskId => $composableBuilder(
      column: $table.sourceTaskId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$RecordingsTableOrderingComposer get recordingId {
    final $$RecordingsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableOrderingComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$GanttEntriesTableAnnotationComposer
    extends Composer<_$TranscriptDatabase, $GanttEntriesTable> {
  $$GanttEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get owner =>
      $composableBuilder(column: $table.owner, builder: (column) => column);

  GeneratedColumn<String> get workstream => $composableBuilder(
      column: $table.workstream, builder: (column) => column);

  GeneratedColumn<int> get percentComplete => $composableBuilder(
      column: $table.percentComplete, builder: (column) => column);

  GeneratedColumn<bool> get milestone =>
      $composableBuilder(column: $table.milestone, builder: (column) => column);

  GeneratedColumn<String> get dependsOnJson => $composableBuilder(
      column: $table.dependsOnJson, builder: (column) => column);

  GeneratedColumn<String> get dateBasis =>
      $composableBuilder(column: $table.dateBasis, builder: (column) => column);

  GeneratedColumn<String> get sourceTaskId => $composableBuilder(
      column: $table.sourceTaskId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$RecordingsTableAnnotationComposer get recordingId {
    final $$RecordingsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableAnnotationComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$GanttEntriesTableTableManager extends RootTableManager<
    _$TranscriptDatabase,
    $GanttEntriesTable,
    GanttEntry,
    $$GanttEntriesTableFilterComposer,
    $$GanttEntriesTableOrderingComposer,
    $$GanttEntriesTableAnnotationComposer,
    $$GanttEntriesTableCreateCompanionBuilder,
    $$GanttEntriesTableUpdateCompanionBuilder,
    (GanttEntry, $$GanttEntriesTableReferences),
    GanttEntry,
    PrefetchHooks Function({bool recordingId})> {
  $$GanttEntriesTableTableManager(
      _$TranscriptDatabase db, $GanttEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GanttEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GanttEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GanttEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> recordingId = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<DateTime> startDate = const Value.absent(),
            Value<DateTime> endDate = const Value.absent(),
            Value<String?> owner = const Value.absent(),
            Value<String?> workstream = const Value.absent(),
            Value<int> percentComplete = const Value.absent(),
            Value<bool> milestone = const Value.absent(),
            Value<String?> dependsOnJson = const Value.absent(),
            Value<String> dateBasis = const Value.absent(),
            Value<String?> sourceTaskId = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              GanttEntriesCompanion(
            id: id,
            recordingId: recordingId,
            title: title,
            startDate: startDate,
            endDate: endDate,
            owner: owner,
            workstream: workstream,
            percentComplete: percentComplete,
            milestone: milestone,
            dependsOnJson: dependsOnJson,
            dateBasis: dateBasis,
            sourceTaskId: sourceTaskId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String recordingId,
            required String title,
            required DateTime startDate,
            required DateTime endDate,
            Value<String?> owner = const Value.absent(),
            Value<String?> workstream = const Value.absent(),
            Value<int> percentComplete = const Value.absent(),
            Value<bool> milestone = const Value.absent(),
            Value<String?> dependsOnJson = const Value.absent(),
            Value<String> dateBasis = const Value.absent(),
            Value<String?> sourceTaskId = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              GanttEntriesCompanion.insert(
            id: id,
            recordingId: recordingId,
            title: title,
            startDate: startDate,
            endDate: endDate,
            owner: owner,
            workstream: workstream,
            percentComplete: percentComplete,
            milestone: milestone,
            dependsOnJson: dependsOnJson,
            dateBasis: dateBasis,
            sourceTaskId: sourceTaskId,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$GanttEntriesTable, GanttEntry>(table),
                    $$GanttEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({recordingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (recordingId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recordingId,
                    referencedTable:
                        $$GanttEntriesTableReferences._recordingIdTable(db),
                    referencedColumn:
                        $$GanttEntriesTableReferences._recordingIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$GanttEntriesTableProcessedTableManager = ProcessedTableManager<
    _$TranscriptDatabase,
    $GanttEntriesTable,
    GanttEntry,
    $$GanttEntriesTableFilterComposer,
    $$GanttEntriesTableOrderingComposer,
    $$GanttEntriesTableAnnotationComposer,
    $$GanttEntriesTableCreateCompanionBuilder,
    $$GanttEntriesTableUpdateCompanionBuilder,
    (GanttEntry, $$GanttEntriesTableReferences),
    GanttEntry,
    PrefetchHooks Function({bool recordingId})>;
typedef $$RecallChunksTableCreateCompanionBuilder = RecallChunksCompanion
    Function({
  required String id,
  required String recordingId,
  required String kind,
  required String body,
  Value<int?> startMs,
  Value<int?> endMs,
  required Uint8List vector,
  required int dimensions,
  required String embeddingModel,
  required DateTime indexedAt,
  Value<int> rowid,
});
typedef $$RecallChunksTableUpdateCompanionBuilder = RecallChunksCompanion
    Function({
  Value<String> id,
  Value<String> recordingId,
  Value<String> kind,
  Value<String> body,
  Value<int?> startMs,
  Value<int?> endMs,
  Value<Uint8List> vector,
  Value<int> dimensions,
  Value<String> embeddingModel,
  Value<DateTime> indexedAt,
  Value<int> rowid,
});

final class $$RecallChunksTableReferences extends BaseReferences<
    _$TranscriptDatabase, $RecallChunksTable, RecallChunkRow> {
  $$RecallChunksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RecordingsTable _recordingIdTable(_$TranscriptDatabase db) =>
      db.recordings.createAlias('recall_chunks__recording_id__recordings__id');

  $$RecordingsTableProcessedTableManager get recordingId {
    final $_column = $_itemColumn<String>('recording_id')!;

    final manager = $$RecordingsTableTableManager($_db, $_db.recordings)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recordingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$RecallChunksTableFilterComposer
    extends Composer<_$TranscriptDatabase, $RecallChunksTable> {
  $$RecallChunksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get startMs => $composableBuilder(
      column: $table.startMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get endMs => $composableBuilder(
      column: $table.endMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<Uint8List> get vector => $composableBuilder(
      column: $table.vector, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get dimensions => $composableBuilder(
      column: $table.dimensions, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get embeddingModel => $composableBuilder(
      column: $table.embeddingModel,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get indexedAt => $composableBuilder(
      column: $table.indexedAt, builder: (column) => ColumnFilters(column));

  $$RecordingsTableFilterComposer get recordingId {
    final $$RecordingsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableFilterComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RecallChunksTableOrderingComposer
    extends Composer<_$TranscriptDatabase, $RecallChunksTable> {
  $$RecallChunksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get startMs => $composableBuilder(
      column: $table.startMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get endMs => $composableBuilder(
      column: $table.endMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<Uint8List> get vector => $composableBuilder(
      column: $table.vector, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get dimensions => $composableBuilder(
      column: $table.dimensions, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get embeddingModel => $composableBuilder(
      column: $table.embeddingModel,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get indexedAt => $composableBuilder(
      column: $table.indexedAt, builder: (column) => ColumnOrderings(column));

  $$RecordingsTableOrderingComposer get recordingId {
    final $$RecordingsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableOrderingComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RecallChunksTableAnnotationComposer
    extends Composer<_$TranscriptDatabase, $RecallChunksTable> {
  $$RecallChunksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<int> get startMs =>
      $composableBuilder(column: $table.startMs, builder: (column) => column);

  GeneratedColumn<int> get endMs =>
      $composableBuilder(column: $table.endMs, builder: (column) => column);

  GeneratedColumn<Uint8List> get vector =>
      $composableBuilder(column: $table.vector, builder: (column) => column);

  GeneratedColumn<int> get dimensions => $composableBuilder(
      column: $table.dimensions, builder: (column) => column);

  GeneratedColumn<String> get embeddingModel => $composableBuilder(
      column: $table.embeddingModel, builder: (column) => column);

  GeneratedColumn<DateTime> get indexedAt =>
      $composableBuilder(column: $table.indexedAt, builder: (column) => column);

  $$RecordingsTableAnnotationComposer get recordingId {
    final $$RecordingsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableAnnotationComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RecallChunksTableTableManager extends RootTableManager<
    _$TranscriptDatabase,
    $RecallChunksTable,
    RecallChunkRow,
    $$RecallChunksTableFilterComposer,
    $$RecallChunksTableOrderingComposer,
    $$RecallChunksTableAnnotationComposer,
    $$RecallChunksTableCreateCompanionBuilder,
    $$RecallChunksTableUpdateCompanionBuilder,
    (RecallChunkRow, $$RecallChunksTableReferences),
    RecallChunkRow,
    PrefetchHooks Function({bool recordingId})> {
  $$RecallChunksTableTableManager(
      _$TranscriptDatabase db, $RecallChunksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecallChunksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecallChunksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecallChunksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> recordingId = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<int?> startMs = const Value.absent(),
            Value<int?> endMs = const Value.absent(),
            Value<Uint8List> vector = const Value.absent(),
            Value<int> dimensions = const Value.absent(),
            Value<String> embeddingModel = const Value.absent(),
            Value<DateTime> indexedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RecallChunksCompanion(
            id: id,
            recordingId: recordingId,
            kind: kind,
            body: body,
            startMs: startMs,
            endMs: endMs,
            vector: vector,
            dimensions: dimensions,
            embeddingModel: embeddingModel,
            indexedAt: indexedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String recordingId,
            required String kind,
            required String body,
            Value<int?> startMs = const Value.absent(),
            Value<int?> endMs = const Value.absent(),
            required Uint8List vector,
            required int dimensions,
            required String embeddingModel,
            required DateTime indexedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              RecallChunksCompanion.insert(
            id: id,
            recordingId: recordingId,
            kind: kind,
            body: body,
            startMs: startMs,
            endMs: endMs,
            vector: vector,
            dimensions: dimensions,
            embeddingModel: embeddingModel,
            indexedAt: indexedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$RecallChunksTable, RecallChunkRow>(table),
                    $$RecallChunksTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({recordingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (recordingId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recordingId,
                    referencedTable:
                        $$RecallChunksTableReferences._recordingIdTable(db),
                    referencedColumn:
                        $$RecallChunksTableReferences._recordingIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$RecallChunksTableProcessedTableManager = ProcessedTableManager<
    _$TranscriptDatabase,
    $RecallChunksTable,
    RecallChunkRow,
    $$RecallChunksTableFilterComposer,
    $$RecallChunksTableOrderingComposer,
    $$RecallChunksTableAnnotationComposer,
    $$RecallChunksTableCreateCompanionBuilder,
    $$RecallChunksTableUpdateCompanionBuilder,
    (RecallChunkRow, $$RecallChunksTableReferences),
    RecallChunkRow,
    PrefetchHooks Function({bool recordingId})>;
typedef $$TagsTableCreateCompanionBuilder = TagsCompanion Function({
  required String id,
  required String name,
  required String normalized,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$TagsTableUpdateCompanionBuilder = TagsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> normalized,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$TagsTableReferences
    extends BaseReferences<_$TranscriptDatabase, $TagsTable, TagRow> {
  $$TagsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RecordingTagsTable, List<RecordingTagRow>>
      _recordingTagsRefsTable(_$TranscriptDatabase db) =>
          MultiTypedResultKey.fromTable(db.recordingTags,
              aliasName: 'tags__id__recording_tags__tag_id');

  $$RecordingTagsTableProcessedTableManager get recordingTagsRefs {
    final manager = $$RecordingTagsTableTableManager($_db, $_db.recordingTags)
        .filter((f) => f.tagId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_recordingTagsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$TagsTableFilterComposer
    extends Composer<_$TranscriptDatabase, $TagsTable> {
  $$TagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get normalized => $composableBuilder(
      column: $table.normalized, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> recordingTagsRefs(
      Expression<bool> Function($$RecordingTagsTableFilterComposer f) f) {
    final $$RecordingTagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.recordingTags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingTagsTableFilterComposer(
              $db: $db,
              $table: $db.recordingTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$TagsTableOrderingComposer
    extends Composer<_$TranscriptDatabase, $TagsTable> {
  $$TagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get normalized => $composableBuilder(
      column: $table.normalized, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$TagsTableAnnotationComposer
    extends Composer<_$TranscriptDatabase, $TagsTable> {
  $$TagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get normalized => $composableBuilder(
      column: $table.normalized, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> recordingTagsRefs<T extends Object>(
      Expression<T> Function($$RecordingTagsTableAnnotationComposer a) f) {
    final $$RecordingTagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.recordingTags,
        getReferencedColumn: (t) => t.tagId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingTagsTableAnnotationComposer(
              $db: $db,
              $table: $db.recordingTags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$TagsTableTableManager extends RootTableManager<
    _$TranscriptDatabase,
    $TagsTable,
    TagRow,
    $$TagsTableFilterComposer,
    $$TagsTableOrderingComposer,
    $$TagsTableAnnotationComposer,
    $$TagsTableCreateCompanionBuilder,
    $$TagsTableUpdateCompanionBuilder,
    (TagRow, $$TagsTableReferences),
    TagRow,
    PrefetchHooks Function({bool recordingTagsRefs})> {
  $$TagsTableTableManager(_$TranscriptDatabase db, $TagsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> normalized = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TagsCompanion(
            id: id,
            name: name,
            normalized: normalized,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String normalized,
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              TagsCompanion.insert(
            id: id,
            name: name,
            normalized: normalized,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$TagsTable, TagRow>(table),
                    $$TagsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({recordingTagsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (recordingTagsRefs) db.recordingTags
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (recordingTagsRefs)
                    await $_getPrefetchedData<TagRow, $TagsTable,
                            RecordingTagRow>(
                        currentTable: table,
                        referencedTable:
                            $$TagsTableReferences._recordingTagsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$TagsTableReferences(db, table, p0)
                                .recordingTagsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.tagId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$TagsTableProcessedTableManager = ProcessedTableManager<
    _$TranscriptDatabase,
    $TagsTable,
    TagRow,
    $$TagsTableFilterComposer,
    $$TagsTableOrderingComposer,
    $$TagsTableAnnotationComposer,
    $$TagsTableCreateCompanionBuilder,
    $$TagsTableUpdateCompanionBuilder,
    (TagRow, $$TagsTableReferences),
    TagRow,
    PrefetchHooks Function({bool recordingTagsRefs})>;
typedef $$RecordingTagsTableCreateCompanionBuilder = RecordingTagsCompanion
    Function({
  required String recordingId,
  required String tagId,
  Value<int> rowid,
});
typedef $$RecordingTagsTableUpdateCompanionBuilder = RecordingTagsCompanion
    Function({
  Value<String> recordingId,
  Value<String> tagId,
  Value<int> rowid,
});

final class $$RecordingTagsTableReferences extends BaseReferences<
    _$TranscriptDatabase, $RecordingTagsTable, RecordingTagRow> {
  $$RecordingTagsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $RecordingsTable _recordingIdTable(_$TranscriptDatabase db) =>
      db.recordings.createAlias('recording_tags__recording_id__recordings__id');

  $$RecordingsTableProcessedTableManager get recordingId {
    final $_column = $_itemColumn<String>('recording_id')!;

    final manager = $$RecordingsTableTableManager($_db, $_db.recordings)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recordingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $TagsTable _tagIdTable(_$TranscriptDatabase db) =>
      db.tags.createAlias('recording_tags__tag_id__tags__id');

  $$TagsTableProcessedTableManager get tagId {
    final $_column = $_itemColumn<String>('tag_id')!;

    final manager = $$TagsTableTableManager($_db, $_db.tags)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tagIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$RecordingTagsTableFilterComposer
    extends Composer<_$TranscriptDatabase, $RecordingTagsTable> {
  $$RecordingTagsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$RecordingsTableFilterComposer get recordingId {
    final $$RecordingsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableFilterComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$TagsTableFilterComposer get tagId {
    final $$TagsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableFilterComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RecordingTagsTableOrderingComposer
    extends Composer<_$TranscriptDatabase, $RecordingTagsTable> {
  $$RecordingTagsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$RecordingsTableOrderingComposer get recordingId {
    final $$RecordingsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableOrderingComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$TagsTableOrderingComposer get tagId {
    final $$TagsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableOrderingComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RecordingTagsTableAnnotationComposer
    extends Composer<_$TranscriptDatabase, $RecordingTagsTable> {
  $$RecordingTagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$RecordingsTableAnnotationComposer get recordingId {
    final $$RecordingsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableAnnotationComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$TagsTableAnnotationComposer get tagId {
    final $$TagsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tagId,
        referencedTable: $db.tags,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TagsTableAnnotationComposer(
              $db: $db,
              $table: $db.tags,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$RecordingTagsTableTableManager extends RootTableManager<
    _$TranscriptDatabase,
    $RecordingTagsTable,
    RecordingTagRow,
    $$RecordingTagsTableFilterComposer,
    $$RecordingTagsTableOrderingComposer,
    $$RecordingTagsTableAnnotationComposer,
    $$RecordingTagsTableCreateCompanionBuilder,
    $$RecordingTagsTableUpdateCompanionBuilder,
    (RecordingTagRow, $$RecordingTagsTableReferences),
    RecordingTagRow,
    PrefetchHooks Function({bool recordingId, bool tagId})> {
  $$RecordingTagsTableTableManager(
      _$TranscriptDatabase db, $RecordingTagsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecordingTagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecordingTagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecordingTagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> recordingId = const Value.absent(),
            Value<String> tagId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              RecordingTagsCompanion(
            recordingId: recordingId,
            tagId: tagId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String recordingId,
            required String tagId,
            Value<int> rowid = const Value.absent(),
          }) =>
              RecordingTagsCompanion.insert(
            recordingId: recordingId,
            tagId: tagId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$RecordingTagsTable, RecordingTagRow>(table),
                    $$RecordingTagsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({recordingId = false, tagId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (recordingId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recordingId,
                    referencedTable:
                        $$RecordingTagsTableReferences._recordingIdTable(db),
                    referencedColumn:
                        $$RecordingTagsTableReferences._recordingIdTable(db).id,
                  ) as T;
                }
                if (tagId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.tagId,
                    referencedTable:
                        $$RecordingTagsTableReferences._tagIdTable(db),
                    referencedColumn:
                        $$RecordingTagsTableReferences._tagIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$RecordingTagsTableProcessedTableManager = ProcessedTableManager<
    _$TranscriptDatabase,
    $RecordingTagsTable,
    RecordingTagRow,
    $$RecordingTagsTableFilterComposer,
    $$RecordingTagsTableOrderingComposer,
    $$RecordingTagsTableAnnotationComposer,
    $$RecordingTagsTableCreateCompanionBuilder,
    $$RecordingTagsTableUpdateCompanionBuilder,
    (RecordingTagRow, $$RecordingTagsTableReferences),
    RecordingTagRow,
    PrefetchHooks Function({bool recordingId, bool tagId})>;
typedef $$StudyProgressEntriesTableCreateCompanionBuilder
    = StudyProgressEntriesCompanion Function({
  required String recordingId,
  required String itemKey,
  Value<int> box,
  Value<int> reviews,
  Value<int> lapses,
  Value<DateTime?> lastReviewedAt,
  Value<DateTime?> dueAt,
  Value<int> rowid,
});
typedef $$StudyProgressEntriesTableUpdateCompanionBuilder
    = StudyProgressEntriesCompanion Function({
  Value<String> recordingId,
  Value<String> itemKey,
  Value<int> box,
  Value<int> reviews,
  Value<int> lapses,
  Value<DateTime?> lastReviewedAt,
  Value<DateTime?> dueAt,
  Value<int> rowid,
});

final class $$StudyProgressEntriesTableReferences extends BaseReferences<
    _$TranscriptDatabase, $StudyProgressEntriesTable, StudyProgressRow> {
  $$StudyProgressEntriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $RecordingsTable _recordingIdTable(_$TranscriptDatabase db) =>
      db.recordings
          .createAlias('study_progress_entries__recording_id__recordings__id');

  $$RecordingsTableProcessedTableManager get recordingId {
    final $_column = $_itemColumn<String>('recording_id')!;

    final manager = $$RecordingsTableTableManager($_db, $_db.recordings)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recordingIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$StudyProgressEntriesTableFilterComposer
    extends Composer<_$TranscriptDatabase, $StudyProgressEntriesTable> {
  $$StudyProgressEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get itemKey => $composableBuilder(
      column: $table.itemKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get box => $composableBuilder(
      column: $table.box, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reviews => $composableBuilder(
      column: $table.reviews, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lapses => $composableBuilder(
      column: $table.lapses, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastReviewedAt => $composableBuilder(
      column: $table.lastReviewedAt,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
      column: $table.dueAt, builder: (column) => ColumnFilters(column));

  $$RecordingsTableFilterComposer get recordingId {
    final $$RecordingsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableFilterComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$StudyProgressEntriesTableOrderingComposer
    extends Composer<_$TranscriptDatabase, $StudyProgressEntriesTable> {
  $$StudyProgressEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get itemKey => $composableBuilder(
      column: $table.itemKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get box => $composableBuilder(
      column: $table.box, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reviews => $composableBuilder(
      column: $table.reviews, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lapses => $composableBuilder(
      column: $table.lapses, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastReviewedAt => $composableBuilder(
      column: $table.lastReviewedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
      column: $table.dueAt, builder: (column) => ColumnOrderings(column));

  $$RecordingsTableOrderingComposer get recordingId {
    final $$RecordingsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableOrderingComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$StudyProgressEntriesTableAnnotationComposer
    extends Composer<_$TranscriptDatabase, $StudyProgressEntriesTable> {
  $$StudyProgressEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get itemKey =>
      $composableBuilder(column: $table.itemKey, builder: (column) => column);

  GeneratedColumn<int> get box =>
      $composableBuilder(column: $table.box, builder: (column) => column);

  GeneratedColumn<int> get reviews =>
      $composableBuilder(column: $table.reviews, builder: (column) => column);

  GeneratedColumn<int> get lapses =>
      $composableBuilder(column: $table.lapses, builder: (column) => column);

  GeneratedColumn<DateTime> get lastReviewedAt => $composableBuilder(
      column: $table.lastReviewedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  $$RecordingsTableAnnotationComposer get recordingId {
    final $$RecordingsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recordingId,
        referencedTable: $db.recordings,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$RecordingsTableAnnotationComposer(
              $db: $db,
              $table: $db.recordings,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$StudyProgressEntriesTableTableManager extends RootTableManager<
    _$TranscriptDatabase,
    $StudyProgressEntriesTable,
    StudyProgressRow,
    $$StudyProgressEntriesTableFilterComposer,
    $$StudyProgressEntriesTableOrderingComposer,
    $$StudyProgressEntriesTableAnnotationComposer,
    $$StudyProgressEntriesTableCreateCompanionBuilder,
    $$StudyProgressEntriesTableUpdateCompanionBuilder,
    (StudyProgressRow, $$StudyProgressEntriesTableReferences),
    StudyProgressRow,
    PrefetchHooks Function({bool recordingId})> {
  $$StudyProgressEntriesTableTableManager(
      _$TranscriptDatabase db, $StudyProgressEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudyProgressEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudyProgressEntriesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudyProgressEntriesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> recordingId = const Value.absent(),
            Value<String> itemKey = const Value.absent(),
            Value<int> box = const Value.absent(),
            Value<int> reviews = const Value.absent(),
            Value<int> lapses = const Value.absent(),
            Value<DateTime?> lastReviewedAt = const Value.absent(),
            Value<DateTime?> dueAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StudyProgressEntriesCompanion(
            recordingId: recordingId,
            itemKey: itemKey,
            box: box,
            reviews: reviews,
            lapses: lapses,
            lastReviewedAt: lastReviewedAt,
            dueAt: dueAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String recordingId,
            required String itemKey,
            Value<int> box = const Value.absent(),
            Value<int> reviews = const Value.absent(),
            Value<int> lapses = const Value.absent(),
            Value<DateTime?> lastReviewedAt = const Value.absent(),
            Value<DateTime?> dueAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StudyProgressEntriesCompanion.insert(
            recordingId: recordingId,
            itemKey: itemKey,
            box: box,
            reviews: reviews,
            lapses: lapses,
            lastReviewedAt: lastReviewedAt,
            dueAt: dueAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable<$StudyProgressEntriesTable, StudyProgressRow>(
                        table),
                    $$StudyProgressEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({recordingId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (recordingId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recordingId,
                    referencedTable: $$StudyProgressEntriesTableReferences
                        ._recordingIdTable(db),
                    referencedColumn: $$StudyProgressEntriesTableReferences
                        ._recordingIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$StudyProgressEntriesTableProcessedTableManager
    = ProcessedTableManager<
        _$TranscriptDatabase,
        $StudyProgressEntriesTable,
        StudyProgressRow,
        $$StudyProgressEntriesTableFilterComposer,
        $$StudyProgressEntriesTableOrderingComposer,
        $$StudyProgressEntriesTableAnnotationComposer,
        $$StudyProgressEntriesTableCreateCompanionBuilder,
        $$StudyProgressEntriesTableUpdateCompanionBuilder,
        (StudyProgressRow, $$StudyProgressEntriesTableReferences),
        StudyProgressRow,
        PrefetchHooks Function({bool recordingId})>;

class $TranscriptDatabaseManager {
  final _$TranscriptDatabase _db;
  $TranscriptDatabaseManager(this._db);
  $$RecordingsTableTableManager get recordings =>
      $$RecordingsTableTableManager(_db, _db.recordings);
  $$ChunksTableTableManager get chunks =>
      $$ChunksTableTableManager(_db, _db.chunks);
  $$NoteTemplatesTableTableManager get noteTemplates =>
      $$NoteTemplatesTableTableManager(_db, _db.noteTemplates);
  $$ActionRemindersTableTableManager get actionReminders =>
      $$ActionRemindersTableTableManager(_db, _db.actionReminders);
  $$PrivacyAuditsTableTableManager get privacyAudits =>
      $$PrivacyAuditsTableTableManager(_db, _db.privacyAudits);
  $$CodexNotesTableTableManager get codexNotes =>
      $$CodexNotesTableTableManager(_db, _db.codexNotes);
  $$GanttEntriesTableTableManager get ganttEntries =>
      $$GanttEntriesTableTableManager(_db, _db.ganttEntries);
  $$RecallChunksTableTableManager get recallChunks =>
      $$RecallChunksTableTableManager(_db, _db.recallChunks);
  $$TagsTableTableManager get tags => $$TagsTableTableManager(_db, _db.tags);
  $$RecordingTagsTableTableManager get recordingTags =>
      $$RecordingTagsTableTableManager(_db, _db.recordingTags);
  $$StudyProgressEntriesTableTableManager get studyProgressEntries =>
      $$StudyProgressEntriesTableTableManager(_db, _db.studyProgressEntries);
}
