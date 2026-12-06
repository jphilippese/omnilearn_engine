import 'package:flutter/material.dart';

import '../../../core/theme/omni_theme.dart';
import '../../../core/theme/omni_feedback.dart';
import '../../../core/theme/omni_theme_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tts/read_aloud.dart';
import '../domain/balance_engine.dart';
import '../domain/balance_task.dart';
import '../domain/chemical_formula.dart';
import 'balance_painter.dart';

/// Gabarit `DYNAMIC_BALANCER` : coefficients ajustés par `+` / `−`,
/// décompte des atomes et balance mis à jour en direct.
class BalancerView extends StatefulWidget {
  const BalancerView({
    super.key,
    required this.task,
    required this.onAttempt,
    this.initialState,
    this.onStateChanged,
    this.allowHints = true,
  });

  final BalanceTask task;
  final ValueChanged<BalanceAttempt> onAttempt;
  final BalanceState? initialState;
  final ValueChanged<BalanceState>? onStateChanged;

  /// `false` pendant un test (positionnement, pré-/post-test, J+7).
  final bool allowHints;

  @override
  State<BalancerView> createState() => _BalancerViewState();
}

class _BalancerViewState extends State<BalancerView> {
  late BalanceState _state =
      widget.initialState ?? BalanceState.initial(widget.task);

  @override
  void didUpdateWidget(BalancerView old) {
    super.didUpdateWidget(old);
    if (old.task != widget.task) {
      _state = widget.initialState ?? BalanceState.initial(widget.task);
    }
  }

  BalanceTask get _task => widget.task;

  bool _balanced(BalanceState s) =>
      _task.count(s.coefficients).values.every((c) => c.$1 == c.$2);

  void _update(BalanceState Function(BalanceState) change) {
    final next = change(_state);
    if (identical(next, _state)) return;
    // La balance vient de s'équilibrer : confirmation haptique légère.
    if (!_balanced(_state) && _balanced(next)) OmniHaptics.success();
    setState(() => _state = next);
    widget.onStateChanged?.call(next);
  }

  void _apply(({BalanceState state, BalanceAttempt? attempt}) t) {
    _update((_) => t.state);
    final attempt = t.attempt;
    if (attempt != null) widget.onAttempt(attempt);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final task = _task;
    final state = _state;
    final counts = task.count(state.coefficients);
    final balanced = counts.values.every((c) => c.$1 == c.$2);
    final leftTotal = counts.values.fold(0, (a, c) => a + c.$1);
    final rightTotal = counts.values.fold(0, (a, c) => a + c.$2);

    Widget species(int index, ChemicalFormula f) => _SpeciesCard(
          index: index,
          formula: f,
          coefficient: state.coefficients[index],
          enabled: !state.done,
          canDecrease: state.coefficients[index] > 1,
          canIncrease: state.coefficients[index] < task.maxCoefficient,
          onAdjust: (d) =>
              _update((s) => BalanceEngine.adjust(task, s, index, d)),
          onSubscript: (part) =>
              _apply(BalanceEngine.touchSubscript(_state, index, part)),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.dbPrompt, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 4,
          runSpacing: 8,
          children: [
            for (final (i, f) in task.reactants.indexed) ...[
              if (i > 0) const _Sign('+'),
              species(i, f),
            ],
            const _Sign('→'),
            for (final (i, f) in task.products.indexed) ...[
              if (i > 0) const _Sign('+'),
              species(task.reactants.length + i, f),
            ],
          ],
        ),
        const SizedBox(height: 12),
        Semantics(
          label: balanced ? l10n.dbBalanceLevel : l10n.dbBalanceTilted,
          excludeSemantics: true,
          child: SizedBox(
            height: 140,
            // Le fléau bascule en douceur vers sa nouvelle position (T7.3).
            child: TweenAnimationBuilder<double>(
              tween: Tween(
                end: BalancePainter.tiltFor(leftTotal, rightTotal, balanced),
              ),
              duration: OmniMotion.of(context, OmniMotion.emphasis),
              curve: OmniMotion.curve,
              builder: (context, angle, _) => CustomPaint(
                key: const Key('db_balance'),
                size: Size.infinite,
                painter: BalancePainter(
                  left: leftTotal,
                  right: rightTotal,
                  balanced: balanced,
                  angle: angle,
                  color: theme.colorScheme.error,
                  okColor: context.palette.success,
                ),
              ),
            ),
          ),
        ),
        Text(l10n.dbAtomCount, style: theme.textTheme.labelLarge),
        Table(
          key: const Key('db_counts'),
          columnWidths: const {0: FlexColumnWidth(2)},
          children: [
            TableRow(
              children: [
                const SizedBox.shrink(),
                Text(l10n.dbLeft, textAlign: TextAlign.center),
                Text(l10n.dbRight, textAlign: TextAlign.center),
              ],
            ),
            for (final e in counts.entries)
              TableRow(
                key: ValueKey('db_count_${e.key}'),
                decoration: BoxDecoration(
                  color: e.value.$1 == e.value.$2
                      ? context.palette.successContainer
                      : theme.colorScheme.errorContainer,
                ),
                children: [
                  Semantics(
                    label: l10n.dbElementRow(e.key, e.value.$1, e.value.$2),
                    excludeSemantics: true,
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Row(
                        children: [
                          Icon(
                            e.value.$1 == e.value.$2
                                ? Icons.check_circle_outline
                                : Icons.error_outline,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(e.key, style: theme.textTheme.titleMedium),
                        ],
                      ),
                    ),
                  ),
                  ExcludeSemantics(
                    child: Text(
                      '${e.value.$1}',
                      key: Key('db_left_${e.key}'),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  ExcludeSemantics(
                    child: Text(
                      '${e.value.$2}',
                      key: Key('db_right_${e.key}'),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
          ],
        ),
        if (!state.done) ...[
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              if (widget.allowHints)
                OutlinedButton.icon(
                  key: const Key('db_hint'),
                  onPressed: state.hintLevel < BalanceState.maxHintLevel
                      ? () => _update(BalanceEngine.revealHint)
                      : null,
                  icon: const Icon(Icons.lightbulb_outline),
                  label: Text(
                    state.hintLevel == 0
                        ? l10n.ssHint
                        : l10n.ssHintLevel(
                            state.hintLevel,
                            BalanceState.maxHintLevel,
                          ),
                  ),
                ),
              FilledButton(
                key: const Key('db_check'),
                onPressed: () => _apply(BalanceEngine.check(task, _state)),
                child: Text(l10n.dbCheck),
              ),
            ],
          ),
          if (state.hintLevel > 0)
            _HintPanel(task: task, state: state, level: state.hintLevel),
        ],
        if (state.lastFeedback case final feedback?) ...[
          const SizedBox(height: 12),
          Semantics(
            liveRegion: true,
            child: Card(
              color: feedback.isCorrect
                  ? context.palette.successContainer
                  : theme.colorScheme.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  switch (feedback) {
                    BalanceFeedback.unbalanced => l10n.dbUnbalanced,
                    BalanceFeedback.notLowest => l10n.dbNotLowest,
                    BalanceFeedback.changeSubscript => l10n.dbChangeSubscript,
                    BalanceFeedback.correct =>
                      l10n.dbCorrect(task.plain(state.coefficients)),
                  },
                  key: const Key('db_feedback'),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Sign extends StatelessWidget {
  const _Sign(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Text(text, style: Theme.of(context).textTheme.headlineSmall),
      );
}

/// Espèce chimique : coefficient réglable et formule dont les indices sont
/// touchables (pour expliquer qu'on ne les modifie pas).
class _SpeciesCard extends StatelessWidget {
  const _SpeciesCard({
    required this.index,
    required this.formula,
    required this.coefficient,
    required this.enabled,
    required this.canDecrease,
    required this.canIncrease,
    required this.onAdjust,
    required this.onSubscript,
  });

  final int index;
  final ChemicalFormula formula;
  final int coefficient;
  final bool enabled;
  final bool canDecrease;
  final bool canIncrease;
  final ValueChanged<int> onAdjust;
  final ValueChanged<int> onSubscript;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final big = theme.textTheme.headlineSmall;
    final small = theme.textTheme.titleSmall;
    return Card(
      key: Key('db_species_$index'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              key: Key('db_plus_$index'),
              tooltip: l10n.dbIncrease(formula.source),
              icon: const Icon(Icons.add_circle_outline),
              onPressed: enabled && canIncrease ? () => onAdjust(1) : null,
            ),
            // Réduite plutôt que de déborder (texte agrandi, Ca(OH)2…).
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$coefficient',
                    key: Key('db_coef_$index'),
                    style: big?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 6),
                  for (final (p, part) in formula.parts.indexed) ...[
                    Text(part.text, style: big),
                    if (part.subscript case final n?)
                      Semantics(
                        button: true,
                        label: l10n.dbSubscriptLabel(n, formula.source),
                        excludeSemantics: true,
                        child: InkWell(
                          key: Key('db_sub_${index}_$p'),
                          onTap: enabled ? () => onSubscript(p) : null,
                          borderRadius: BorderRadius.circular(6),
                          child: ConstrainedBox(
                            // Cible tactile de 48 dp de haut (confort).
                            constraints: const BoxConstraints(
                              minWidth: 24,
                              minHeight: 48,
                            ),
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              widthFactor: 1,
                              heightFactor: 1,
                              child: Text('$n', style: small),
                            ),
                          ),
                        ),
                      ),
                  ],
                ],
              ),
            ),
            IconButton(
              key: Key('db_minus_$index'),
              tooltip: l10n.dbDecrease(formula.source),
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: enabled && canDecrease ? () => onAdjust(-1) : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _HintPanel extends StatelessWidget {
  const _HintPanel({
    required this.task,
    required this.state,
    required this.level,
  });

  final BalanceTask task;
  final BalanceState state;
  final int level;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final element = BalanceEngine.firstUnbalanced(task, state.coefficients);
    final count =
        element == null ? null : task.count(state.coefficients)[element];
    final hints = [
      l10n.dbHint1,
      element == null || count == null
          ? l10n.dbHint2Done
          : l10n.dbHint2(element, count.$1, count.$2),
      l10n.dbHint3(task.solution.join(', ')),
    ];
    return Semantics(
      liveRegion: true,
      child: Card(
        key: const Key('db_hint_panel'),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < level; i++)
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${i + 1}. ${hints[i]}',
                        key: Key('db_hint_text_${i + 1}'),
                      ),
                    ),
                    SpeakButton(
                      key: Key('speak_db_hint_${i + 1}'),
                      text: hints[i],
                      size: 20,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
