import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../core/l10n/l10n.dart';
import '../../feedback/data/feedback_repository.dart';
import '../../parent/data/parent_settings_repository.dart';
import '../../parent/presentation/pin_pad.dart';
import '../data/backup_service.dart';
import '../data/omni_backup_codec.dart';

/// Sauvegarde / restauration locale `.omni` (espace parent).
class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  List<File> _files = const [];
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final dir = await ref.read(backupDirectoryProvider.future);
    final files = await BackupService.listBackups(dir);
    if (mounted) setState(() => _files = files);
  }

  void _toast(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  Future<String?> _askPin(String title) => showDialog<String>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(title, textAlign: TextAlign.center),
          content: PinPad(
            onCompleted: (pin) => Navigator.pop(dialogContext, pin),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(context.l10n.cancel),
            ),
          ],
        ),
      );

  Future<void> _guard(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _export() async {
    final l10n = context.l10n;
    final pin = await _askPin(l10n.enterParentPin);
    if (pin == null) return;
    await _guard(() async {
      final ok =
          await ref.read(parentSettingsRepositoryProvider).verifyPin(pin);
      if (!ok) {
        _toast(l10n.wrongPin);
        return;
      }
      final dir = await ref.read(backupDirectoryProvider.future);
      final file =
          await ref.read(backupServiceProvider).exportToDirectory(dir, pin);
      _toast(l10n.backupExportDone(p.basename(file.path)));
      await _refresh();
    });
  }

  Future<void> _exportFeedback() async {
    final l10n = context.l10n;
    await _guard(() async {
      final dir = await ref.read(backupDirectoryProvider.future);
      final file =
          await ref.read(feedbackRepositoryProvider).exportSummary(dir);
      _toast(l10n.feedbackExportDone(p.basename(file.path)));
    });
  }

  Future<void> _restore(File file) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.backupRestore),
        content: Text(l10n.backupRestoreConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            key: const Key('confirm_restore'),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.backupRestore),
          ),
        ],
      ),
    );
    if (!(confirmed ?? false)) return;
    final pin = await _askPin(l10n.backupEnterBackupPin);
    if (pin == null) return;
    await _guard(() async {
      try {
        final report =
            await ref.read(backupServiceProvider).importFromFile(file, pin);
        _toast(l10n.backupRestoreDone(report.profileCount));
      } on OmniBackupAuthException {
        _toast(l10n.backupWrongPin);
      } on OmniBackupFormatException {
        _toast(l10n.backupInvalidFile);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final dir = ref.watch(backupDirectoryProvider).valueOrNull;
    // Le PIN chiffre la sauvegarde : facultatif hors Mode Famille (T6.1),
    // il doit exister avant d'exporter. La restauration utilise le PIN de
    // la sauvegarde.
    final hasPin = ref.watch(parentSettingsProvider).valueOrNull != null;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.backup)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.backupInfo),
          if (dir != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: SelectableText(
                l10n.backupFolder(dir.path),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          const SizedBox(height: 16),
          if (!hasPin)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(l10n.backupNeedsPin, key: const Key('backup_no_pin')),
            ),
          FilledButton.icon(
            key: const Key('export_backup'),
            onPressed: _busy || !hasPin ? null : _export,
            icon: const Icon(Icons.save_alt),
            label: Text(l10n.backupExport),
          ),
          if (_busy) const LinearProgressIndicator(),
          const SizedBox(height: 16),
          if (_files.isEmpty)
            Text(l10n.backupNoFiles, key: const Key('no_backups'))
          else
            for (final file in _files)
              ListTile(
                leading: const Icon(Icons.lock_outline),
                title: Text(p.basename(file.path)),
                trailing: TextButton(
                  key: Key('restore_${p.basename(file.path)}'),
                  onPressed: _busy ? null : () => _restore(file),
                  child: Text(l10n.backupRestore),
                ),
              ),
          // Retours du pilote (TP.3) : résumé anonyme, en clair, à
          // transmettre à l'équipe (l'espace parent est déjà protégé).
          const Divider(height: 32),
          Text(l10n.feedbackExportInfo),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            key: const Key('export_feedback'),
            style: const ButtonStyle(
              minimumSize: WidgetStatePropertyAll(Size(48, 48)),
            ),
            onPressed: _busy ? null : _exportFeedback,
            icon: const Icon(Icons.summarize_outlined),
            label: Text(l10n.feedbackExport),
          ),
        ],
      ),
    );
  }
}
