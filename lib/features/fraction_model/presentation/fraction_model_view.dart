import 'package:flutter/material.dart';

import '../../../core/widgets/fitted_math.dart';
import '../../../core/l10n/l10n.dart';
import '../domain/fraction.dart';
import '../domain/fraction_model_evaluator.dart';
import '../domain/fraction_model_state.dart';
import '../domain/fraction_model_task.dart';
import 'fraction_model_painter.dart';

/// Gabarit `FRACTION_MODEL` (FR-3) : l'apprenant découpe une forme en parts
/// égales, colorie des parts et peut superposer le modèle de référence.
/// Aucune saisie de texte : uniquement des boutons et des touchers.
class FractionModelView extends StatefulWidget {
  const FractionModelView({
    super.key,
    required this.task,
    required this.onSubmitted,
    this.initialState,
    this.onStateChanged,
  });

  final FractionModelTask task;

  /// Appelé à chaque vérification (une ligne `attempt_events` par appel).
  final ValueChanged<FractionModelResult> onSubmitted;

  /// État restauré depuis `active_session_snapshots`.
  final FractionModelState? initialState;

  /// Appelé à chaque modification du modèle, pour la sauvegarde automatique.
  final ValueChanged<FractionModelState>? onStateChanged;

  @override
  State<FractionModelView> createState() => _FractionModelViewState();
}

class _FractionModelViewState extends State<FractionModelView> {
  late FractionModelState _model =
      widget.initialState ?? const FractionModelState();
  bool _overlay = false;
  FractionModelResult? _result;

  @override
  void didUpdateWidget(FractionModelView old) {
    super.didUpdateWidget(old);
    if (old.task != widget.task) {
      _model = widget.initialState ?? const FractionModelState();
      _overlay = false;
      _result = null;
    }
  }

  FractionOverlay? get _overlaySpec => switch (widget.task) {
        EquivalentTask(:final given) => FractionOverlay.of(given),
        AddTask(operands: (final a, final b)) =>
          FractionOverlay.sequence([a, b]),
        RepresentTask() => null,
      };

  void _update(FractionModelState next) {
    setState(() {
      _model = next;
      _result = null;
    });
    widget.onStateChanged?.call(next);
  }

  void _check() {
    final result =
        FractionModelEvaluator.evaluate(widget.task, _model.fraction);
    setState(() => _result = result);
    widget.onSubmitted(result);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final task = widget.task;
    final overlaySpec = _overlaySpec;

    final prompt = switch (task) {
      RepresentTask() => l10n.fmPromptRepresent,
      EquivalentTask(targetDenominator: final int parts) =>
        l10n.fmPromptEquivalentParts(parts),
      EquivalentTask() => l10n.fmPromptEquivalent,
      AddTask() => l10n.fmPromptAdd,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(prompt, style: theme.textTheme.titleMedium),
        const SizedBox(height: 12),
        Center(
          // Réduite à la largeur de l'écran quand le texte est agrandi.
          child: fittedMath(
            _formula(task),
            key: const Key('fm_formula'),
            textStyle: theme.textTheme.headlineSmall,
          ),
        ),
        const SizedBox(height: 12),
        for (final (i, reference) in task.referenceModels.indexed) ...[
          _ModelCanvas(
            key: Key('fm_reference_$i'),
            shape: task.shape,
            model: FractionModelState.of(reference),
            fillColor: scheme.secondaryContainer,
            lineColor: scheme.outline,
          ),
          const SizedBox(height: 8),
        ],
        _ModelCanvas(
          key: const Key('fm_answer'),
          shape: task.shape,
          model: _model,
          fillColor: scheme.primary.withValues(alpha: 0.55),
          lineColor: scheme.onSurface,
          overlay: _overlay ? overlaySpec : null,
          overlayColor: scheme.tertiary,
          onTapPart: (i) => _update(_model.toggle(i)),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.filledTonal(
              key: const Key('fm_fewer_parts'),
              tooltip: l10n.fmFewerParts,
              onPressed: _model.canSplitLess
                  ? () => _update(_model.split(_model.parts - 1))
                  : null,
              icon: const Icon(Icons.remove),
            ),
            Flexible(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  l10n.fmParts(_model.parts),
                  key: const Key('fm_parts_label'),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium,
                ),
              ),
            ),
            IconButton.filledTonal(
              key: const Key('fm_more_parts'),
              tooltip: l10n.fmMoreParts,
              onPressed: _model.canSplitMore
                  ? () => _update(_model.split(_model.parts + 1))
                  : null,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
        // Colorier sans toucher le dessin (lecteur d'écran, motricité fine).
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.outlined(
              key: const Key('fm_shade_less'),
              tooltip: l10n.fmShadeLess,
              onPressed: _model.canShadeLess
                  ? () => _update(_model.shadeOneLess())
                  : null,
              icon: const Icon(Icons.format_color_reset_outlined),
            ),
            Flexible(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  l10n.fmShaded(_model.shaded.length),
                  key: const Key('fm_shaded_label'),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            IconButton.outlined(
              key: const Key('fm_shade_more'),
              tooltip: l10n.fmShadeMore,
              onPressed: _model.canShadeMore
                  ? () => _update(_model.shadeOneMore())
                  : null,
              icon: const Icon(Icons.format_color_fill),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            if (overlaySpec != null)
              FilterChip(
                key: const Key('fm_overlay'),
                label: Text(l10n.fmOverlay),
                selected: _overlay,
                onSelected: (v) => setState(() => _overlay = v),
              ),
            OutlinedButton(
              key: const Key('fm_clear'),
              onPressed: _model.shaded.isEmpty
                  ? null
                  : () => _update(_model.cleared()),
              child: Text(l10n.fmClear),
            ),
            FilledButton(
              key: const Key('fm_check'),
              onPressed: _check,
              child: Text(l10n.fmCheck),
            ),
          ],
        ),
        if (_result case final result?) ...[
          const SizedBox(height: 12),
          _FeedbackBanner(task: task, result: result),
        ],
      ],
    );
  }

  static String _tex(Fraction f) => '\\frac{${f.numerator}}{${f.denominator}}';

  static String _formula(FractionModelTask task) => switch (task) {
        RepresentTask(:final target) => _tex(target),
        EquivalentTask(:final given, targetDenominator: final int den) =>
          '${_tex(given)} = \\frac{?}{$den}',
        EquivalentTask(:final given) => '${_tex(given)} = \\frac{?}{?}',
        AddTask(operands: (final a, final b)) =>
          '${_tex(a)} + ${_tex(b)} = \\,?',
      };
}

class _ModelCanvas extends StatelessWidget {
  const _ModelCanvas({
    super.key,
    required this.shape,
    required this.model,
    required this.fillColor,
    required this.lineColor,
    this.overlay,
    this.overlayColor,
    this.onTapPart,
  });

  final FractionShape shape;
  final FractionModelState model;
  final Color fillColor;
  final Color lineColor;
  final FractionOverlay? overlay;
  final Color? overlayColor;
  final ValueChanged<int>? onTapPart;

  @override
  Widget build(BuildContext context) {
    final size = switch (shape) {
      FractionShape.bar => const Size(double.infinity, 64),
      FractionShape.circle => const Size(160, 160),
    };
    final canvas = LayoutBuilder(
      builder: (context, constraints) {
        final paintSize = Size(
          size.width.isFinite ? size.width : constraints.maxWidth,
          size.height,
        );
        final onTapPart = this.onTapPart;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: onTapPart == null
              ? null
              : (details) {
                  final index = FractionModelPainter.partIndexAt(
                    shape,
                    model.parts,
                    paintSize,
                    details.localPosition,
                  );
                  if (index != null) onTapPart(index);
                },
          child: CustomPaint(
            size: paintSize,
            painter: FractionModelPainter(
              shape: shape,
              model: model,
              fillColor: fillColor,
              lineColor: lineColor,
              overlay: overlay,
              overlayColor: overlayColor,
            ),
          ),
        );
      },
    );
    return Semantics(
      label: context.l10n.fmModelSemantics(model.shaded.length, model.parts),
      child: Center(
        child: SizedBox(
          width: size.width,
          height: size.height,
          child: canvas,
        ),
      ),
    );
  }
}

class _FeedbackBanner extends StatelessWidget {
  const _FeedbackBanner({required this.task, required this.result});

  final FractionModelTask task;
  final FractionModelResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final message = switch (result.feedback) {
      FractionFeedback.correct => l10n.fmCorrect,
      FractionFeedback.empty => l10n.fmEmpty,
      FractionFeedback.wrongDenominator => l10n.fmWrongDenominator(
          switch (task) {
            EquivalentTask(targetDenominator: final int den) => den,
            _ => task.expected.denominator,
          },
        ),
      FractionFeedback.addedNumeratorsAndDenominators => l10n.fmAddNumDen,
      FractionFeedback.tooMuch => l10n.fmTooMuch,
      FractionFeedback.tooLittle => l10n.fmTooLittle,
    };
    final ok = result.isCorrect;
    return Semantics(
      liveRegion: true,
      child: Container(
        key: const Key('fm_feedback'),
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
