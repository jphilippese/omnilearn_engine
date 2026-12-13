import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

import '../../../core/theme/omni_feedback.dart';
import '../../../core/theme/omni_theme_data.dart';
import '../../../core/widgets/fitted_math.dart';
import '../../../core/database/enums.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/math/number_entry.dart';
import '../../../core/tts/read_aloud.dart';
import '../../../core/widgets/math_keypad.dart';
import '../domain/linear_equation.dart';
import '../domain/step_solver_engine.dart';
import '../domain/step_solver_task.dart';

/// Gabarit `STEP_SOLVER` (FR-4, FR-5) : résolution d'équation étape par
/// étape, par assemblage d'un bloc d'opération (opérateur + nombre saisi au
/// clavier structuré) puis calcul du nouveau membre de droite.
/// Aucune saisie de texte libre.
class StepSolverView extends StatefulWidget {
  const StepSolverView({
    super.key,
    required this.task,
    required this.separator,
    required this.onAttempt,
    this.initialState,
    this.onStateChanged,
    this.allowHints = true,
  });

  final StepSolverTask task;

  /// `false` pendant un test (positionnement, pré-/post-test, J+7).
  final bool allowHints;

  /// Séparateur décimal du profil (`,` en FR, `.` en EN).
  final DecimalSeparator separator;

  /// Appelé à chaque soumission (une ligne `attempt_events`).
  final ValueChanged<StepSolverAttempt> onAttempt;

  /// État restauré depuis `active_session_snapshots`.
  final StepSolverState? initialState;

  /// Appelé après chaque action validée (soumission, indice) pour la
  /// sauvegarde automatique de l'état.
  final ValueChanged<StepSolverState>? onStateChanged;

  @override
  State<StepSolverView> createState() => _StepSolverViewState();
}

class _StepSolverViewState extends State<StepSolverView> {
  late StepSolverState _state = widget.initialState ?? const StepSolverState();

  @override
  void didUpdateWidget(StepSolverView old) {
    super.didUpdateWidget(old);
    if (old.task != widget.task) {
      _state = widget.initialState ?? const StepSolverState();
    }
  }

  StepSolverTask get _task => widget.task;
  bool get _decimal => _task.preferDecimal;

  void _edit(StepSolverState next) => setState(() => _state = next);

  void _commit(StepSolverState next) {
    setState(() => _state = next);
    widget.onStateChanged?.call(next);
  }

  void _submit() {
    final transition = _state.phase == StepPhase.operation
        ? StepSolverEngine.submitOperation(_task, _state)
        : StepSolverEngine.submitResult(_task, _state);
    _commit(transition.state);
    // Étape validée : confirmation haptique légère (jamais sur une erreur).
    if (transition.attempt.isCorrect) OmniHaptics.success();
    widget.onAttempt(transition.attempt);
  }

  String _tex(LinearEquation e) =>
      e.toTex(widget.separator, preferDecimal: _decimal);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final state = _state;
    final task = _task;
    final variable = task.initial.variable;
    final stepCount = task.steps.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.ssPrompt(variable), style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        if (!state.isDone)
          Text(
            l10n.ssStepLabel(state.stepIndex + 1, stepCount),
            key: const Key('ss_step_label'),
            style: theme.textTheme.labelLarge,
          ),
        const SizedBox(height: 8),
        _History(
          task: task,
          upTo: state.stepIndex,
          separator: widget.separator,
        ),
        if (!state.isDone) ...[
          Center(
            child: fittedMath(
              _tex(StepSolverEngine.currentEquation(task, state)),
              key: const Key('ss_current_equation'),
              textStyle: theme.textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 12),
          if (state.phase == StepPhase.operation)
            _OperationBuilder(
              state: state,
              separator: widget.separator,
              onOperator: (op) =>
                  _edit(StepSolverEngine.selectOperator(state, op)),
            )
          else
            _ResultBuilder(
              task: task,
              state: state,
              separator: widget.separator,
              onRelation: (r) =>
                  _edit(StepSolverEngine.selectRelation(state, r)),
            ),
          const SizedBox(height: 8),
          MathKeypad(
            entry: state.phase == StepPhase.operation
                ? state.operand
                : state.result,
            separator: widget.separator,
            onChanged: (entry) => _edit(
              state.phase == StepPhase.operation
                  ? StepSolverEngine.editOperand(state, entry)
                  : StepSolverEngine.editResult(state, entry),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              if (widget.allowHints)
                OutlinedButton.icon(
                  key: const Key('ss_hint'),
                  onPressed: state.hintLevel < StepSolverState.maxHintLevel
                      ? () => _commit(StepSolverEngine.revealHint(state))
                      : null,
                  icon: const Icon(Icons.lightbulb_outline),
                  label: Text(
                    state.hintLevel == 0
                        ? l10n.ssHint
                        : l10n.ssHintLevel(
                            state.hintLevel,
                            StepSolverState.maxHintLevel,
                          ),
                  ),
                ),
              FilledButton(
                key: Key(
                  state.phase == StepPhase.operation ? 'ss_apply' : 'ss_check',
                ),
                onPressed: _submit,
                child: Text(
                  state.phase == StepPhase.operation
                      ? l10n.ssApply
                      : l10n.ssCheck,
                ),
              ),
            ],
          ),
          if (state.hintLevel > 0) ...[
            const SizedBox(height: 8),
            _HintPanel(task: task, state: state, separator: widget.separator),
          ],
        ],
        if (state.lastFeedback case final feedback?) ...[
          const SizedBox(height: 12),
          _FeedbackBanner(
            feedback: feedback,
            variable: variable,
            relation: task.solutionRelation.symbol,
            solution: NumberFormatting.plain(
              task.solution,
              widget.separator,
              preferDecimal: _decimal,
            ),
          ),
        ],
      ],
    );
  }
}

/// Équations déjà transformées, avec l'opération appliquée.
class _History extends StatelessWidget {
  const _History({
    required this.task,
    required this.upTo,
    required this.separator,
  });

  final StepSolverTask task;
  final int upTo;
  final DecimalSeparator separator;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        );
    final done = upTo.clamp(0, task.steps.length);
    return Column(
      key: const Key('ss_history'),
      children: [
        for (var i = 0; i < done; i++) ...[
          // Ligne validée : glisse en place une seule fois (T7.3).
          PopIn(
            key: ValueKey('ss_row_$i'),
            slide: const Offset(0, 0.3),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Math.tex(
                    task.equations[i].toTex(
                      separator,
                      preferDecimal: task.preferDecimal,
                    ),
                    textStyle: mathTextStyle(style),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '| ${task.steps[i].operation.display(separator, preferDecimal: task.preferDecimal)}',
                    style: style,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
        ],
        if (done == task.steps.length)
          PopIn(
            child: fittedMath(
              task.equations.last.toTex(
                separator,
                preferDecimal: task.preferDecimal,
              ),
              key: const Key('ss_final_equation'),
              textStyle: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
      ],
    );
  }
}

/// Bloc d'opération : opérateur choisi + nombre saisi au clavier.
class _OperationBuilder extends StatelessWidget {
  const _OperationBuilder({
    required this.state,
    required this.separator,
    required this.onOperator,
  });

  final StepSolverState state;
  final DecimalSeparator separator;
  final ValueChanged<StepOperator> onOperator;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    String label(StepOperator op) => switch (op) {
          StepOperator.add => l10n.ssOperatorAdd,
          StepOperator.subtract => l10n.ssOperatorSubtract,
          StepOperator.multiply => l10n.ssOperatorMultiply,
          StepOperator.divide => l10n.ssOperatorDivide,
        };
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.ssChooseOperation, style: theme.textTheme.bodyLarge),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          children: [
            for (final op in StepOperator.values)
              Tooltip(
                message: label(op),
                excludeFromSemantics: true,
                child: ChoiceChip(
                  key: Key('ss_op_${op.code}'),
                  label: Semantics(
                    label: label(op),
                    excludeSemantics: true,
                    child: Text(
                      op.symbol,
                      style: TextStyle(fontSize: context.omni.keypadFontSize),
                    ),
                  ),
                  selected: state.selectedOperator == op,
                  onSelected: (_) => onOperator(op),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        _Slot(
          key: const Key('ss_operation_block'),
          tex: [
            state.selectedOperator?.symbol ?? r'\square',
            NumberFormatting.entryTex(state.operand, separator),
          ].join(r'\,'),
          semantics: [
            if (state.selectedOperator case final op?) label(op),
            state.operand.display(separator),
          ].join(' '),
        ),
      ],
    );
  }
}

/// Calcul du nouveau membre de droite : `3x = ▢`.
class _ResultBuilder extends StatelessWidget {
  const _ResultBuilder({
    required this.task,
    required this.state,
    required this.separator,
    required this.onRelation,
  });

  final StepSolverTask task;
  final StepSolverState state;
  final DecimalSeparator separator;
  final ValueChanged<EquationRelation> onRelation;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final op = task.steps[state.stepIndex].operation;
    final next = StepSolverEngine.nextEquation(task, state);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.ssAppliedOperation(
            op.display(separator, preferDecimal: task.preferDecimal),
          ),
          key: const Key('ss_applied_operation'),
        ),
        const SizedBox(height: 4),
        Text(l10n.ssComputeResult),
        const SizedBox(height: 8),
        _Slot(
          key: const Key('ss_result_block'),
          tex: '${next.lhsTex(separator, preferDecimal: task.preferDecimal)}'
              ' ${(state.relation ?? EquationRelation.equal).tex} '
              '${NumberFormatting.entryTex(state.result, separator)}',
          semantics: state.result.display(separator),
        ),
        if (task.isInequality) ...[
          const SizedBox(height: 8),
          Text(l10n.ssRelationPrompt, key: const Key('ss_relation_prompt')),
          const SizedBox(height: 4),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final r in EquationRelation.inequalities)
                ChoiceChip(
                  key: Key('ss_relation_${r.name}'),
                  materialTapTargetSize: MaterialTapTargetSize.padded,
                  labelPadding: const EdgeInsets.symmetric(horizontal: 12),
                  label: Semantics(
                    label: _relationName(l10n, r),
                    excludeSemantics: true,
                    child: Text(
                      r.symbol,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  selected: state.relation == r,
                  onSelected: (_) => onRelation(r),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

String _relationName(AppLocalizations l10n, EquationRelation r) => switch (r) {
      EquationRelation.equal => '=',
      EquationRelation.less => l10n.ssRelLess,
      EquationRelation.lessOrEqual => l10n.ssRelLessOrEqual,
      EquationRelation.greater => l10n.ssRelGreater,
      EquationRelation.greaterOrEqual => l10n.ssRelGreaterOrEqual,
    };

class _Slot extends StatelessWidget {
  const _Slot({super.key, required this.tex, required this.semantics});

  final String tex;
  final String semantics;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Semantics(
        label: semantics,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: scheme.primary, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: fittedMath(
            tex,
            textStyle: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
      ),
    );
  }
}

/// Indices gradués (3 niveaux) : ceux de l'item s'ils existent dans la
/// langue de l'apprenant, sinon générés à partir de l'étape attendue.
class _HintPanel extends StatelessWidget {
  const _HintPanel({
    required this.task,
    required this.state,
    required this.separator,
  });

  final StepSolverTask task;
  final StepSolverState state;
  final DecimalSeparator separator;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final step = task.steps[state.stepIndex];
    final op = step.operation;
    final decimal = task.preferDecimal;
    final locale = AppLocale.values.firstWhere(
      (l) => l.code == Localizations.localeOf(context).languageCode,
      orElse: () => AppLocale.en,
    );

    final List<String> hints;
    if (state.phase == StepPhase.operation) {
      hints = step.hintsFor(locale) ??
          [
            l10n.ssHintOp1(task.initial.variable),
            l10n.ssHintOp2(
                op.inverse.display(separator, preferDecimal: decimal)),
            l10n.ssHintOp3(op.display(separator, preferDecimal: decimal)),
          ];
    } else {
      final before = StepSolverEngine.currentEquation(task, state).c;
      final expression = '${NumberFormatting.plain(
        before,
        separator,
        preferDecimal: decimal,
      )} ${op.display(separator, preferDecimal: decimal)}';
      final result = NumberFormatting.plain(
        op.applyTo(before),
        separator,
        preferDecimal: decimal,
      );
      hints = [
        l10n.ssHintRes1,
        l10n.ssHintRes2(expression),
        l10n.ssHintRes3(expression, result),
      ];
    }

    return Semantics(
      liveRegion: true,
      child: Card(
        key: const Key('ss_hint_panel'),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < state.hintLevel; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${i + 1}. ${hints[i]}',
                          key: Key('ss_hint_text_${i + 1}'),
                        ),
                      ),
                      SpeakButton(
                        key: Key('speak_hint_${i + 1}'),
                        text: hints[i],
                        size: 20,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeedbackBanner extends StatelessWidget {
  const _FeedbackBanner({
    required this.feedback,
    required this.variable,
    required this.relation,
    required this.solution,
  });

  final StepFeedback feedback;
  final String variable;
  final String relation;
  final String solution;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final message = switch (feedback) {
      StepFeedback.operationAccepted => l10n.ssFbOperationAccepted,
      StepFeedback.stepCompleted => l10n.ssFbStepCompleted,
      StepFeedback.solved => l10n.ssFbSolved('$variable $relation $solution'),
      StepFeedback.incomplete => l10n.ssFbIncomplete,
      StepFeedback.inverseOperation => l10n.ssFbInverse,
      StepFeedback.wrongOperand => l10n.ssFbWrongOperand,
      StepFeedback.notStrategic => l10n.ssFbNotStrategic(variable),
      StepFeedback.zeroOperand => l10n.ssFbZero,
      StepFeedback.oneSideOnly => l10n.ssFbOneSide,
      StepFeedback.divideAsSubtract => l10n.ssFbDivideAsSubtract(variable),
      StepFeedback.inequalityNotFlipped => l10n.ssFbNoFlip,
      StepFeedback.wrongRelation => l10n.ssFbWrongRelation,
      StepFeedback.wrongResult => l10n.ssFbWrongResult,
    };
    final ok = feedback.isCorrect;
    return Semantics(
      liveRegion: true,
      child: Container(
        key: const Key('ss_feedback'),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: ok ? scheme.primaryContainer : scheme.errorContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(ok ? Icons.check_circle : Icons.lightbulb_outline),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }
}
