import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/omni_theme_data.dart';
import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../dimensional_analysis/presentation/da_builder_view.dart';
import '../../dynamic_balancer/presentation/balancer_view.dart';
import '../../numeric_response/presentation/numeric_response_view.dart';
import '../../formula_rebuilder/presentation/formula_rebuilder_view.dart';
import '../../fraction_model/presentation/fraction_model_view.dart';
import '../../session/app_session.dart';
import '../../session/data/learning_repository.dart';
import '../../session/domain/learning_item.dart';
import '../../step_solver/presentation/step_solver_view.dart';
import '../../tutor/domain/tutor_guide.dart';
import '../data/review_repository.dart';

final _conceptsProvider = FutureProvider.autoDispose<List<ReviewConcept>>(
  (ref) => ref.watch(reviewRepositoryProvider).concepts(),
);

/// Aperçu relecteur (debug, derrière le PIN parent) : tous les items, signés
/// ou brouillons, jouables sans rien enregistrer.
class ReviewPreviewScreen extends ConsumerWidget {
  const ReviewPreviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = ref.watch(appLocaleProvider);
    final concepts = ref.watch(_conceptsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.reviewPreview)),
      body: concepts.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (list) => ListView(
          key: const Key('review_list'),
          padding: const EdgeInsets.all(16),
          children: [
            Text(l10n.reviewPreviewNotice),
            for (final c in list) ...[
              Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 4),
                child: Text(
                  LearningItem.decodeI18n(
                          c.concept.nameI18nJson)[locale.code] ??
                      c.concept.conceptId,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              for (final item in c.items)
                ListTile(
                  key: Key('review_item_${item.itemId}'),
                  dense: true,
                  title: Text(item.itemId),
                  subtitle: Text(
                    '${item.itemPurpose.code} · ${item.template.code}',
                  ),
                  trailing: _StatusChip(status: item.reviewStatus),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ItemPreviewScreen(itemId: item.itemId),
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final ReviewStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final checked = status.isChecked;
    return Chip(
      avatar: Icon(
        checked ? Icons.verified : Icons.edit_note,
        size: 18,
        color: checked ? context.palette.success : null,
      ),
      label: Text(switch (status) {
        ReviewStatus.draft => l10n.reviewDraft,
        ReviewStatus.founderChecked => l10n.reviewFounderChecked,
        ReviewStatus.expertReviewed => l10n.reviewExpertReviewed,
      }),
    );
  }
}

/// Un item joué dans la langue de contenu choisie, avec la réponse
/// attendue visible. Aucune tentative ni maîtrise n'est enregistrée.
class ItemPreviewScreen extends ConsumerStatefulWidget {
  const ItemPreviewScreen({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<ItemPreviewScreen> createState() => _ItemPreviewScreenState();
}

class _ItemPreviewScreenState extends ConsumerState<ItemPreviewScreen> {
  late final Future<(LearningItem?, ItemRow?, Object?)> _load = _fetch();
  AppLocale? _contentLocale;
  int _run = 0;
  bool? _lastCorrect;

  Future<(LearningItem?, ItemRow?, Object?)> _fetch() async {
    final db = ref.read(reviewRepositoryProvider);
    final rows = await db.concepts();
    final row = [
      for (final c in rows) ...c.items,
    ].where((i) => i.itemId == widget.itemId).firstOrNull;
    try {
      final item = await ref.read(learningRepositoryProvider).loadItem(
            widget.itemId,
          );
      return (item, row, null);
    } on Object catch (e) {
      return (null, row, e);
    }
  }

  void _attempt(bool correct) => setState(() => _lastCorrect = correct);

  Widget _template(LearningItem item, DecimalSeparator separator) {
    final key = ValueKey('$_run');
    return switch (item.task) {
      FractionModelItemTask(:final task) => FractionModelView(
          key: key,
          task: task,
          onSubmitted: (r) => _attempt(r.isCorrect),
        ),
      StepSolverItemTask(:final task) => StepSolverView(
          key: key,
          task: task,
          separator: separator,
          allowHints: !item.purpose.isAssessment,
          onAttempt: (a) => _attempt(a.isCorrect),
        ),
      DimensionalAnalysisItemTask(:final task) => DaBuilderView(
          key: key,
          task: task,
          separator: separator,
          onAttempt: (a) => _attempt(a.isCorrect),
        ),
      FormulaItemTask(:final task) => FormulaRebuilderView(
          key: key,
          task: task,
          allowHints: !item.purpose.isAssessment,
          onAttempt: (a) => _attempt(a.isCorrect),
        ),
      BalanceItemTask(:final task) => BalancerView(
          key: key,
          task: task,
          allowHints: !item.purpose.isAssessment,
          onAttempt: (a) => _attempt(a.isCorrect),
        ),
      NumericItemTask(:final task) => NumericResponseView(
          key: key,
          task: task,
          separator: separator,
          allowHints: !item.purpose.isAssessment,
          choices: item.purpose == ItemPurpose.mockTest || task.forceChoices,
          onAttempt: (a) => _attempt(a.isCorrect),
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final AppLocale locale = _contentLocale ?? ref.watch(appLocaleProvider);
    final separator =
        locale == AppLocale.en ? DecimalSeparator.dot : DecimalSeparator.comma;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.itemId),
        actions: [
          IconButton(
            key: const Key('review_restart'),
            tooltip: l10n.reviewRestart,
            icon: const Icon(Icons.restart_alt),
            onPressed: () => setState(() {
              _run++;
              _lastCorrect = null;
            }),
          ),
        ],
      ),
      body: FutureBuilder(
        future: _load,
        builder: (context, snapshot) {
          final data = snapshot.data;
          if (data == null) {
            return const Center(child: CircularProgressIndicator());
          }
          final (item, row, error) = data;
          if (item == null) {
            return Center(
              child: Text(
                l10n.reviewLoadError('${error ?? widget.itemId}'),
                key: const Key('review_load_error'),
              ),
            );
          }
          final expected = TutorExpectation.of(item, 0, separator);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (row != null)
                Row(
                  children: [
                    _StatusChip(status: row.reviewStatus),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.reviewSource(
                          row.licenseType.code,
                          row.sourceReference,
                        ),
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 8),
              Text(l10n.reviewContentLanguage),
              Wrap(
                spacing: 8,
                children: [
                  for (final l in AppLocale.values)
                    ChoiceChip(
                      key: Key('review_lang_${l.code}'),
                      label: Text(l.code.toUpperCase()),
                      selected: l == locale,
                      onSelected: (_) => setState(() {
                        _contentLocale = l;
                        _run++;
                        _lastCorrect = null;
                      }),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item.promptFor(locale),
                key: const Key('review_prompt'),
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                l10n.reviewExpected(expected.answer),
                key: const Key('review_expected'),
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Localizations.override(
                context: context,
                locale: toFlutterLocale(locale),
                child: _template(item, separator),
              ),
              if (_lastCorrect case final correct?)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    l10n.reviewAttempt(
                      correct ? l10n.reviewCorrect : l10n.reviewWrong,
                    ),
                    key: const Key('review_last_attempt'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
