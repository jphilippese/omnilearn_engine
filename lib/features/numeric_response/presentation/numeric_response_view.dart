import 'package:flutter/material.dart';

import '../../../core/database/enums.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/math/exact_value.dart';
import '../../../core/math/number_entry.dart';
import '../../../core/theme/omni_feedback.dart';
import '../../../core/theme/omni_theme_data.dart';
import '../../../core/tts/read_aloud.dart';
import '../../../core/widgets/fitted_math.dart';
import '../../../core/widgets/math_keypad.dart';
import '../domain/numeric_engine.dart';
import '../domain/numeric_task.dart';
import 'numeric_figure_painter.dart';

/// Gabarit `NUMERIC_RESPONSE` : figure dessinée par le code, puis réponse
/// au clavier structuré (`□`, `□ π`, `□ √□`) ou, en test blanc, 4 choix A–D.
/// Aucune saisie de texte libre.
class NumericResponseView extends StatefulWidget {
  const NumericResponseView({
    super.key,
    required this.task,
    required this.separator,
    required this.onAttempt,
    this.initialState,
    this.onStateChanged,
    this.allowHints = true,
    this.choices = false,
    this.showFeedback = true,
    this.submitLabel,
  });

  final NumericTask task;
  final DecimalSeparator separator;
  final ValueChanged<NumericAttempt> onAttempt;
  final NumericState? initialState;
  final ValueChanged<NumericState>? onStateChanged;

  /// `false` pendant un test.
  final bool allowHints;

  /// Mode 4 choix A–D (test blanc, ou item `"choices": true`).
  final bool choices;

  /// `false` en test blanc (TA.2) : l'écran du test juge et corrige lui-même ;
  /// seule une réponse incomplète reste signalée ici.
  final bool showFeedback;

  /// Libellé du bouton de validation (« Vérifier » par défaut).
  final String? submitLabel;

  @override
  State<NumericResponseView> createState() => _NumericResponseViewState();
}

/// TeX et texte parlé d'une valeur exacte, avec préfixe / suffixe d'unité.
abstract final class NumericFormatting {
  static String tex(
    ExactValue v,
    NumericPart part,
    DecimalSeparator separator,
  ) {
    final c = v.coefficient;
    final String body;
    if (v.isRational) {
      body =
          NumberFormatting.tex(c, separator, preferDecimal: part.preferDecimal);
    } else {
      final basis = v.pi ? r'\pi' : '\\sqrt{${v.radicand}}';
      final magnitude = c.abs();
      final sign = c.isNegative ? '-' : '';
      body = magnitude.numerator == 1 && magnitude.denominator == 1
          ? '$sign$basis'
          : '$sign${NumberFormatting.tex(magnitude, separator)}$basis';
    }
    return '${part.prefixTex ?? ''}$body${part.suffixTex ?? ''}';
  }

  static String spoken(
    BuildContext context,
    ExactValue v,
    NumericPart part,
    DecimalSeparator separator,
  ) {
    final l10n = context.l10n;
    final c = NumberFormatting.plain(
      v.coefficient,
      separator,
      preferDecimal: part.preferDecimal,
    );
    if (v.pi) return l10n.nrPiSpoken(c);
    if (v.radicand != 1) return l10n.nrSqrtSpoken(c, '${v.radicand}');
    return c;
  }
}

class _NumericResponseViewState extends State<NumericResponseView> {
  late NumericState _state = widget.initialState ?? const NumericState();

  @override
  void didUpdateWidget(NumericResponseView old) {
    super.didUpdateWidget(old);
    if (old.task != widget.task) {
      _state = widget.initialState ?? const NumericState();
    }
  }

  NumericTask get _task => widget.task;

  void _edit(NumericState next) => setState(() => _state = next);

  void _commit(NumericState next) {
    setState(() => _state = next);
    widget.onStateChanged?.call(next);
  }

  void _submit() {
    final t = widget.choices
        ? NumericEngine.submitChoice(_task, _state)
        : NumericEngine.submitEntry(_task, _state);
    _commit(t.state);
    final attempt = t.attempt;
    if (attempt == null) return;
    if (attempt.isCorrect) OmniHaptics.success();
    widget.onAttempt(attempt);
  }

  AppLocale _locale(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    return AppLocale.values.firstWhere(
      (l) => l.code == code,
      orElse: () => AppLocale.en,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final state = _state;
    final task = _task;
    final part = NumericEngine.part(task, state);
    final locale = _locale(context);
    final hints = widget.allowHints ? part.hintsFor(locale) : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (task.figure case final figure?) ...[
          Semantics(
            key: const Key('nr_figure'),
            label: figure.altFor(locale),
            image: true,
            excludeSemantics: true,
            child: SizedBox(
              height: 180,
              child: CustomPaint(
                size: Size.infinite,
                painter: NumericFigurePainter(
                  figure: figure,
                  stroke: theme.colorScheme.onSurface,
                  fill:
                      theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
                  labelStyle: theme.textTheme.titleSmall!
                      .copyWith(color: theme.colorScheme.onSurface),
                  textScaler: MediaQuery.textScalerOf(context),
                  textDirection: Directionality.of(context),
                ),
              ),
            ),
          ),
          Text(
            l10n.nrNotToScale,
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
        ],
        if (task.parts.length > 1 && !state.done)
          Text(
            l10n.ssStepLabel(state.partIndex + 1, task.parts.length),
            key: const Key('nr_step_label'),
            style: theme.textTheme.labelLarge,
          ),
        if (part.promptFor(locale) case final prompt? when !state.done)
          Row(
            children: [
              Expanded(
                child: Text(
                  prompt,
                  key: const Key('nr_part_prompt'),
                  style: theme.textTheme.titleMedium,
                ),
              ),
              SpeakButton(text: prompt, size: 20),
            ],
          ),
        const SizedBox(height: 8),
        if (widget.choices)
          _Choices(
            task: task,
            state: state,
            separator: widget.separator,
            onSelect: state.done
                ? null
                : (i) => _edit(NumericEngine.selectChoice(state, i)),
          )
        else ...[
          _AnswerSlots(
            part: part,
            state: state,
            separator: widget.separator,
            onSlot: (s) => _edit(NumericEngine.selectSlot(state, s)),
          ),
          if (!state.done) ...[
            const SizedBox(height: 8),
            MathKeypad(
              entry: state.slot == NumericSlot.radicand
                  ? state.radicand
                  : state.coefficient,
              separator: widget.separator,
              allowDecimal: state.slot == NumericSlot.coefficient,
              allowFraction: state.slot == NumericSlot.coefficient,
              allowNegative: state.slot == NumericSlot.coefficient,
              onChanged: (e) => _edit(NumericEngine.edit(state, e)),
            ),
          ],
        ],
        if (!state.done) ...[
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              if (hints != null)
                OutlinedButton.icon(
                  key: const Key('nr_hint'),
                  onPressed: state.hintLevel < NumericState.maxHintLevel
                      ? () => _commit(NumericEngine.revealHint(state))
                      : null,
                  icon: const Icon(Icons.lightbulb_outline),
                  label: Text(
                    state.hintLevel == 0
                        ? l10n.ssHint
                        : l10n.ssHintLevel(
                            state.hintLevel,
                            NumericState.maxHintLevel,
                          ),
                  ),
                ),
              FilledButton(
                key: const Key('nr_check'),
                style: FilledButton.styleFrom(minimumSize: const Size(48, 48)),
                onPressed: _submit,
                child: Text(widget.submitLabel ?? l10n.ssCheck),
              ),
            ],
          ),
        ],
        if (hints != null && state.hintLevel > 0 && !state.done) ...[
          const SizedBox(height: 8),
          _HintPanel(hints: hints, level: state.hintLevel),
        ],
        if (state.lastFeedback case final feedback?
            when widget.showFeedback ||
                feedback == NumericFeedback.incomplete) ...[
          const SizedBox(height: 12),
          _FeedbackBanner(
            feedback: feedback,
            answer: NumericFormatting.spoken(
              context,
              task.answer,
              task.finalPart,
              widget.separator,
            ),
          ),
        ],
      ],
    );
  }
}

/// Réponse en cours : une case (`□`), `□ π`, ou deux cases `□ √□`
/// sélectionnables (48 dp).
class _AnswerSlots extends StatelessWidget {
  const _AnswerSlots({
    required this.part,
    required this.state,
    required this.separator,
    required this.onSlot,
  });

  final NumericPart part;
  final NumericState state;
  final DecimalSeparator separator;
  final ValueChanged<NumericSlot> onSlot;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final style = theme.textTheme.headlineSmall;
    final coefficient = NumberFormatting.entryTex(state.coefficient, separator);
    final prefix = part.prefixTex ?? '';
    final suffix = part.suffixTex ?? '';

    Widget slot(NumericSlot s, String tex, String label) {
      final active = state.slot == s;
      return Semantics(
        label: label,
        selected: active,
        button: true,
        child: InkWell(
          key: Key('nr_slot_${s.name}'),
          onTap: state.done ? null : () => onSlot(s),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(
                color: active
                    ? theme.colorScheme.primary
                    : theme.colorScheme.outline,
                width: active ? 3 : 1,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: fittedMath(tex, textStyle: style),
          ),
        ),
      );
    }

    final Widget body = switch (part.form) {
      NumericForm.number => Semantics(
          label: l10n.nrYourAnswer,
          value: state.coefficient.display(separator),
          child: fittedMath(
            '$prefix$coefficient$suffix',
            key: const Key('nr_answer'),
            textStyle: style,
          ),
        ),
      NumericForm.pi => Semantics(
          label: l10n.nrYourAnswer,
          value: l10n.nrPiSpoken(state.coefficient.display(separator)),
          child: fittedMath(
            '$prefix$coefficient\\pi$suffix',
            key: const Key('nr_answer'),
            textStyle: style,
          ),
        ),
      NumericForm.sqrt => Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 4,
          runSpacing: 4,
          children: [
            if (prefix.isNotEmpty) fittedMath(prefix, textStyle: style),
            slot(
              NumericSlot.coefficient,
              state.coefficient.isEmpty ? r'\square' : coefficient,
              '${l10n.nrCoefficientSlot}: '
              '${state.coefficient.display(separator)}',
            ),
            fittedMath(r'\sqrt{\phantom{0}}', textStyle: style),
            slot(
              NumericSlot.radicand,
              NumberFormatting.entryTex(state.radicand, separator),
              '${l10n.nrRadicandSlot}: ${state.radicand.display(separator)}',
            ),
            if (suffix.isNotEmpty) fittedMath(suffix, textStyle: style),
          ],
        ),
    };
    return Center(child: body);
  }
}

/// 4 choix A–D, tuiles pleine largeur d'au moins 48 dp.
class _Choices extends StatelessWidget {
  const _Choices({
    required this.task,
    required this.state,
    required this.separator,
    required this.onSelect,
  });

  final NumericTask task;
  final NumericState state;
  final DecimalSeparator separator;
  final ValueChanged<int>? onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final values = NumericEngine.choices(task);
    final part = task.finalPart;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.nrChoose, style: theme.textTheme.labelLarge),
        const SizedBox(height: 4),
        for (final (i, v) in values.indexed)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Semantics(
              button: true,
              selected: state.choice == i,
              label: l10n.nrChoiceSemantics(
                'ABCD'[i],
                NumericFormatting.spoken(context, v, part, separator),
              ),
              excludeSemantics: true,
              child: Material(
                color: state.choice == i
                    ? theme.colorScheme.primaryContainer
                    : theme.colorScheme.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: state.choice == i
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outline,
                    width: state.choice == i ? 3 : 1,
                  ),
                ),
                child: InkWell(
                  key: Key('nr_choice_$i'),
                  borderRadius: BorderRadius.circular(12),
                  onTap: onSelect == null ? null : () => onSelect!(i),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 56),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            child: Text('ABCD'[i]),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: fittedMath(
                              NumericFormatting.tex(v, part, separator),
                              textStyle: theme.textTheme.titleLarge,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _HintPanel extends StatelessWidget {
  const _HintPanel({required this.hints, required this.level});

  final List<String> hints;
  final int level;

  @override
  Widget build(BuildContext context) => Semantics(
        liveRegion: true,
        child: Card(
          key: const Key('nr_hint_panel'),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < level && i < hints.length; i++)
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${i + 1}. ${hints[i]}',
                          key: Key('nr_hint_text_${i + 1}'),
                        ),
                      ),
                      SpeakButton(text: hints[i], size: 20),
                    ],
                  ),
              ],
            ),
          ),
        ),
      );
}

class _FeedbackBanner extends StatelessWidget {
  const _FeedbackBanner({required this.feedback, required this.answer});

  final NumericFeedback feedback;
  final String answer;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final ok = feedback.isCorrect;
    return Semantics(
      liveRegion: true,
      child: Container(
        key: const Key('nr_feedback'),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: ok
              ? context.palette.successContainer
              : theme.colorScheme.errorContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(ok ? Icons.check_circle : Icons.lightbulb_outline),
            const SizedBox(width: 8),
            Expanded(
              child: Text(switch (feedback) {
                NumericFeedback.stepCompleted => l10n.nrFbStepCompleted,
                NumericFeedback.solved => l10n.nrFbSolved(answer),
                NumericFeedback.incomplete => l10n.nrFbIncomplete,
                NumericFeedback.knownError => l10n.nrFbKnownError,
                NumericFeedback.wrong => l10n.nrFbWrong,
              }),
            ),
          ],
        ),
      ),
    );
  }
}
