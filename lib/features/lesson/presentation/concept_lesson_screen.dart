import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tts/read_aloud.dart';
import '../../../core/tts/speech_service.dart';
import '../../../core/widgets/fitted_math.dart';
import '../../profiles/data/profile_repository.dart';
import '../../session/app_session.dart';
import '../data/lesson_repository.dart';
import '../domain/concept_lesson.dart';

/// Où mène le bouton final de la leçon.
enum LessonExit {
  /// Depuis « Mon parcours » : « Passer à la pratique ».
  practice,

  /// Depuis la séance : « Reprendre l'exercice ».
  backToExercise,
}

/// Écran « Comprendre le concept » (T5.2) : trois cartes progressives —
/// l'idée clé, l'exemple résolu révélé étape par étape, le piège à éviter —
/// lues à voix haute (voix hors-ligne) si le profil l'a activé.
///
/// Se ferme avec `true` quand l'élève appuie sur le bouton final.
class ConceptLessonScreen extends ConsumerStatefulWidget {
  const ConceptLessonScreen({
    super.key,
    required this.profileId,
    required this.conceptId,
    this.exit = LessonExit.practice,
  });

  final String profileId;
  final String conceptId;
  final LessonExit exit;

  @override
  ConsumerState<ConceptLessonScreen> createState() =>
      _ConceptLessonScreenState();
}

class _ConceptLessonScreenState extends ConsumerState<ConceptLessonScreen> {
  static const cardCount = 3;

  bool _loading = true;
  LessonView? _view;
  AppLocale _locale = AppLocale.en;
  DecimalSeparator _separator = DecimalSeparator.dot;
  ReadAloudController? _readAloud;

  int _card = 0;

  /// Étapes de l'exemple déjà révélées (0 = seulement l'énoncé).
  int _revealed = 0;

  ConceptLesson get _lesson => _view!.lesson;
  int get _stepCount => _lesson.workedExample.steps.length;
  bool get _allRevealed => _revealed >= _stepCount;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void dispose() {
    unawaited(_readAloud?.stop());
    super.dispose();
  }

  Future<void> _load() async {
    final profile =
        await ref.read(profileRepositoryProvider).findById(widget.profileId);
    final view =
        await ref.read(lessonRepositoryProvider).lessonFor(widget.conceptId);
    if (!mounted) return;
    setState(() {
      _loading = false;
      _view = view;
      if (profile != null) {
        _locale = effectiveLocale(profile.learningLocale);
        _separator = profile.decimalSeparator;
        if (profile.ttsEnabled) {
          _readAloud = ReadAloudController(
            service: ref.read(speechServiceProvider),
            locale: _locale,
          );
        }
      }
    });
    if (view != null) _readCard();
  }

  /// Lecture automatique de ce qui vient d'apparaître.
  void _read(String text) {
    final controller = _readAloud;
    if (controller != null) unawaited(controller.read(text));
  }

  void _readCard() {
    switch (_card) {
      case 0:
        _read(_keyIdeaSpeech);
      case 1:
        _read(_lesson.workedExample.problem.of(_locale));
      case 2:
        _read(_pitfallSpeech);
    }
  }

  String get _keyIdeaSpeech =>
      '${_lesson.keyIdea.text.of(_locale)} ${_lesson.keyIdea.analogy.of(_locale)}';

  String get _pitfallSpeech =>
      '${_lesson.pitfall.mistake.of(_locale)} ${_lesson.pitfall.fix.of(_locale)}';

  void _goTo(int card) {
    setState(() => _card = card);
    _readCard();
  }

  void _revealStep() {
    if (_allRevealed) return;
    final step = _lesson.workedExample.steps[_revealed];
    setState(() => _revealed++);
    _read(step.text.of(_locale));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final body = _loading
        ? const Center(child: CircularProgressIndicator())
        : _view == null
            ? _Unavailable(onClose: () => Navigator.of(context).pop(false))
            : _buildLesson(context);
    final controller = _readAloud;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _view == null
              ? l10n.lessonTitle
              : '${l10n.lessonTitle} · ${_view!.nameFor(_locale)}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SafeArea(
        child: controller == null
            ? body
            : ReadAloud(controller: controller, child: body),
      ),
    );
  }

  Widget _buildLesson(BuildContext context) {
    final l10n = context.l10n;
    final card = switch (_card) {
      0 => _keyIdeaCard(context),
      1 => _workedExampleCard(context),
      _ => _pitfallCard(context),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Semantics(
            liveRegion: true,
            child: Text(
              l10n.lessonCardProgress(_card + 1, cardCount),
              key: const Key('lesson_progress'),
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: LinearProgressIndicator(
            value: (_card + 1) / cardCount,
            semanticsLabel: l10n.lessonCardProgress(_card + 1, cardCount),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            key: const Key('lesson_scroll'),
            padding: const EdgeInsets.all(16),
            child: KeyedSubtree(key: Key('lesson_card_$_card'), child: card),
          ),
        ),
        _navigation(context),
      ],
    );
  }

  Widget _navigation(BuildContext context) {
    final l10n = context.l10n;
    final last = _card == cardCount - 1;
    final canAdvance = _card != 1 || _allRevealed;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 12,
        runSpacing: 8,
        children: [
          if (_card > 0)
            OutlinedButton.icon(
              key: const Key('lesson_previous'),
              style: _buttonStyle,
              onPressed: () => _goTo(_card - 1),
              icon: const Icon(Icons.arrow_back),
              label: Text(l10n.lessonPreviousCard),
            ),
          if (last)
            FilledButton.icon(
              key: const Key('lesson_finish'),
              style: _buttonStyle,
              onPressed: () => Navigator.of(context).pop(true),
              icon: Icon(
                widget.exit == LessonExit.practice
                    ? Icons.play_arrow
                    : Icons.assignment_return_outlined,
              ),
              label: Text(
                widget.exit == LessonExit.practice
                    ? l10n.lessonStartPractice
                    : l10n.lessonBackToExercise,
              ),
            )
          else
            FilledButton.icon(
              key: const Key('lesson_next'),
              style: _buttonStyle,
              onPressed: canAdvance ? () => _goTo(_card + 1) : null,
              icon: const Icon(Icons.arrow_forward),
              label: Text(l10n.lessonNextCard),
            ),
        ],
      ),
    );
  }

  static final _buttonStyle = ButtonStyle(
    minimumSize: WidgetStateProperty.all(const Size(48, 48)),
  );

  // --- Cartes ------------------------------------------------------------

  Widget _keyIdeaCard(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return _LessonCard(
      icon: Icons.lightbulb_outline,
      title: l10n.lessonKeyIdea,
      speech: _keyIdeaSpeech,
      children: [
        Text(
          _lesson.keyIdea.text.of(_locale),
          key: const Key('lesson_key_idea'),
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colorScheme.secondaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.lessonAnalogy,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSecondaryContainer,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _lesson.keyIdea.analogy.of(_locale),
                key: const Key('lesson_analogy'),
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSecondaryContainer,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _workedExampleCard(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final example = _lesson.workedExample;
    return _LessonCard(
      icon: Icons.edit_note,
      title: l10n.lessonWorkedExample,
      speech: example.problem.of(_locale),
      children: [
        Text(
          example.problem.of(_locale),
          key: const Key('lesson_problem'),
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        for (final (i, step) in example.steps.take(_revealed).indexed)
          _StepTile(
            key: Key('lesson_step_$i'),
            number: i + 1,
            text: step.text.of(_locale),
            tex: step.tex == null ? null : localizeTex(step.tex!, _separator),
          ),
        if (!_allRevealed)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.tonalIcon(
                key: const Key('lesson_reveal_step'),
                style: _buttonStyle,
                onPressed: _revealStep,
                icon: const Icon(Icons.visibility_outlined),
                label: Text(
                  '${l10n.lessonRevealStep} '
                  '(${_revealed + 1}/$_stepCount)',
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _pitfallCard(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final pitfall = _lesson.pitfall;
    final scheme = theme.colorScheme;
    return _LessonCard(
      icon: Icons.warning_amber_rounded,
      title: l10n.lessonPitfall,
      speech: _pitfallSpeech,
      children: [
        _Verdict(
          key: const Key('lesson_pitfall_wrong'),
          icon: Icons.close,
          label: l10n.lessonWrongWay,
          text: pitfall.mistake.of(_locale),
          tex: pitfall.wrongTex == null
              ? null
              : localizeTex(pitfall.wrongTex!, _separator),
          background: scheme.errorContainer,
          foreground: scheme.onErrorContainer,
          strike: true,
        ),
        const SizedBox(height: 12),
        _Verdict(
          key: const Key('lesson_pitfall_right'),
          icon: Icons.check,
          label: l10n.lessonRightWay,
          text: pitfall.fix.of(_locale),
          tex: pitfall.rightTex == null
              ? null
              : localizeTex(pitfall.rightTex!, _separator),
          background: scheme.primaryContainer,
          foreground: scheme.onPrimaryContainer,
        ),
      ],
    );
  }
}

class _LessonCard extends StatelessWidget {
  const _LessonCard({
    required this.icon,
    required this.title,
    required this.speech,
    required this.children,
  });

  final IconData icon;
  final String title;
  final String speech;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(title, style: theme.textTheme.titleLarge),
                  ),
                ),
                SpeakButton(text: speech),
              ],
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({
    super.key,
    required this.number,
    required this.text,
    this.tex,
  });

  final int number;
  final String text;
  final String? tex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.lessonStepLabel(number),
                  style: theme.textTheme.labelLarge,
                ),
              ),
              SpeakButton(text: text),
            ],
          ),
          Text(text, style: theme.textTheme.bodyLarge),
          if (tex != null) ...[
            const SizedBox(height: 8),
            Center(
              child: fittedMath(
                tex!,
                textStyle: theme.textTheme.titleLarge,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Bloc « à ne pas faire » / « à faire plutôt » du piège.
class _Verdict extends StatelessWidget {
  const _Verdict({
    super.key,
    required this.icon,
    required this.label,
    required this.text,
    required this.background,
    required this.foreground,
    this.tex,
    this.strike = false,
  });

  final IconData icon;
  final String label;
  final String text;
  final String? tex;
  final Color background;
  final Color foreground;
  final bool strike;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodyLarge?.copyWith(color: foreground);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: foreground),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: foreground,
                  ),
                ),
              ),
              SpeakButton(text: text),
            ],
          ),
          const SizedBox(height: 4),
          Text(text, style: style),
          if (tex != null) ...[
            const SizedBox(height: 8),
            Center(
              child: CustomPaint(
                // Calcul erroné barré : on le voit, sans le recopier.
                foregroundPainter: strike ? _StrikePainter(foreground) : null,
                child: fittedMath(
                  tex!,
                  textStyle: theme.textTheme.titleLarge?.copyWith(
                    color: foreground,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StrikePainter extends CustomPainter {
  _StrikePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(0, size.height * 0.85),
      Offset(size.width, size.height * 0.15),
      paint,
    );
  }

  @override
  bool shouldRepaint(_StrikePainter oldDelegate) => oldDelegate.color != color;
}

class _Unavailable extends StatelessWidget {
  const _Unavailable({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.lessonUnavailable,
                key: const Key('lesson_unavailable'),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton(
                style: ButtonStyle(
                  minimumSize: WidgetStateProperty.all(const Size(48, 48)),
                ),
                onPressed: onClose,
                child: Text(MaterialLocalizations.of(context).closeButtonLabel),
              ),
            ],
          ),
        ),
      );
}
