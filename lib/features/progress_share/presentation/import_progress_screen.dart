import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../core/l10n/l10n.dart';
import '../../backup/data/omni_backup_codec.dart';
import '../../parent/presentation/pin_pad.dart';
import '../data/progress_share_service.dart';
import '../domain/progress_summary.dart';

/// Le tuteur importe un résumé `.omniprogress` reçu d'un élève (T6.3) :
/// fichier copié dans le dossier d'échange, code saisi au pavé.
class ImportProgressScreen extends ConsumerStatefulWidget {
  const ImportProgressScreen({super.key, required this.tutorId});

  final String tutorId;

  @override
  ConsumerState<ImportProgressScreen> createState() =>
      _ImportProgressScreenState();
}

class _ImportProgressScreenState extends ConsumerState<ImportProgressScreen> {
  List<File> _files = const [];
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final dir = await ref.read(progressDirectoryProvider.future);
    final files = await ProgressShareService.listFiles(dir);
    if (mounted) setState(() => _files = files);
  }

  void _toast(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  Future<void> _import(File file) async {
    final l10n = context.l10n;
    final code = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.importEnterCode, textAlign: TextAlign.center),
        content: PinPad(
          onCompleted: (code) => Navigator.pop(dialogContext, code),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
        ],
      ),
    );
    if (code == null) return;
    setState(() => _busy = true);
    try {
      final (outcome, summary) = await ref
          .read(progressShareServiceProvider)
          .importFromFile(widget.tutorId, file, code);
      final name = summary.displayName;
      _toast(switch (outcome) {
        ProgressImportOutcome.added => l10n.importAdded(name),
        ProgressImportOutcome.updated => l10n.importUpdated(name),
        ProgressImportOutcome.outdated => l10n.importOutdated(name),
      });
      ref.invalidate(remoteLearnersProvider);
    } on OmniBackupAuthException {
      _toast(l10n.importWrongCode);
    } on OmniBackupFormatException {
      _toast(l10n.importInvalid);
    } on ProgressSummaryFormatException {
      _toast(l10n.importInvalid);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final dir = ref.watch(progressDirectoryProvider).valueOrNull;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.importTitle)),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(l10n.importInfo),
            if (dir != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: SelectableText(
                  l10n.backupFolder(dir.path),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            const SizedBox(height: 16),
            if (_busy) const LinearProgressIndicator(),
            if (_files.isEmpty)
              Text(l10n.importNoFiles, key: const Key('no_progress_files'))
            else
              for (final file in _files)
                ListTile(
                  leading: const Icon(Icons.lock_outline),
                  title: Text(p.basename(file.path)),
                  trailing: TextButton(
                    key: Key('import_${p.basename(file.path)}'),
                    onPressed: _busy ? null : () => _import(file),
                    child: Text(l10n.importOpen),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
