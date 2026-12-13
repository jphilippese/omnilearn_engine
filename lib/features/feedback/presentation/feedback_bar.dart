import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../data/feedback_repository.dart';

/// Trois boutons de retour en fin d'item ou de micro-leçon (TP.3) :
/// aucun texte libre pour un enfant ; un commentaire facultatif pour les
/// profils adultes et tuteurs. Rien n'est affiché pour un profil Éveil.
class FeedbackBar extends ConsumerStatefulWidget {
  const FeedbackBar({super.key, required this.profile, required this.target});

  final LearnerProfileRow profile;
  final FeedbackTarget target;

  @override
  ConsumerState<FeedbackBar> createState() => _FeedbackBarState();
}

class _FeedbackBarState extends ConsumerState<FeedbackBar> {
  FeedbackKind? _kind;
  String? _comment;

  FeedbackRepository get _repo => ref.read(feedbackRepositoryProvider);

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void didUpdateWidget(FeedbackBar old) {
    super.didUpdateWidget(old);
    if (old.target.key != widget.target.key) {
      _kind = null;
      _comment = null;
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    final key = widget.target.key;
    final row = await _repo.find(widget.profile.profileId, widget.target);
    if (!mounted || key != widget.target.key) return;
    setState(() {
      _kind = row?.kind;
      _comment = row?.comment;
    });
  }

  Future<void> _choose(FeedbackKind kind) async {
    setState(() => _kind = kind);
    await _repo.record(
      profile: widget.profile,
      target: widget.target,
      kind: kind,
      comment: _comment,
    );
  }

  Future<void> _editComment() async {
    final text = await showDialog<String>(
      context: context,
      builder: (_) => _CommentDialog(initial: _comment),
    );
    final kind = _kind;
    if (text == null || kind == null || !mounted) return;
    final trimmed = text.trim();
    setState(() => _comment = trimmed.isEmpty ? null : trimmed);
    await _repo.record(
      profile: widget.profile,
      target: widget.target,
      kind: kind,
      comment: _comment,
    );
  }

  static const _icons = {
    FeedbackKind.understood: Icons.thumb_up_alt_outlined,
    FeedbackKind.notUnderstood: Icons.help_outline,
    FeedbackKind.errorSuspected: Icons.flag_outlined,
  };

  @override
  Widget build(BuildContext context) {
    if (!FeedbackRepository.acceptsFeedback(widget.profile)) {
      return const SizedBox.shrink();
    }
    final l10n = context.l10n;
    final labels = {
      FeedbackKind.understood: l10n.feedbackUnderstood,
      FeedbackKind.notUnderstood: l10n.feedbackNotUnderstood,
      FeedbackKind.errorSuspected: l10n.feedbackErrorSuspected,
    };
    const minSize = WidgetStatePropertyAll(Size(48, 48));
    return Column(
      key: const Key('feedback_bar'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.feedbackPrompt,
          style: Theme.of(context).textTheme.labelLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final kind in FeedbackKind.values)
              Semantics(
                selected: _kind == kind,
                child: _kind == kind
                    ? FilledButton.tonalIcon(
                        key: Key('feedback_${kind.code}'),
                        style: const ButtonStyle(minimumSize: minSize),
                        onPressed: () => _choose(kind),
                        icon: const Icon(Icons.check),
                        label: Text(labels[kind]!),
                      )
                    : OutlinedButton.icon(
                        key: Key('feedback_${kind.code}'),
                        style: const ButtonStyle(minimumSize: minSize),
                        onPressed: () => _choose(kind),
                        icon: Icon(_icons[kind]),
                        label: Text(labels[kind]!),
                      ),
              ),
          ],
        ),
        if (_kind != null) ...[
          const SizedBox(height: 4),
          Semantics(
            liveRegion: true,
            child: Text(
              l10n.feedbackThanks,
              key: const Key('feedback_thanks'),
              textAlign: TextAlign.center,
            ),
          ),
          if (FeedbackRepository.mayComment(widget.profile))
            Center(
              child: TextButton.icon(
                key: const Key('feedback_comment'),
                style: const ButtonStyle(minimumSize: minSize),
                onPressed: _editComment,
                icon: const Icon(Icons.edit_note),
                label: Text(_comment ?? l10n.feedbackAddComment),
              ),
            ),
        ],
      ],
    );
  }
}

/// Dialogue du commentaire facultatif : possède son contrôleur, libéré
/// après l'animation de fermeture.
class _CommentDialog extends StatefulWidget {
  const _CommentDialog({this.initial});

  final String? initial;

  @override
  State<_CommentDialog> createState() => _CommentDialogState();
}

class _CommentDialogState extends State<_CommentDialog> {
  late final _controller = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.feedbackAddComment),
      content: TextField(
        key: const Key('feedback_comment_field'),
        controller: _controller,
        autofocus: true,
        maxLines: 4,
        minLines: 2,
        maxLength: feedbackCommentMaxLength,
        decoration: InputDecoration(hintText: l10n.feedbackCommentHint),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const Key('feedback_comment_save'),
          onPressed: () => Navigator.pop(context, _controller.text),
          child: Text(l10n.feedbackSave),
        ),
      ],
    );
  }
}
