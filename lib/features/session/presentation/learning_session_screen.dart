import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/content/glossary.dart';
import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tts/read_aloud.dart';
import '../../../core/tts/speech_service.dart';
import '../../assessment/data/assessment_repository.dart';
import '../../dimensional_analysis/domain/da_engine.dart';
import '../../dimensional_analysis/presentation/da_builder_view.dart';
import '../../dynamic_balancer/domain/balance_engine.dart';
import '../../dynamic_balancer/presentation/balancer_view.dart';
import '../../numeric_response/domain/numeric_engine.dart';
import '../../numeric_response/presentation/numeric_response_view.dart';
import '../../formula_rebuilder/domain/formula_engine.dart';
import '../../formula_rebuilder/presentation/formula_rebuilder_view.dart';
import '../../fraction_model/domain/fraction_model_state.dart';
import '../../fraction_model/presentation/fraction_model_view.dart';
import '../../feedback/data/feedback_repository.dart';
import '../../feedback/presentation/feedback_bar.dart';
import '../../lesson/data/lesson_repository.dart';
import '../../lesson/presentation/concept_lesson_screen.dart';
import '../../profiles/data/profile_repository.dart';
import '../../step_solver/domain/step_solver_engine.dart';
import '../../step_solver/presentation/step_solver_view.dart';
import '../../tutor/presentation/tutor_panel.dart';
import '../app_session.dart';
import '../data/learning_repository.dart';
import '../domain/learning_item.dart';
import '../domain/screen_time.dart';
import '../domain/session_plan.dart';

/// Séance d'apprentissage : joue une file d'items, journalise chaque
/// tentative, sauvegarde l'état après chaque action validée (reprise
/// instantanée) et applique la limite quotidienne de temps d'écran.
class LearningSessionScreen extends ConsumerStatefulWidget {
  const LearningSessionScreen({
    super.key,
    required this.profileId,
    required this.plan,
    this.resume,
    this.tutorProfileId,
  });

  /// Profil qui manipule (en Mode Tuteur : l'enfant guidé).
  final String profileId;
  final SessionPlan plan;

  /// Mode Tuteur : profil du tuteur qui guide (null = séance ordinaire).
  /// Les tentatives sont écrites sur [profileId] avec
  /// `is_tutored_session = true` et comptent dans sa limite quotidienne ;
  /// aucun instantané de reprise n'est écrit.
  final String? tutorProfileId;

  /// Instantané à restaurer (reprise après fermeture de l'application).
  final SessionSnapshot? resume;

  @override
  ConsumerState<LearningSessionScreen> createState() =>
      _LearningSessionScreenState();
}

class _LearningSessionScreenState extends ConsumerState<LearningSessionScreen> {
  late SessionPlan _plan = widget.plan;
  LearningItem? _item;
  List<GlossaryTermRow> _glossary = const [];
  Object? _loadError;
  Map<String, Object?>? _initialTemplateState;
  int _stepIndex = 0;
  ItemOutcome _outcome = ItemOutcome();
  bool _itemDone = false;
  bool _sessionDone = false;
  bool _timeUp = false;
  bool _warmUpExpired = false;

  /// Temps de l'item déjà écoulé avant cette ouverture (reprise).
  int _itemElapsedBaseMs = 0;
  final _itemClock = Stopwatch();
  final _sinceLastAttempt = Stopwatch();
  Map<String, Object?>? _lastTemplateState;

  Timer? _warmUpTimer;
  Timer? _limitTimer;
  Timer? _ticker;
  Future<void> _writes = Future.value();

  LearningRepository get _repo => ref.read(learningRepositoryProvider);

  /// Profil chargé une fois au démarrage (rôle, limite, séparateur).
  LearnerProfileRow? _profile;

  /// Lecture vocale (null = `tts_enabled` désactivé pour ce profil).
  ReadAloudController? _readAloud;

  /// Dernière erreur type détectée sur l'item (panneau tuteur).
  String? _lastMisconceptionId;

  bool get _tutored => widget.tutorProfileId != null;

  /// Concepts dont la micro-leçon est affichable (T5.3).
  Set<String> _lessonConcepts = const {};

  /// Concepts dont la leçon s'est déjà ouverte seule pendant cette séance.
  final _lessonAutoOpened = <String>{};

  /// Positionnement : échecs consécutifs (arrêt adaptatif).
  int _placementFailures = 0;

  /// Item de test (pas d'indice) : on peut passer à la suite après une
  /// erreur, l'item compte alors comme échoué.
  bool get _canSkip =>
      _item != null &&
      _item!.purpose.isAssessment &&
      !_itemDone &&
      !_warmUpExpired &&
      _outcome.errors > 0;

  /// Profils Éveil : aucune donnée enregistrée.
  bool get _recordsData => _profile?.role != LearnerRole.early;

  int get _itemElapsedMs => _itemElapsedBaseMs + _itemClock.elapsedMilliseconds;

  @override
  void initState() {
    super.initState();
    final resume = widget.resume;
    if (resume != null) {
      _plan = resume.plan;
      _initialTemplateState = resume.templateState;
      _stepIndex = resume.stepIndex;
      _itemElapsedBaseMs = resume.itemElapsedMs;
    }
    unawaited(_start());
  }

  Future<void> _start() async {
    final profile =
        await ref.read(profileRepositoryProvider).findById(widget.profileId);
    if (!mounted) return;
    setState(() {
      _profile = profile;
      if (profile != null && profile.ttsEnabled) {
        _readAloud = ReadAloudController(
          service: ref.read(speechServiceProvider),
          locale: effectiveLocale(profile.learningLocale),
        );
      }
    });
    final lessons =
        await ref.read(lessonRepositoryProvider).conceptsWithLesson();
    if (!mounted) return;
    _lessonConcepts = lessons;
    await _startScreenTimeGuard();
    if (!mounted || _timeUp) return;
    await _loadCurrentItem();
  }

  @override
  void dispose() {
    _warmUpTimer?.cancel();
    _limitTimer?.cancel();
    _ticker?.cancel();
    unawaited(_readAloud?.stop());
    super.dispose();
  }

  void _enqueue(Future<void> Function() write) {
    _writes = _writes.then((_) => write()).catchError((Object e) {
      debugPrint('OmniLearn : écriture de séance échouée : $e');
    });
  }

  Future<void> _startScreenTimeGuard() async {
    final profile = _profile;
    if (profile == null) return;
    final used = _recordsData
        ? await _repo.screenTimeToday(widget.profileId)
        : Duration.zero;
    final remaining = ScreenTimeBudget(
      limit: Duration(minutes: profile.dailyLimitMinutes),
      used: used,
    ).remaining;
    if (!mounted) return;
    if (remaining <= Duration.zero) {
      _onTimeUp();
    } else {
      _limitTimer = Timer(remaining, _onTimeUp);
    }
  }

  void _onTimeUp() {
    if (!mounted || _sessionDone || _timeUp) return;
    _warmUpTimer?.cancel();
    _ticker?.cancel();
    _itemClock.stop();
    _saveSnapshot();
    setState(() => _timeUp = true);
  }

  Future<void> _loadCurrentItem() async {
    LearningItem? item;
    Object? error;
    var glossary = const <GlossaryTermRow>[];
    try {
      item = await _repo.loadItem(_plan.currentItemId);
      if (item == null) {
        error = StateError('Item introuvable');
      } else {
        glossary = await _repo.glossaryTerms(item.glossaryIds);
      }
    } on FormatException catch (e) {
      error = e;
    }
    if (!mounted) return;
    setState(() {
      _item = item;
      _glossary = glossary;
      _loadError = error;
      _itemDone = item != null && _isDoneState(item, _initialTemplateState);
    });
    if (item == null) return;
    if (await _shouldAutoOpenLesson(item)) {
      // Nouveau concept : la leçon s'ouvre avant la première pratique
      // (après le pré-test), le chronomètre de l'item n'a pas démarré.
      _lessonAutoOpened.add(item.conceptId);
      await _openLesson(item, LessonExit.practice);
      if (!mounted || _timeUp) return;
    }
    _itemClock
      ..reset()
      ..start();
    _sinceLastAttempt
      ..reset()
      ..start();
    if (_plan.mode == SessionMode.warmUp && !_itemDone) _startWarmUpTimer();
    final reader = _readAloud;
    if (reader != null && !_itemDone) {
      // Consigne lue automatiquement à l'ouverture de l'item.
      unawaited(reader.read(item.promptFor(reader.locale)));
    }
    if (_initialTemplateState == null) _saveSnapshot();
  }

  // --- Micro-leçon (T5.3) ---------------------------------------------------

  /// Pratique d'un concept, hors tests et révisions chronométrées.
  bool _lessonAllowedFor(LearningItem item) =>
      _plan.mode == SessionMode.practice &&
      item.purpose == ItemPurpose.practice &&
      _lessonConcepts.contains(item.conceptId);

  bool get _canReviewLesson {
    final item = _item;
    return item != null &&
        !_timeUp &&
        !_sessionDone &&
        _loadError == null &&
        _lessonAllowedFor(item);
  }

  Future<bool> _shouldAutoOpenLesson(LearningItem item) async {
    if (!_recordsData ||
        _itemDone ||
        _initialTemplateState != null ||
        _lessonAutoOpened.contains(item.conceptId) ||
        !_lessonAllowedFor(item)) {
      return false;
    }
    final open = await ref
        .read(lessonRepositoryProvider)
        .shouldAutoOpen(widget.profileId, item.conceptId);
    return open && mounted;
  }

  /// Ouvre la leçon par-dessus la séance : le gabarit garde son état et le
  /// chronomètre de l'item est suspendu pendant la lecture (la durée de la
  /// prochaine tentative ne compte pas le temps passé dans la leçon).
  Future<void> _openLesson(LearningItem item, LessonExit exit) async {
    final itemRunning = _itemClock.isRunning;
    final attemptRunning = _sinceLastAttempt.isRunning;
    _itemClock.stop();
    _sinceLastAttempt.stop();
    unawaited(_readAloud?.stop());
    await Navigator.of(context).push(
      MaterialPageRoute<bool>(
        builder: (_) => ConceptLessonScreen(
          profileId: widget.profileId,
          conceptId: item.conceptId,
          exit: exit,
        ),
      ),
    );
    if (!mounted) return;
    if (itemRunning && !_itemDone && !_timeUp) _itemClock.start();
    if (attemptRunning && !_timeUp) _sinceLastAttempt.start();
  }

  static bool _isDoneState(LearningItem item, Map<String, Object?>? state) {
    if (state == null) return false;
    try {
      return switch (item.task) {
        StepSolverItemTask() => StepSolverState.fromJson(state).isDone,
        DimensionalAnalysisItemTask() => DaState.fromJson(state).isDone,
        FractionModelItemTask() => state['done'] == true,
        FormulaItemTask() => FormulaState.fromJson(state).done,
        BalanceItemTask(:final task) => BalanceState.fromJson(task, state).done,
        NumericItemTask() => NumericState.fromJson(state).done,
      };
    } on Object {
      return false;
    }
  }

  void _startWarmUpTimer() {
    final left = SessionPlan.warmUpItemDuration -
        Duration(milliseconds: _itemElapsedBaseMs);
    if (left <= Duration.zero) {
      _onWarmUpTimeout();
      return;
    }
    _warmUpTimer = Timer(left, _onWarmUpTimeout);
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  void _onWarmUpTimeout() {
    if (!mounted || _itemDone || _timeUp) return;
    _ticker?.cancel();
    _outcome.timedOut = true;
    _finishItem();
    setState(() => _warmUpExpired = true);
  }

  // --- Callbacks des gabarits ----------------------------------------------

  void _onAttempt({
    required String stepId,
    required Map<String, Object?> submitted,
    required bool isCorrect,
    String? misconceptionId,
    int hintLevel = 0,
    bool completesItem = false,
  }) {
    final item = _item;
    if (item == null || _timeUp || _warmUpExpired) return;
    final duration = _sinceLastAttempt.elapsedMilliseconds;
    _sinceLastAttempt
      ..reset()
      ..start();
    _outcome.record(
      isCorrect: isCorrect,
      misconceptionId: misconceptionId,
      hintLevel: hintLevel,
    );
    if (_tutored && misconceptionId != null) {
      setState(() => _lastMisconceptionId = misconceptionId);
    }
    if (_recordsData) {
      _enqueue(
        () => _repo.recordAttempt(
          profileId: widget.profileId,
          itemId: item.itemId,
          stepId: stepId,
          submitted: submitted,
          isCorrect: isCorrect,
          misconceptionId: misconceptionId,
          durationMs: duration,
          isTutoredSession: _tutored,
        ),
      );
    }
    if (!isCorrect && item.purpose.isAssessment && !completesItem) {
      // Affiche « Passer » dès la première erreur d'un test.
      setState(() {});
    }
    if (completesItem) {
      _outcome.completed = true;
      _finishItem();
      setState(() => _itemDone = true);
    }
  }

  void _finishItem() {
    _warmUpTimer?.cancel();
    _ticker?.cancel();
    _itemClock.stop();
    final item = _item;
    if (item == null || !_recordsData) return;
    final outcome = _outcome;
    final perfect = outcome.completed &&
        !outcome.timedOut &&
        outcome.errors == 0 &&
        outcome.maxHintLevel == 0;
    if (item.purpose == ItemPurpose.placement) {
      _placementFailures = perfect ? 0 : _placementFailures + 1;
    }
    if (_tutored && item.purpose.isAssessment) return;
    if (item.purpose.updatesMemory) {
      _enqueue(
        () => _repo
            .applyOutcome(
              profileId: widget.profileId,
              conceptId: item.conceptId,
              outcome: outcome,
            )
            .then((_) {}),
      );
    } else if (item.purpose == ItemPurpose.placement && perfect) {
      _enqueue(
        () => _repo.applyPlacementSuccess(
          profileId: widget.profileId,
          conceptId: item.conceptId,
        ),
      );
    }
  }

  void _skip() {
    _finishItem();
    _next();
  }

  void _onStateChanged(Map<String, Object?> state, int stepIndex) {
    _lastTemplateState = state;
    if (_tutored && stepIndex != _stepIndex) {
      setState(() => _stepIndex = stepIndex);
    } else {
      _stepIndex = stepIndex;
    }
    _saveSnapshot();
  }

  void _saveSnapshot() {
    if (!_recordsData || _tutored || _item == null) return;
    final snapshot = SessionSnapshot(
      profileId: widget.profileId,
      plan: _plan,
      stepIndex: _stepIndex,
      templateState: _lastTemplateState ?? _initialTemplateState,
      itemElapsedMs: _itemElapsedMs,
    );
    _enqueue(() => _repo.saveSnapshot(snapshot));
  }

  void _next() {
    final placementOver = _plan.mode == SessionMode.placement &&
        _placementFailures >= AssessmentRepository.placementStopAfterFailures;
    if (_plan.isLast || placementOver) {
      if (_recordsData && !_tutored) {
        _enqueue(() => _repo.clearSnapshot(widget.profileId));
      }
      setState(() => _sessionDone = true);
      return;
    }
    setState(() {
      _plan = _plan.advanced();
      _item = null;
      _initialTemplateState = null;
      _lastTemplateState = null;
      _stepIndex = 0;
      _outcome = ItemOutcome();
      _lastMisconceptionId = null;
      _itemDone = false;
      _warmUpExpired = false;
      _itemElapsedBaseMs = 0;
    });
    unawaited(_loadCurrentItem());
  }

  // --- Rendu ---------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final uiLocale = ref.watch(appLocaleProvider);
    final profile = _profile;
    // Contenu dans la langue de l'enfant, même guidé par un tuteur.
    final locale =
        profile == null ? uiLocale : effectiveLocale(profile.learningLocale);
    final separator =
        profile?.decimalSeparator ?? locale.defaultDecimalSeparator;

    final Widget body;
    if (_timeUp) {
      body = _Message(
        key: const Key('session_time_up'),
        icon: Icons.bedtime_outlined,
        text: l10n.sessionTimeUp,
        action: l10n.sessionBackHome,
        onAction: () => Navigator.of(context).maybePop(),
      );
    } else if (_sessionDone) {
      body = _Message(
        key: const Key('session_done'),
        icon: Icons.emoji_events_outlined,
        text: l10n.sessionDone,
        action: l10n.sessionBackHome,
        onAction: () => Navigator.of(context).maybePop(),
      );
    } else if (_loadError != null) {
      body = _Message(
        key: const Key('session_error'),
        icon: Icons.error_outline,
        text: l10n.sessionLoadError,
        action: _plan.isLast ? l10n.sessionBackHome : l10n.sessionNext,
        onAction: _plan.isLast ? () => Navigator.of(context).maybePop() : _next,
      );
    } else if (_item == null) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      body = _itemBody(context, _item!, locale, uiLocale, separator);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          switch (_plan.mode) {
            SessionMode.warmUp =>
              l10n.sessionWarmUpTitle(_plan.position, _plan.length),
            SessionMode.practice =>
              l10n.sessionPracticeTitle(_plan.position, _plan.length),
            SessionMode.placement =>
              l10n.sessionPlacementTitle(_plan.position, _plan.length),
          },
          key: const Key('session_title'),
        ),
        actions: [
          if (_canReviewLesson)
            IconButton(
              key: const Key('session_review_lesson'),
              tooltip: l10n.lessonReview,
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              icon: const Icon(Icons.menu_book_outlined),
              onPressed: () => _openLesson(_item!, LessonExit.backToExercise),
            ),
        ],
      ),
      body: SafeArea(
        child: _readAloud == null
            ? body
            : ReadAloud(controller: _readAloud!, child: body),
      ),
    );
  }

  Widget _itemBody(
    BuildContext context,
    LearningItem item,
    AppLocale locale,
    AppLocale uiLocale,
    DecimalSeparator separator,
  ) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final key = ValueKey('${_plan.index}:${item.itemId}');
    final initial = _initialTemplateState;

    final Widget rawTemplate = switch (item.task) {
      FractionModelItemTask(:final task) => FractionModelView(
          key: key,
          task: task,
          initialState: initial == null
              ? null
              : _tryParse(() => FractionModelState.fromJson(initial)),
          onStateChanged: (s) => _onStateChanged(s.toJson(), 0),
          onSubmitted: (r) {
            _onAttempt(
              stepId: 'model',
              submitted: {
                'fraction': r.submitted.toString(),
              },
              isCorrect: r.isCorrect,
              misconceptionId: r.misconceptionId,
              completesItem: r.isCorrect,
            );
            if (r.isCorrect) {
              _onStateChanged({..._lastTemplateState ?? {}, 'done': true}, 0);
            }
          },
        ),
      StepSolverItemTask(:final task) => StepSolverView(
          key: key,
          task: task,
          separator: separator,
          initialState: initial == null
              ? null
              : _tryParse(() => StepSolverState.fromJson(initial)),
          onStateChanged: (s) => _onStateChanged(s.toJson(), s.stepIndex),
          allowHints: !item.purpose.isAssessment,
          onAttempt: (a) => _onAttempt(
            stepId: a.stepId,
            submitted: a.submitted,
            isCorrect: a.isCorrect,
            misconceptionId: a.misconceptionId,
            hintLevel: a.hintLevel,
            completesItem: a.feedback == StepFeedback.solved,
          ),
        ),
      FormulaItemTask(:final task) => FormulaRebuilderView(
          key: key,
          task: task,
          initialState: initial == null
              ? null
              : _tryParse(() => FormulaState.fromJson(initial)),
          onStateChanged: (s) => _onStateChanged(s.toJson(), 0),
          allowHints: !item.purpose.isAssessment,
          onAttempt: (a) => _onAttempt(
            stepId: FormulaAttempt.stepId,
            submitted: a.submitted,
            isCorrect: a.isCorrect,
            misconceptionId: a.misconceptionId,
            hintLevel: a.hintLevel,
            completesItem: a.isCorrect,
          ),
        ),
      BalanceItemTask(:final task) => BalancerView(
          key: key,
          task: task,
          initialState: initial == null
              ? null
              : _tryParse(() => BalanceState.fromJson(task, initial)),
          onStateChanged: (s) => _onStateChanged(s.toJson(), 0),
          allowHints: !item.purpose.isAssessment,
          onAttempt: (a) => _onAttempt(
            stepId: BalanceAttempt.stepId,
            submitted: a.submitted,
            isCorrect: a.isCorrect,
            misconceptionId: a.misconceptionId,
            hintLevel: a.hintLevel,
            completesItem: a.isCorrect,
          ),
        ),
      NumericItemTask(:final task) => NumericResponseView(
          key: key,
          task: task,
          separator: separator,
          initialState: initial == null
              ? null
              : _tryParse(() => NumericState.fromJson(initial)),
          onStateChanged: (s) => _onStateChanged(s.toJson(), s.partIndex),
          allowHints: !item.purpose.isAssessment,
          choices: item.purpose == ItemPurpose.mockTest || task.forceChoices,
          onAttempt: (a) => _onAttempt(
            stepId: a.stepId,
            submitted: a.submitted,
            isCorrect: a.isCorrect,
            misconceptionId: a.misconceptionId,
            hintLevel: a.hintLevel,
            completesItem: a.completesItem,
          ),
        ),
      DimensionalAnalysisItemTask(:final task) => DaBuilderView(
          key: key,
          task: task,
          separator: separator,
          initialState: initial == null
              ? null
              : _tryParse(() => DaState.fromJson(initial)),
          onStateChanged: (s) =>
              _onStateChanged(s.toJson(), s.phase == DaPhase.build ? 0 : 1),
          onAttempt: (a) => _onAttempt(
            stepId: a.stepId,
            submitted: a.submitted,
            isCorrect: a.isCorrect,
            misconceptionId: a.misconceptionId,
            completesItem: a.feedback == DaFeedback.correct,
          ),
        ),
    };

    // En Mode Tuteur, le gabarit (manipulé par l'enfant) parle sa langue.
    final template = _tutored && locale != uiLocale
        ? Localizations.override(
            context: context,
            locale: toFlutterLocale(locale),
            child: rawTemplate,
          )
        : rawTemplate;

    final warmUpLeft = _plan.mode == SessionMode.warmUp && !_itemDone
        ? SessionPlan.warmUpItemDuration -
            Duration(milliseconds: _itemElapsedMs)
        : null;

    return ListView(
      key: const Key('session_item'),
      padding: const EdgeInsets.all(16),
      children: [
        if (_tutored && _profile != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              l10n.tutorSessionBanner(_profile!.displayName),
              key: const Key('tutor_banner'),
              style: theme.textTheme.labelLarge,
            ),
          ),
        if (item.purpose.isAssessment)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Chip(
              key: const Key('assessment_badge'),
              avatar: const Icon(Icons.assignment_outlined, size: 18),
              label: Text(
                item.purpose == ItemPurpose.jPlus7
                    ? l10n.assessmentRecall
                    : l10n.assessmentNoHints,
              ),
            ),
          ),
        if (warmUpLeft != null && !_warmUpExpired)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: LinearProgressIndicator(
              key: const Key('warm_up_timer'),
              value: (warmUpLeft.inMilliseconds /
                      SessionPlan.warmUpItemDuration.inMilliseconds)
                  .clamp(0, 1)
                  .toDouble(),
            ),
          ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                item.promptFor(locale),
                key: const Key('item_prompt'),
                style: theme.textTheme.titleLarge,
              ),
            ),
            SpeakButton(
              key: const Key('speak_prompt'),
              text: item.promptFor(locale),
            ),
          ],
        ),
        if (_glossary.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              for (final term in _glossary)
                _GlossaryChip(
                  term: term,
                  locale: locale,
                  allowDraft: _repo.allowDraftContent,
                ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        if (_warmUpExpired)
          Text(l10n.sessionWarmUpExpired, key: const Key('warm_up_expired'))
        else
          template,
        if (_tutored) ...[
          const SizedBox(height: 12),
          TutorPanel(
            item: item,
            stepIndex: _stepIndex,
            separator: separator,
            tutorLocale: uiLocale,
            misconceptionId: _lastMisconceptionId,
          ),
        ],
        if (_canSkip) ...[
          const SizedBox(height: 16),
          Center(
            child: OutlinedButton.icon(
              key: const Key('assessment_skip'),
              onPressed: _skip,
              icon: const Icon(Icons.skip_next),
              label: Text(l10n.assessmentSkip),
            ),
          ),
        ],
        // Retours du pilote (TP.3), en fin d'item ; jamais pour Éveil.
        if (_itemDone && _profile != null) ...[
          const SizedBox(height: 16),
          FeedbackBar(
            profile: _profile!,
            target: ItemFeedbackTarget(item.itemId),
          ),
        ],
        if (_itemDone || _warmUpExpired) ...[
          const SizedBox(height: 16),
          Center(
            child: FilledButton.icon(
              key: const Key('session_next'),
              onPressed: _next,
              icon: const Icon(Icons.arrow_forward),
              label: Text(
                _plan.isLast ? l10n.sessionFinish : l10n.sessionNext,
              ),
            ),
          ),
        ],
      ],
    );
  }

  static T? _tryParse<T>(T Function() parse) {
    try {
      return parse();
    } on FormatException {
      return null;
    }
  }
}

/// Terme du glossaire lié à l'item : sa définition s'ouvre dans la langue
/// de l'apprenant (repli anglais tant que l'espagnol n'est pas relu).
class _GlossaryChip extends StatelessWidget {
  const _GlossaryChip({
    required this.term,
    required this.locale,
    required this.allowDraft,
  });

  final GlossaryTermRow term;
  final AppLocale locale;

  /// Développement : traductions non relues servies (TP.1).
  final bool allowDraft;

  @override
  Widget build(BuildContext context) {
    final entry = GlossaryTranslations.decode(term.translationsJson)
        .forLocale(locale, allowDraft: allowDraft);
    // Release : un terme dont aucune traduction n'est relue n'est pas montré.
    if (entry == null) return const SizedBox.shrink();
    final reader = ReadAloud.maybeOf(context);
    return ActionChip(
      key: Key('glossary_${term.termId}'),
      avatar: const Icon(Icons.menu_book_outlined, size: 18),
      label: Text(entry.title),
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        builder: (context) {
          final sheet = Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              key: const Key('glossary_sheet'),
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        entry.title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    SpeakButton(
                      key: const Key('speak_glossary'),
                      text: '${entry.title}. ${entry.definition}',
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(entry.definition),
              ],
            ),
          );
          // La feuille est une nouvelle route : on y propage le lecteur.
          return reader == null
              ? sheet
              : ReadAloud(controller: reader, child: sheet);
        },
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({
    super.key,
    required this.icon,
    required this.text,
    required this.action,
    required this.onAction,
  });

  final IconData icon;
  final String text;
  final String action;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 64),
              const SizedBox(height: 16),
              Text(
                text,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              FilledButton(
                key: const Key('session_back_home'),
                onPressed: onAction,
                child: Text(action),
              ),
            ],
          ),
        ),
      );
}
