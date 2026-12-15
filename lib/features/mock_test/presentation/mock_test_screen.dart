import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tts/read_aloud.dart';
import '../../../core/widgets/fitted_math.dart';
import '../../numeric_response/domain/numeric_engine.dart';
import '../../numeric_response/presentation/numeric_response_view.dart';
import '../../profiles/data/profile_repository.dart';
import '../../session/app_session.dart';
import '../../session/data/learning_repository.dart';
import '../../session/domain/learning_item.dart';
import '../data/mock_test_repository.dart';
import 'mock_test_result_screen.dart';

/// Passage d'un test blanc (TA.2). Chronométré : pas de correction, la
/// question suivante s'affiche dès la réponse. Entraînement : correction
/// après chaque question. Une seule réponse par question.
class MockTestScreen extends ConsumerStatefulWidget {
  const MockTestScreen({
    super.key,
    required this.profileId,
    required this.runId,
  });

  final String profileId;
  final String runId;

  @override
  ConsumerState<MockTestScreen> createState() => _MockTestScreenState();
}

class _MockTestScreenState extends ConsumerState<MockTestScreen> {
  PracticeTestRunRow? _run;
  List<LearningItem> _items = const [];
  LearnerProfileRow? _profile;
  int _index = 0;
  NumericAttempt? _revealed;
  bool _finishing = false;

  /// Secondes écoulées (tic d'une seconde : testable en temps simulé).
  int _elapsed = 0;
  int _questionStart = 0;
  Timer? _timer;

  MockTestRepository get _repo => ref.read(mockTestRepositoryProvider);

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final run = await _repo.run(widget.runId);
    final learning = ref.read(learningRepositoryProvider);
    final items = <LearningItem>[];
    for (final id in MockTestRepository.itemIdsOf(run)) {
      if (await learning.loadItem(id) case final item?) items.add(item);
    }
    final profile =
        await ref.read(profileRepositoryProvider).findById(widget.profileId);
    if (!mounted) return;
    setState(() {
      _run = run;
      _items = items;
      _profile = profile;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Duration? get _limit => switch (_run?.timeLimitMs) {
        final ms? => Duration(milliseconds: ms),
        null => null,
      };

  void _tick() {
    if (!mounted || _finishing) return;
    setState(() => _elapsed++);
    final limit = _limit;
    if (limit != null && _elapsed >= limit.inSeconds) {
      unawaited(_finish(timeUp: true));
    }
  }

  Future<void> _onAttempt(NumericAttempt attempt) async {
    if (attempt.feedback == NumericFeedback.incomplete || _finishing) return;
    final run = _run!;
    await _repo.answer(
      run: run,
      itemId: _items[_index].itemId,
      attempt: attempt,
      durationMs: (_elapsed - _questionStart) * 1000,
    );
    if (!mounted) return;
    if (run.timeLimitMs == null) {
      setState(() => _revealed = attempt);
    } else {
      await _next();
    }
  }

  Future<void> _next() async {
    if (_index >= _items.length - 1) {
      await _finish(timeUp: false);
      return;
    }
    setState(() {
      _index++;
      _revealed = null;
      _questionStart = _elapsed;
    });
  }

  Future<void> _finish({required bool timeUp}) async {
    if (_finishing) return;
    _finishing = true;
    _timer?.cancel();
    await _repo.finish(widget.runId);
    if (!mounted) return;
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => MockTestResultScreen(
          profileId: widget.profileId,
          runId: widget.runId,
          timeUp: timeUp,
        ),
      ),
    );
  }

  Future<void> _confirmLeave() async {
    final l10n = context.l10n;
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.mockLeaveTitle),
        content: Text(l10n.mockLeaveBody),
        actions: [
          TextButton(
            key: const Key('mock_stay'),
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.mockStay),
          ),
          TextButton(
            key: const Key('mock_leave'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.mockLeave),
          ),
        ],
      ),
    );
    if (leave ?? false) {
      _timer?.cancel();
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final run = _run;
    final profile = _profile;
    final limit = _limit;

    Widget body;
    if (run == null || _items.isEmpty || profile == null) {
      body = const Center(child: CircularProgressIndicator());
    } else {
      final item = _items[_index];
      final locale = effectiveLocale(profile.learningLocale);
      final prompt = item.promptFor(locale);
      final separator = profile.decimalSeparator;
      final revealed = _revealed;
      body = ListView(
        key: const Key('mock_question'),
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.mockQuestion(_index + 1, _items.length),
                  key: const Key('mock_progress'),
                  style: theme.textTheme.labelLarge,
                ),
              ),
              if (limit != null)
                Text(
                  l10n.mockTimeLeft(
                    MockTestScreenClock.format(
                      limit - Duration(seconds: _elapsed),
                    ),
                  ),
                  key: const Key('mock_time_left'),
                  style: theme.textTheme.labelLarge,
                ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(value: (_index + 1) / _items.length),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  prompt,
                  key: const Key('mock_prompt'),
                  style: theme.textTheme.titleLarge,
                ),
              ),
              SpeakButton(text: prompt),
            ],
          ),
          const SizedBox(height: 12),
          if (item.task case NumericItemTask(:final task))
            IgnorePointer(
              ignoring: revealed != null,
              child: NumericResponseView(
                key: ValueKey('mock_item_${item.itemId}'),
                task: task,
                separator: separator,
                choices: true,
                allowHints: false,
                showFeedback: false,
                submitLabel: l10n.mockAnswer,
                onAttempt: _onAttempt,
              ),
            ),
          if ((revealed, item.task)
              case (final revealed?, NumericItemTask(:final task))) ...[
            const SizedBox(height: 12),
            Semantics(
              liveRegion: true,
              child: Container(
                key: const Key('mock_correction'),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: revealed.isCorrect
                      ? theme.colorScheme.secondaryContainer
                      : theme.colorScheme.errorContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      revealed.isCorrect
                          ? l10n.mockCorrect
                          : l10n.mockIncorrect,
                      style: theme.textTheme.titleMedium,
                    ),
                    if (!revealed.isCorrect)
                      Semantics(
                        label: NumericFormatting.spoken(
                          context,
                          task.answer,
                          task.finalPart,
                          separator,
                        ),
                        excludeSemantics: true,
                        child: fittedMath(
                          NumericFormatting.tex(
                            task.answer,
                            task.finalPart,
                            separator,
                          ),
                          textStyle: theme.textTheme.headlineSmall,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              key: const Key('mock_next'),
              style: FilledButton.styleFrom(minimumSize: const Size(48, 48)),
              onPressed: _next,
              child: Text(
                _index >= _items.length - 1
                    ? l10n.mockSeeResults
                    : l10n.mockNext,
              ),
            ),
          ],
        ],
      );
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_confirmLeave());
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.mockTests)),
        body: SafeArea(child: body),
      ),
    );
  }
}

/// Durée au format `m:ss` (chronomètre et temps utilisé).
abstract final class MockTestScreenClock {
  static String format(Duration d) {
    final m = d.inMinutes;
    final s = d.inSeconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }
}
