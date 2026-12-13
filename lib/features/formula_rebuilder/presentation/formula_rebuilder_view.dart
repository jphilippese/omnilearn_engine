import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

import '../../../core/theme/omni_theme_data.dart';
import '../../../core/widgets/fitted_math.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tts/read_aloud.dart';
import '../domain/formula.dart';
import '../domain/formula_engine.dart';
import '../domain/formula_task.dart';

/// Gabarit `FORMULA_REBUILDER` : la formule s'assemble avec des tuiles
/// (haut / bas, puissance), sans aucune saisie de texte.
class FormulaRebuilderView extends StatefulWidget {
  const FormulaRebuilderView({
    super.key,
    required this.task,
    required this.onAttempt,
    this.initialState,
    this.onStateChanged,
    this.allowHints = true,
  });

  final FormulaTask task;
  final ValueChanged<FormulaAttempt> onAttempt;
  final FormulaState? initialState;
  final ValueChanged<FormulaState>? onStateChanged;

  /// `false` pendant un test (positionnement, pré-/post-test, J+7).
  final bool allowHints;

  @override
  State<FormulaRebuilderView> createState() => _FormulaRebuilderViewState();
}

class _FormulaRebuilderViewState extends State<FormulaRebuilderView> {
  late FormulaState _state = widget.initialState ?? FormulaState();

  @override
  void didUpdateWidget(FormulaRebuilderView old) {
    super.didUpdateWidget(old);
    if (old.task != widget.task) {
      _state = widget.initialState ?? FormulaState();
    }
  }

  FormulaTask get _task => widget.task;

  /// Applique [change] à l'état **courant** (pas à celui capturé lors du
  /// dernier rendu : deux appuis rapides ne s'écrasent pas).
  void _update(FormulaState Function(FormulaState) change) =>
      _commit(change(_state));

  void _commit(FormulaState next) {
    if (identical(next, _state)) return;
    setState(() => _state = next);
    widget.onStateChanged?.call(next);
  }

  void _check() {
    final t = FormulaEngine.check(_task, _state);
    _commit(t.state);
    final attempt = t.attempt;
    if (attempt != null) widget.onAttempt(attempt);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final code = Localizations.localeOf(context).languageCode;
    final task = _task;
    final state = _state;
    final target = task.variable(task.target);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          task.kind == FormulaTaskKind.isolate
              ? l10n.fxPromptIsolate(task.target)
              : l10n.fxPromptRebuild(task.target, target.nameFor(code)),
          style: theme.textTheme.titleMedium,
        ),
        if (task.given case final given?) ...[
          const SizedBox(height: 8),
          Text(l10n.fxGiven),
          Center(
            child: fittedMath(
              '${task.texOf(given.target)} = '
              '${given.expression.toTex(task.texOf)}',
              key: const Key('fx_given'),
              textStyle: theme.textTheme.titleLarge,
            ),
          ),
        ],
        const SizedBox(height: 12),
        Center(
          child: Semantics(
            label: '${task.target} = ${state.expression.toPlain()}',
            child: fittedMath(
              '${target.texSymbol} = ${state.expression.toTex(task.texOf)}',
              key: const Key('fx_preview'),
              textStyle: theme.textTheme.headlineSmall,
            ),
          ),
        ),
        const SizedBox(height: 12),
        for (final side in FormulaSide.values)
          _SideRow(
            side: side,
            terms: state.side(side),
            label: side == FormulaSide.top ? l10n.fxTop : l10n.fxBottom,
            enabled: !state.done,
            onPower: (i) =>
                _update((s) => FormulaEngine.cyclePower(task, s, side, i)),
            onMove: (i) => _update((s) => FormulaEngine.move(s, side, i)),
            onRemove: (i) => _update((s) => FormulaEngine.remove(s, side, i)),
          ),
        if (!state.done) ...[
          const SizedBox(height: 8),
          Text(l10n.fxTiles, style: theme.textTheme.labelLarge),
          // Cartes de même largeur (colonnes égales), flèches alignées à
          // droite de chaque carte (TP.7).
          LayoutBuilder(
            builder: (context, constraints) {
              const gap = 8.0;
              final columns =
                  ((constraints.maxWidth + gap) / (_Tile.minWidth + gap))
                      .floor()
                      .clamp(1, 3);
              final width =
                  (constraints.maxWidth - gap * (columns - 1)) / columns;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (final v in task.tiles)
                    if (!state.isPlaced(v.symbol))
                      SizedBox(
                        width: width,
                        child: _Tile(
                          variable: v,
                          languageCode: code,
                          onTop: () => _update(
                            (s) => FormulaEngine.add(
                                task, s, v.symbol, FormulaSide.top),
                          ),
                          onBottom: () => _update(
                            (s) => FormulaEngine.add(
                                task, s, v.symbol, FormulaSide.bottom),
                          ),
                        ),
                      ),
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              if (widget.allowHints)
                OutlinedButton.icon(
                  key: const Key('fx_hint'),
                  onPressed: state.hintLevel < FormulaState.maxHintLevel
                      ? () => _update(FormulaEngine.revealHint)
                      : null,
                  icon: const Icon(Icons.lightbulb_outline),
                  label: Text(
                    state.hintLevel == 0
                        ? l10n.ssHint
                        : l10n.ssHintLevel(
                            state.hintLevel,
                            FormulaState.maxHintLevel,
                          ),
                  ),
                ),
              FilledButton(
                key: const Key('fx_check'),
                onPressed: _check,
                child: Text(l10n.fxCheck),
              ),
            ],
          ),
          if (state.hintLevel > 0)
            _HintPanel(task: task, level: state.hintLevel),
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
                    FormulaFeedback.empty => l10n.fxEmpty,
                    FormulaFeedback.inverted => l10n.fxInverted,
                    FormulaFeedback.missingVariable => l10n.fxMissing,
                    FormulaFeedback.extraVariable => l10n.fxExtra,
                    FormulaFeedback.wrongPlacement => l10n.fxWrongPlacement,
                    FormulaFeedback.correct =>
                      l10n.fxCorrect(task.expectedPlain),
                  },
                  key: const Key('fx_feedback'),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _SideRow extends StatelessWidget {
  const _SideRow({
    required this.side,
    required this.terms,
    required this.label,
    required this.enabled,
    required this.onPower,
    required this.onMove,
    required this.onRemove,
  });

  final FormulaSide side;
  final List<FormulaTerm> terms;
  final String label;
  final bool enabled;
  final ValueChanged<int> onPower;
  final ValueChanged<int> onMove;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: theme.colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.labelLarge),
              if (terms.isEmpty)
                Text(l10n.fxEmptySide, style: theme.textTheme.bodySmall)
              else
                Wrap(
                  spacing: 8,
                  children: [
                    for (final (i, t) in terms.indexed)
                      _PlacedTerm(
                        key: Key('fx_${side.name}_$i'),
                        term: t,
                        sideKey: side.name,
                        index: i,
                        enabled: enabled,
                        onPower: () => onPower(i),
                        onMove: () => onMove(i),
                        onRemove: () => onRemove(i),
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

/// Tuile posée : symbole et commandes de 48 dp (puissance, côté, retrait).
class _PlacedTerm extends StatelessWidget {
  const _PlacedTerm({
    super.key,
    required this.term,
    required this.sideKey,
    required this.index,
    required this.enabled,
    required this.onPower,
    required this.onMove,
    required this.onRemove,
  });

  final FormulaTerm term;
  final String sideKey;
  final int index;
  final bool enabled;
  final VoidCallback onPower;
  final VoidCallback onMove;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final label =
        term.power == 1 ? term.symbol : '${term.symbol}^${term.power}';
    return Card(
      color: theme.colorScheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              label: label,
              excludeSemantics: true,
              child: Math.tex(
                term.power == 1
                    ? term.symbol
                    : '{${term.symbol}}^{${term.power}}',
                textStyle: mathTextStyle(theme.textTheme.titleLarge),
              ),
            ),
            if (enabled) ...[
              IconButton(
                key: Key('fx_power_${sideKey}_$index'),
                tooltip: l10n.fxPower,
                icon: const Icon(Icons.superscript),
                onPressed: onPower,
              ),
              IconButton(
                key: Key('fx_move_${sideKey}_$index'),
                tooltip: l10n.fxMove,
                icon: const Icon(Icons.swap_vert),
                onPressed: onMove,
              ),
              IconButton(
                key: Key('fx_remove_${sideKey}_$index'),
                tooltip: l10n.fxRemove,
                icon: const Icon(Icons.close),
                onPressed: onRemove,
              ),
            ] else
              const SizedBox(width: 12),
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.variable,
    required this.languageCode,
    required this.onTop,
    required this.onBottom,
  });

  final FormulaVariable variable;
  final String languageCode;
  final VoidCallback onTop;
  final VoidCallback onBottom;

  /// Largeur minimale d'une carte avant de passer à moins de colonnes.
  static const minWidth = 220.0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final unit = variable.unit;
    final name = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(variable.symbol, style: theme.textTheme.titleLarge),
        Text(
          unit == null
              ? variable.nameFor(languageCode)
              : '${variable.nameFor(languageCode)} ($unit)',
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
    final arrows = [
      _ArrowButton(
        key: Key('fx_top_${variable.symbol}'),
        icon: Icons.arrow_upward,
        label: l10n.fxTopShort,
        description: l10n.fxAddTop(variable.symbol),
        onPressed: onTop,
      ),
      _ArrowButton(
        key: Key('fx_bottom_${variable.symbol}'),
        icon: Icons.arrow_downward,
        label: l10n.fxBottomShort,
        description: l10n.fxAddBottom(variable.symbol),
        onPressed: onBottom,
      ),
    ];
    // Texte agrandi : les flèches passent sous le nom, toujours alignées
    // au bord droit de la carte.
    final stacked = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    return Card(
      key: Key('fx_tile_${variable.symbol}'),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 4, 4),
        child: stacked
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  name,
                  Row(
                    children: [
                      for (final arrow in arrows) Expanded(child: arrow),
                    ],
                  ),
                ],
              )
            : Row(
                children: [
                  // Le nom passe à la ligne plutôt que de déborder.
                  Expanded(child: name),
                  ...arrows,
                ],
              ),
      ),
    );
  }
}

/// Flèche avec libellé visible (« En haut ») ; l'infobulle et le lecteur
/// d'écran donnent la phrase complète (« Mettre ρ en haut »). TP.7.
class _ArrowButton extends StatelessWidget {
  const _ArrowButton({
    super.key,
    required this.icon,
    required this.label,
    required this.description,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final String description;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Tooltip(
      message: description,
      excludeFromSemantics: true,
      child: Semantics(
        button: true,
        label: description,
        excludeSemantics: true,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(8),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 56, minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: theme.colorScheme.primary),
                  Text(
                    label,
                    style: theme.textTheme.labelSmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Indices gradués générés à partir de la formule attendue.
class _HintPanel extends StatelessWidget {
  const _HintPanel({required this.task, required this.level});

  final FormulaTask task;
  final int level;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final top = task.expected.numerator.isEmpty
        ? '1'
        : FormulaExpression(numerator: task.expected.numerator).toPlain();
    final hints = [
      l10n.fxHint1(task.target),
      l10n.fxHint2(top),
      l10n.fxHint3(task.expectedPlain),
    ];
    return Semantics(
      liveRegion: true,
      child: Card(
        key: const Key('fx_hint_panel'),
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
                        key: Key('fx_hint_text_${i + 1}'),
                      ),
                    ),
                    SpeakButton(
                      key: Key('speak_fx_hint_${i + 1}'),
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
