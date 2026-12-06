import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../session/app_session.dart';
import '../../session/data/learning_repository.dart';
import '../data/classroom_repository.dart';
import '../domain/classroom.dart';

/// Concepts proposés : le fil de l'apprenti, ou pour toute la classe
/// l'union des fils des apprentis, dans l'ordre du fil.
final _assignableProvider = FutureProvider.autoDispose
    .family<List<ConceptProgress>, (String, String?)>((ref, key) async {
  final repo = ref.watch(classroomRepositoryProvider);
  final apprentices = await repo.apprentices(key.$1);
  final byId = <String, ConceptProgress>{};
  for (final a in apprentices) {
    if (key.$2 != null && a.profileId != key.$2) continue;
    for (final c in await repo.assignable(a)) {
      byId.putIfAbsent(c.conceptId, () => c);
    }
  }
  return byId.values.toList()
    ..sort(
      (a, b) => a.concept.sequenceOrder.compareTo(b.concept.sequenceOrder),
    );
});

/// Choix de 0 à 3 concepts « À travailler » pour un apprenti, ou de 1 à 3
/// pour toute la classe (T6.2). Cases à cocher uniquement.
class AssignConceptsScreen extends ConsumerStatefulWidget {
  const AssignConceptsScreen({
    super.key,
    required this.tutorId,
    this.apprentice,
  });

  final String tutorId;

  /// null = toute la classe.
  final LearnerProfileRow? apprentice;

  @override
  ConsumerState<AssignConceptsScreen> createState() =>
      _AssignConceptsScreenState();
}

class _AssignConceptsScreenState extends ConsumerState<AssignConceptsScreen> {
  late final List<String> _selected = widget.apprentice == null
      ? []
      : Classroom.decodeIds(widget.apprentice!.assignedConceptIdsJson);
  bool _saving = false;

  Future<void> _save() async {
    final l10n = context.l10n;
    final repo = ref.read(classroomRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _saving = true);
    try {
      final apprentice = widget.apprentice;
      if (apprentice == null) {
        final count = await repo.assignToClass(widget.tutorId, _selected);
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.classAssignDone(count))),
        );
      } else {
        await repo.setAssignments(
          widget.tutorId,
          apprentice.profileId,
          _selected,
        );
      }
      if (mounted) Navigator.of(context).pop(true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = ref.watch(appLocaleProvider);
    final apprentice = widget.apprentice;
    final concepts = ref.watch(
      _assignableProvider((widget.tutorId, apprentice?.profileId)),
    );
    final full = _selected.length >= Classroom.maxAssignments;
    final canSave = !_saving && (apprentice != null || _selected.isNotEmpty);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          apprentice == null
              ? l10n.classAssignAll
              : l10n.classAssignTitle(apprentice.displayName),
        ),
        actions: [
          TextButton.icon(
            key: const Key('assign_save'),
            onPressed: canSave ? _save : null,
            icon: const Icon(Icons.check),
            label: Text(l10n.save),
          ),
        ],
      ),
      body: concepts.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (list) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(l10n.classAssignInfo),
            if (apprentice == null) Text(l10n.classAssignInfoAll),
            const SizedBox(height: 8),
            Text(
              l10n.classAssignCount(_selected.length),
              key: const Key('assign_count'),
              style: Theme.of(context).textTheme.titleSmall,
            ),
            for (final c in list)
              CheckboxListTile(
                key: Key('assign_concept_${c.conceptId}'),
                value: _selected.contains(c.conceptId),
                title: Text(c.nameFor(locale)),
                subtitle: apprentice == null
                    ? null
                    : Text(l10n.homeMastery(c.masteryPct.round())),
                // Au plus 3 : les autres cases se grisent.
                onChanged: !_selected.contains(c.conceptId) && full
                    ? null
                    : (checked) => setState(() {
                          _selected.remove(c.conceptId);
                          if (checked ?? false) _selected.add(c.conceptId);
                        }),
              ),
          ],
        ),
      ),
    );
  }
}
