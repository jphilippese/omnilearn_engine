import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/content/glossary.dart';
import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../dimensional_analysis/domain/da_engine.dart';
import '../../dimensional_analysis/presentation/da_builder_view.dart';
import '../../fraction_model/domain/fraction_model_state.dart';
import '../../fraction_model/presentation/fraction_model_view.dart';
import '../../profiles/data/profile_repository.dart';
import '../../step_solver/domain/step_solver_engine.dart';
import '../../step_solver/presentation/step_solver_view.dart';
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
  });

  final String profileId;
  final SessionPlan plan;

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
    setState(() => _profile = profile);
    await _startScreenTimeGuard();
    if (!mounted || _timeUp) return;
    await _loadCurrentItem();
  }

  @override
  void dispose() {
    _warmUpTimer?.cancel();
    _limitTimer?.cancel();
    _ticker?.cancel();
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
    _itemClock
      ..reset()
      ..start();
    _sinceLastAttempt
      ..reset()
      ..start();
    if (_plan.mode == SessionMode.warmUp && !_itemDone) _startWarmUpTimer();
    if (_initialTemplateState == null) _saveSnapshot();
  }

  static bool _isDoneState(LearningItem item, Map<String, Object?>? state) {
    if (state == null) return false;
    try {
      return switch (item.task) {
        StepSolverItemTask() => StepSolverState.fromJson(state).isDone,
        DimensionalAnalysisItemTask() => DaState.fromJson(state).isDone,
        FractionModelItemTask() => state['done'] == true,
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
        ),
      );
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
    _enqueue(
      () => _repo
          .applyOutcome(
            profileId: widget.profileId,
            conceptId: item.conceptId,
            outcome: outcome,
          )
          .then((_) {}),
    );
  }

  void _onStateChanged(Map<String, Object?> state, int stepIndex) {
    _lastTemplateState = state;
    _stepIndex = stepIndex;
    _saveSnapshot();
  }

  void _saveSnapshot() {
    if (!_recordsData || _item == null) return;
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
    if (_plan.isLast) {
      if (_recordsData) _enqueue(() => _repo.clearSnapshot(widget.profileId));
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
    final locale = ref.watch(appLocaleProvider);
    final profile = _profile;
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
      body = _itemBody(context, _item!, locale, separator);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _plan.mode == SessionMode.warmUp
              ? l10n.sessionWarmUpTitle(_plan.position, _plan.length)
              : l10n.sessionPracticeTitle(_plan.position, _plan.length),
          key: const Key('session_title'),
        ),
      ),
      body: SafeArea(child: body),
    );
  }

  Widget _itemBody(
    BuildContext context,
    LearningItem item,
    AppLocale locale,
    DecimalSeparator separator,
  ) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final key = ValueKey('${_plan.index}:${item.itemId}');
    final initial = _initialTemplateState;

    final Widget template = switch (item.task) {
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
          onAttempt: (a) => _onAttempt(
            stepId: a.stepId,
            submitted: a.submitted,
            isCorrect: a.isCorrect,
            misconceptionId: a.misconceptionId,
            hintLevel: a.hintLevel,
            completesItem: a.feedback == StepFeedback.solved,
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

    final warmUpLeft = _plan.mode == SessionMode.warmUp && !_itemDone
        ? SessionPlan.warmUpItemDuration -
            Duration(milliseconds: _itemElapsedMs)
        : null;

    return ListView(
      key: const Key('session_item'),
      padding: const EdgeInsets.all(16),
      children: [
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
        Text(
          item.promptFor(locale),
          key: const Key('item_prompt'),
          style: theme.textTheme.titleLarge,
        ),
        if (_glossary.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              for (final term in _glossary)
                _GlossaryChip(term: term, locale: locale),
            ],
          ),
        ],
        const SizedBox(height: 12),
        if (_warmUpExpired)
          Text(l10n.sessionWarmUpExpired, key: const Key('warm_up_expired'))
        else
          template,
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
  const _GlossaryChip({required this.term, required this.locale});

  final GlossaryTermRow term;
  final AppLocale locale;

  @override
  Widget build(BuildContext context) {
    final entry =
        GlossaryTranslations.decode(term.translationsJson).forLocale(locale);
    return ActionChip(
      key: Key('glossary_${term.termId}'),
      avatar: const Icon(Icons.menu_book_outlined, size: 18),
      label: Text(entry.title),
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        builder: (context) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            key: const Key('glossary_sheet'),
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(entry.title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(entry.definition),
            ],
          ),
        ),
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
