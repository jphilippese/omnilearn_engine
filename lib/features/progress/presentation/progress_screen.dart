import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/omni_theme_data.dart';
import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../profiles/domain/avatars.dart';
import '../../session/app_session.dart';
import '../data/progress_repository.dart';
import 'screen_time_chart.dart';

final _reportProvider = FutureProvider.autoDispose
    .family<ProgressReport, (LearnerProfileRow, AppLocale)>(
  (ref, key) => ref.watch(progressRepositoryProvider).report(key.$1, key.$2),
);

/// Tableau de bord de progression d'un profil (espace parent, derrière le
/// PIN) : tout est calculé localement depuis la base chiffrée.
class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key, required this.profile});

  final LearnerProfileRow profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = ref.watch(appLocaleProvider);
    final title = Text(
      '${Avatars.glyph(profile.avatarId)} '
      '${l10n.progressTitle(profile.displayName)}',
    );
    if (profile.role == LearnerRole.early) {
      return Scaffold(
        appBar: AppBar(title: title),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              l10n.progressEarly,
              key: const Key('progress_early'),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }
    final report = ref.watch(_reportProvider((profile, locale)));
    return Scaffold(
      appBar: AppBar(title: title),
      body: report.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (r) => _body(context, r, locale),
      ),
    );
  }

  Widget _body(BuildContext context, ProgressReport r, AppLocale locale) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final dayFormat = DateFormat.E(locale.code);
    Widget heading(String text) => Padding(
          padding: const EdgeInsets.only(top: 20, bottom: 8),
          child: Text(text, style: theme.textTheme.titleMedium),
        );
    String pct(double? v) => v == null ? '–' : '${v.round()} %';
    String gain(double? v) =>
        v == null ? '–' : '${v >= 0 ? '+' : '−'}${v.abs().round()} pts';

    return ListView(
      key: const Key('progress_list'),
      padding: const EdgeInsets.all(16),
      children: [
        Text(l10n.progressLocalOnly, style: theme.textTheme.bodySmall),
        heading(l10n.progressScreenTime(r.weekTotal.inMinutes)),
        SizedBox(
          // Hauteur adaptée au texte agrandi : 120 dp de barres + 2 lignes.
          height: 120 + MediaQuery.textScalerOf(context).scale(48),
          child: CustomPaint(
            key: const Key('progress_chart'),
            size: Size.infinite,
            painter: ScreenTimeChartPainter(
              minutes: [for (final d in r.days) d.duration.inMinutes],
              labels: [for (final d in r.days) dayFormat.format(d.day)],
              barColor: theme.colorScheme.primary,
              textStyle: theme.textTheme.bodySmall!,
              textScaler: MediaQuery.textScalerOf(context),
              limitMinutes: profile.dailyLimitMinutes,
            ),
          ),
        ),
        if (r.tutoredReceived > 0)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l10n.progressTutored(
                r.tutoredReceived,
                r.tutoredReceivedTime.inMinutes,
              ),
              key: const Key('progress_tutored'),
            ),
          ),
        if (r.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Text(l10n.progressNoData, key: const Key('progress_empty')),
          ),
        heading(l10n.progressMisconceptions),
        if (r.misconceptions.isEmpty)
          Text(l10n.progressNoMisconception)
        else
          for (final m in r.misconceptions)
            Card(
              child: ListTile(
                key: Key('progress_mc_${m.misconceptionId}'),
                leading: const Icon(Icons.report_problem_outlined),
                title: Text(m.description),
                subtitle: m.remediationConceptName == null
                    ? null
                    : Text(l10n.progressRemediation(m.remediationConceptName!)),
                trailing: Text(l10n.progressMisconceptionCount(m.count)),
              ),
            ),
        if (r.assessments.isNotEmpty) ...[
          heading(l10n.progressTests),
          for (final c in r.concepts)
            if (r.assessments[c.conceptId] case final a?)
              ListTile(
                key: Key('progress_test_${c.conceptId}'),
                dense: true,
                title: Text(c.nameFor(locale)),
                subtitle: Text(
                  l10n.progressTestRow(
                      pct(a.prePct), pct(a.postPct), gain(a.gainPts)),
                ),
                trailing: a.mastered
                    ? Tooltip(
                        message: l10n.progressMastered,
                        child: Icon(Icons.verified,
                            color: context.palette.success),
                      )
                    : null,
              ),
        ],
        heading(l10n.progressMastery),
        for (final c in r.concepts)
          Padding(
            key: Key('progress_concept_${c.conceptId}'),
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(c.nameFor(locale)),
                const SizedBox(height: 4),
                LinearProgressIndicator(value: c.masteryPct / 100),
                Text(
                  l10n.progressMasteryDetail(
                    c.proceduralMasteryPct.round(),
                    c.conceptualMasteryPct.round(),
                  ),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
