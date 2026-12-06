import 'package:flutter/material.dart';

import '../../../core/database/enums.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/math_keypad.dart';
import '../domain/da_engine.dart';
import '../domain/da_task.dart';
import 'unit_strike_painter.dart';

/// Gabarit `DIMENSIONAL_ANALYSIS_BUILDER` (FR-4) : l'apprenant fait glisser
/// des facteurs de conversion dans la chaîne, les retourne au besoin ; les
/// unités identiques au numérateur et au dénominateur sont rayées
/// automatiquement. Il calcule ensuite la valeur au clavier structuré.
class DaBuilderView extends StatefulWidget {
  const DaBuilderView({
    super.key,
    required this.task,
    required this.separator,
    required this.onAttempt,
    this.initialState,
    this.onStateChanged,
  });

  final DaTask task;
  final DecimalSeparator separator;
  final ValueChanged<DaAttempt> onAttempt;
  final DaState? initialState;

  /// Appelé après chaque action validée (pose, retournement, vérification).
  final ValueChanged<DaState>? onStateChanged;

  @override
  State<DaBuilderView> createState() => _DaBuilderViewState();
}

class _DaBuilderViewState extends State<DaBuilderView> {
  late DaState _state = widget.initialState ?? const DaState();

  @override
  void didUpdateWidget(DaBuilderView old) {
    super.didUpdateWidget(old);
    if (old.task != widget.task) {
      _state = widget.initialState ?? const DaState();
    }
  }

  void _apply(DaTransition t) {
    setState(() => _state = t.state);
    widget.onStateChanged?.call(t.state);
    if (t.attempt case final attempt?) widget.onAttempt(attempt);
  }

  void _commit(DaState next) {
    setState(() => _state = next);
    widget.onStateChanged?.call(next);
  }

  String _units(List<String> units, List<String> per) {
    final top = units.isEmpty ? '1' : units.join('·');
    return per.isEmpty ? top : '$top/${per.join('·')}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final task = widget.task;
    final state = _state;
    final analysis = DaEngine.analyze(task, state.chain);
    final sep = widget.separator;
    final building = state.phase == DaPhase.build;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.daPrompt(
            '${_value(task.start.text, sep)} '
            '${_units(task.start.units, task.startPer)}',
            _units(task.targetUnits, task.targetPer),
          ),
          key: const Key('da_prompt'),
          style: theme.textTheme.titleMedium,
        ),
        if (task.sigFigs case final n?)
          Text(l10n.daSigFigsRequired(n), style: theme.textTheme.bodySmall),
        const SizedBox(height: 12),
        DragTarget<String>(
          key: const Key('da_chain'),
          onWillAcceptWithDetails: (d) => building,
          onAcceptWithDetails: (d) =>
              _apply(DaEngine.place(task, state, d.data)),
          builder: (context, candidates, rejected) => Container(
            padding: const EdgeInsets.all(8),
            constraints: const BoxConstraints(minHeight: 110),
            decoration: BoxDecoration(
              color: candidates.isNotEmpty
                  ? theme.colorScheme.primaryContainer
                  : theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FactorCard(
                    key: const Key('da_start'),
                    slot: -1,
                    top: (task.start.text, task.start.units),
                    bottom: task.startPer.isEmpty ? null : ('1', task.startPer),
                    separator: sep,
                    struck: analysis.struck,
                  ),
                  for (final (slot, placed) in state.chain.indexed) ...[
                    const _Operator('×'),
                    _placedCard(slot, placed, analysis, building),
                  ],
                  if (state.chain.isEmpty && building)
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        l10n.daDropHere,
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  const _Operator('='),
                  Text(
                    state.phase == DaPhase.build
                        ? '?'
                        : '${state.answer.isEmpty ? '▢' : state.answer.display(sep)} '
                            '${_units(task.targetUnits, task.targetPer)}',
                    key: const Key('da_result'),
                    style: theme.textTheme.titleLarge,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.daRemainingUnits(
            _units(analysis.remainingUnits, analysis.remainingPer),
          ),
          key: const Key('da_remaining'),
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        if (building) ...[
          Text(l10n.daTray, style: theme.textTheme.labelLarge),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final f in DaEngine.available(task, state))
                Draggable<String>(
                  key: Key('da_tray_${f.id}'),
                  data: f.id,
                  feedback: Material(
                    elevation: 6,
                    borderRadius: BorderRadius.circular(12),
                    child: _FactorCard(
                      slot: null,
                      top: (f.top.text, f.top.units),
                      bottom: (f.bottom.text, f.bottom.units),
                      separator: sep,
                    ),
                  ),
                  childWhenDragging: Opacity(
                    opacity: 0.3,
                    child: _FactorCard(
                      slot: null,
                      top: (f.top.text, f.top.units),
                      bottom: (f.bottom.text, f.bottom.units),
                      separator: sep,
                    ),
                  ),
                  child: Semantics(
                    button: true,
                    hint: l10n.daTapToAdd,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      // Alternative accessible au glisser-déposer.
                      onTap: state.chain.length < task.maxFactors
                          ? () => _apply(DaEngine.place(task, state, f.id))
                          : null,
                      child: _FactorCard(
                        slot: null,
                        top: (f.top.text, f.top.units),
                        bottom: (f.bottom.text, f.bottom.units),
                        separator: sep,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Center(
            child: FilledButton(
              key: const Key('da_check_chain'),
              onPressed: () => _apply(DaEngine.checkChain(task, state)),
              child: Text(l10n.daCheckUnits),
            ),
          ),
        ],
        if (state.phase == DaPhase.compute) ...[
          Text(l10n.daComputeValue, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 8),
          MathKeypad(
            entry: state.answer,
            separator: sep,
            allowNegative: false,
            allowFraction: false,
            onChanged: (e) =>
                setState(() => _state = DaEngine.editAnswer(state, e)),
          ),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            children: [
              OutlinedButton(
                key: const Key('da_back'),
                onPressed: () => _commit(DaEngine.backToBuild(state)),
                child: Text(l10n.daEditChain),
              ),
              FilledButton(
                key: const Key('da_check_value'),
                onPressed: () => _apply(DaEngine.submitAnswer(task, state)),
                child: Text(l10n.ssCheck),
              ),
            ],
          ),
        ],
        if (state.lastFeedback case final feedback?) ...[
          const SizedBox(height: 12),
          _FeedbackBanner(
            feedback: feedback,
            sigFigs: task.sigFigs,
            target: _units(task.targetUnits, task.targetPer),
          ),
        ],
      ],
    );
  }

  Widget _placedCard(
    int slot,
    PlacedFactor placed,
    DaAnalysis analysis,
    bool building,
  ) {
    final l10n = context.l10n;
    final (top, bottom) = DaEngine.orient(widget.task, placed);
    final inverted = analysis.invertedSlots.contains(slot);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _FactorCard(
          key: Key('da_slot_$slot'),
          slot: slot,
          top: (top.text, top.units),
          bottom: (bottom.text, bottom.units),
          separator: widget.separator,
          struck: analysis.struck,
          highlightError: inverted,
        ),
        if (building)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                key: Key('da_flip_$slot'),
                tooltip: l10n.daFlip,
                onPressed: () =>
                    _apply(DaEngine.flip(widget.task, _state, slot)),
                icon: const Icon(Icons.swap_vert),
              ),
              IconButton(
                key: Key('da_remove_$slot'),
                tooltip: l10n.daRemove,
                onPressed: () => _commit(DaEngine.remove(_state, slot)),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
      ],
    );
  }

  static String _value(String text, DecimalSeparator sep) =>
      text.replaceAll('.', sep.code);
}

class _Operator extends StatelessWidget {
  const _Operator(this.symbol);

  final String symbol;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Text(symbol, style: Theme.of(context).textTheme.titleLarge),
      );
}

/// Carte fraction `valeur unités / valeur unités` ; chaque unité est rayée
/// si elle figure dans [struck].
class _FactorCard extends StatelessWidget {
  const _FactorCard({
    super.key,
    required this.slot,
    required this.top,
    required this.bottom,
    required this.separator,
    this.struck = const {},
    this.highlightError = false,
  });

  /// Position dans la chaîne (-1 = départ, null = plateau).
  final int? slot;
  final (String, List<String>) top;
  final (String, List<String>)? bottom;
  final DecimalSeparator separator;
  final Set<UnitRef> struck;
  final bool highlightError;

  Widget _line(BuildContext context, (String, List<String>) part, bool num) {
    final style = Theme.of(context).textTheme.titleMedium;
    final (text, units) = part;
    // Réduite plutôt que de déborder (texte agrandi, unités longues).
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text.replaceAll('.', separator.code), style: style),
          const SizedBox(width: 4),
          for (final (i, unit) in units.indexed)
            StrikableUnit(
              key: slot == null
                  ? null
                  : Key('da_unit_${slot}_${num ? 'n' : 'd'}_$i'),
              unit: unit,
              style: style,
              struck: slot != null &&
                  struck.contains((slot: slot!, numerator: num, index: i)),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border.all(
          color: highlightError ? scheme.error : scheme.outline,
          width: highlightError ? 3 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _line(context, top, true),
          if (bottom case final b?) ...[
            SizedBox(
              width: 80,
              child: Divider(thickness: 2, color: scheme.onSurface),
            ),
            _line(context, b, false),
          ],
        ],
      ),
    );
  }
}

class _FeedbackBanner extends StatelessWidget {
  const _FeedbackBanner({
    required this.feedback,
    required this.sigFigs,
    required this.target,
  });

  final DaFeedback feedback;
  final int? sigFigs;
  final String target;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final message = switch (feedback) {
      DaFeedback.invertedFactor => l10n.daFbInverted,
      DaFeedback.unrelatedFactor => l10n.daFbUnrelated,
      DaFeedback.emptyChain => l10n.daFbEmpty,
      DaFeedback.unitsMismatch => l10n.daFbUnitsMismatch(target),
      DaFeedback.unitsOk => l10n.daFbUnitsOk,
      DaFeedback.incomplete => l10n.ssFbIncomplete,
      DaFeedback.wrongValue => l10n.daFbWrongValue,
      DaFeedback.wrongSigFigs => l10n.daFbWrongSigFigs(sigFigs ?? 0),
      DaFeedback.correct => l10n.daFbCorrect,
    };
    final ok = feedback.isCorrect;
    return Semantics(
      liveRegion: true,
      child: Container(
        key: const Key('da_feedback'),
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
