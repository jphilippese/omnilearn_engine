import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/omni_theme_data.dart';
import '../../../core/tts/read_aloud.dart';
import '../../../core/tts/speech_service.dart';
import '../../profiles/data/profile_repository.dart';
import '../../session/app_session.dart';
import '../domain/early_activity.dart';
import 'early_objects_painter.dart';

/// Hasard des activités Éveil (surchargé dans les tests).
final earlyRandomProvider = Provider<Random>((ref) => Random());

/// Activité Éveil accompagnée : manches générées à la volée, retour
/// bienveillant sans score, consignes lues à voix haute, arrêt automatique
/// à la limite du profil (10 min max). **Aucune donnée n'est écrite.**
class EarlyActivityScreen extends ConsumerStatefulWidget {
  const EarlyActivityScreen({
    super.key,
    required this.profileId,
    required this.kind,
  });

  final String profileId;
  final EarlyActivityKind kind;

  @override
  ConsumerState<EarlyActivityScreen> createState() =>
      _EarlyActivityScreenState();
}

enum _Feedback { none, success, retry }

class _EarlyActivityScreenState extends ConsumerState<EarlyActivityScreen> {
  late final EarlyActivityGenerator _generator =
      EarlyActivityGenerator(ref.read(earlyRandomProvider));
  late EarlyRound _round = _generator.next(widget.kind);
  _Feedback _feedback = _Feedback.none;
  bool _over = false;
  Timer? _limitTimer;
  ReadAloudController? _readAloud;

  /// Tri : objet sélectionné et objets déjà rangés (id → panier).
  int? _selected;
  final _placed = <int, int>{};

  @override
  void initState() {
    super.initState();
    unawaited(_start());
  }

  Future<void> _start() async {
    final profile =
        await ref.read(profileRepositoryProvider).findById(widget.profileId);
    if (!mounted) return;
    final limit = earlySessionLimit(profile?.dailyLimitMinutes ?? 10);
    _limitTimer = Timer(limit, () {
      if (!mounted) return;
      unawaited(_readAloud?.stop());
      setState(() => _over = true);
    });
    if (profile != null && profile.ttsEnabled) {
      setState(() {
        _readAloud = ReadAloudController(
          service: ref.read(speechServiceProvider),
          locale: effectiveLocale(profile.learningLocale),
        );
      });
      _readPrompt();
    }
  }

  @override
  void dispose() {
    _limitTimer?.cancel();
    unawaited(_readAloud?.stop());
    super.dispose();
  }

  void _readPrompt() {
    final reader = _readAloud;
    if (reader == null || !mounted) return;
    unawaited(reader.read(_prompt(context.l10n)));
  }

  String _prompt(AppLocalizations l10n) => switch (_round) {
        CountRound() => l10n.earlyCountPrompt,
        CompareRound(question: CompareQuestion.more) => l10n.earlyCompareMore,
        CompareRound() => l10n.earlyCompareFewer,
        SortRound(criterion: SortCriterion.size) => l10n.earlySortSize,
        SortRound() => l10n.earlySortColor,
      };

  void _answer(bool correct) {
    setState(() => _feedback = correct ? _Feedback.success : _Feedback.retry);
    final reader = _readAloud;
    if (reader != null) {
      final l10n = context.l10n;
      unawaited(reader.read(correct ? l10n.earlyWellDone : l10n.earlyTryAgain));
    }
  }

  void _nextRound() {
    setState(() {
      _round = _generator.next(widget.kind);
      _feedback = _Feedback.none;
      _selected = null;
      _placed.clear();
    });
    _readPrompt();
  }

  void _dropInBasket(SortRound round, int basket) {
    final id = _selected;
    if (id == null) {
      setState(() => _feedback = _Feedback.retry);
      return;
    }
    final object = round.objects.firstWhere((o) => o.id == id);
    if (!round.isCorrect(object, basket)) {
      _answer(false);
      return;
    }
    setState(() {
      _placed[id] = basket;
      _selected = null;
      _feedback = _Feedback.none;
    });
    if (_placed.length == round.objects.length) _answer(true);
  }

  String _title(AppLocalizations l10n) => switch (widget.kind) {
        EarlyActivityKind.count => l10n.earlyCount,
        EarlyActivityKind.compare => l10n.earlyCompare,
        EarlyActivityKind.sort => l10n.earlySort,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final Widget body;
    if (_over) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            key: const Key('early_over'),
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.bedtime_outlined, size: 72),
              const SizedBox(height: 16),
              Text(
                l10n.earlySessionOver,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              FilledButton(
                key: const Key('early_back'),
                onPressed: () => Navigator.of(context).maybePop(),
                child: Text(l10n.sessionBackHome),
              ),
            ],
          ),
        ),
      );
    } else {
      body = ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  _prompt(l10n),
                  key: const Key('early_prompt'),
                  style: theme.textTheme.titleLarge,
                ),
              ),
              SpeakButton(
                key: const Key('speak_early_prompt'),
                text: _prompt(l10n),
                size: 32,
              ),
            ],
          ),
          const SizedBox(height: 16),
          switch (_round) {
            final CountRound r => _countView(r),
            final CompareRound r => _compareView(r, l10n),
            final SortRound r => _sortView(r, l10n),
          },
          const SizedBox(height: 16),
          _feedbackView(l10n, theme),
        ],
      );
    }
    final scaffold = Scaffold(
      appBar: AppBar(title: Text(_title(l10n))),
      body: SafeArea(child: body),
    );
    final reader = _readAloud;
    return reader == null
        ? scaffold
        : ReadAloud(controller: reader, child: scaffold);
  }

  Widget _feedbackView(AppLocalizations l10n, ThemeData theme) =>
      switch (_feedback) {
        _Feedback.none => const SizedBox.shrink(),
        _Feedback.retry => Text(
            _round is SortRound && _selected == null
                ? l10n.earlySortPickFirst
                : l10n.earlyTryAgain,
            key: const Key('early_retry'),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium,
          ),
        _Feedback.success => Column(
            key: const Key('early_success'),
            children: [
              Icon(
                Icons.celebration,
                size: context.omni.avatarLarge,
                color: context.palette.badge,
              ),
              Text(l10n.earlyWellDone, style: theme.textTheme.headlineSmall),
              const SizedBox(height: 8),
              FilledButton.icon(
                key: const Key('early_next'),
                onPressed: _nextRound,
                icon: const Icon(Icons.replay),
                label: Text(l10n.earlyAgain),
              ),
            ],
          ),
      };

  bool get _locked => _feedback == _Feedback.success;

  Widget _countView(CountRound r) => Column(
        children: [
          // Le nombre n'est pas annoncé : c'est la question posée.
          Semantics(
            label: context.l10n.earlyCountObjects,
            image: true,
            child: SizedBox(
              height: 220,
              child: CustomPaint(
                key: const Key('early_count_objects'),
                size: Size.infinite,
                painter: EarlyObjectsPainter(
                  palette: context.palette,
                  count: r.count,
                  shape: r.shape,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            alignment: WrapAlignment.center,
            children: [
              for (final choice in r.choices)
                SizedBox(
                  width: 80,
                  height: 80,
                  child: FilledButton.tonal(
                    key: Key('early_choice_$choice'),
                    onPressed:
                        _locked ? null : () => _answer(r.isCorrect(choice)),
                    child: Text(
                      '$choice',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                ),
            ],
          ),
        ],
      );

  Widget _compareView(CompareRound r, AppLocalizations l10n) {
    Widget group(int count, CompareAnswer side) => Expanded(
          child: Semantics(
            button: true,
            label: side == CompareAnswer.left
                ? l10n.earlyLeftGroup
                : l10n.earlyRightGroup,
            child: InkWell(
              key: Key('early_${side.name}'),
              onTap: _locked ? null : () => _answer(r.isCorrect(side)),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                height: 220,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border.all(color: context.palette.outline, width: 2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: CustomPaint(
                  size: Size.infinite,
                  painter: EarlyObjectsPainter(
                    palette: context.palette,
                    count: count,
                    shape: r.shape,
                    columns: 3,
                    color: side == CompareAnswer.left
                        ? EarlyColor.red
                        : EarlyColor.blue,
                  ),
                ),
              ),
            ),
          ),
        );
    return Column(
      children: [
        Row(
          children: [
            group(r.left, CompareAnswer.left),
            const SizedBox(width: 12),
            group(r.right, CompareAnswer.right),
          ],
        ),
        const SizedBox(height: 16),
        FilledButton.tonal(
          key: const Key('early_same'),
          onPressed:
              _locked ? null : () => _answer(r.isCorrect(CompareAnswer.same)),
          child: Text(l10n.earlySame,
              style: Theme.of(context).textTheme.headlineSmall),
        ),
      ],
    );
  }

  String _objectLabel(AppLocalizations l10n, SortObject o) =>
      l10n.earlyObjectLabel(
        o.size == EarlySize.small ? l10n.earlySmall : l10n.earlyBig,
        o.color == EarlyColor.red ? l10n.earlyRed : l10n.earlyBlue,
        switch (o.shape) {
          EarlyShape.apple => l10n.earlyApple,
          EarlyShape.star => l10n.earlyStar,
          EarlyShape.block => l10n.earlyBlock,
        },
      );

  Widget _sortView(SortRound r, AppLocalizations l10n) {
    final waiting = [
      for (final o in r.objects)
        if (!_placed.containsKey(o.id)) o,
    ];
    final labels = r.criterion == SortCriterion.size
        ? [l10n.earlyBasketSmall, l10n.earlyBasketBig]
        : [l10n.earlyBasketRed, l10n.earlyBasketBlue];

    Widget objectTile(SortObject o) => SizedBox(
          width: 64,
          height: 64,
          child: CustomPaint(
            painter: EarlyObjectsPainter(
              palette: context.palette,
              count: 1,
              shape: o.shape,
              color: o.color,
              objectSize: o.size,
              columns: 1,
            ),
          ),
        );

    return Column(
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            for (final o in waiting)
              Semantics(
                button: true,
                selected: _selected == o.id,
                label: _objectLabel(l10n, o),
                excludeSemantics: true,
                child: InkWell(
                  key: Key('early_obj_${o.id}'),
                  onTap: _locked
                      ? null
                      : () => setState(() {
                            _selected = o.id;
                            _feedback = _Feedback.none;
                          }),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _selected == o.id
                            ? Theme.of(context).colorScheme.primary
                            : context.palette.ringTrack,
                        width: 3,
                      ),
                    ),
                    child: objectTile(o),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            for (final basket in const [0, 1]) ...[
              if (basket == 1) const SizedBox(width: 12),
              Expanded(
                child: InkWell(
                  key: Key('early_basket_$basket'),
                  onTap: _locked ? null : () => _dropInBasket(r, basket),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 140),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: r.criterion == SortCriterion.color
                          ? EarlyObjectsPainter.colorOf(
                              EarlyColor.values[basket],
                              context.palette,
                            ).withValues(alpha: 0.15)
                          : context.palette.cardHigh,
                      border: Border.all(
                        color: context.palette.outline,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Text(
                          labels[basket],
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Wrap(
                          children: [
                            for (final o in r.objects)
                              if (_placed[o.id] == basket) objectTile(o),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
