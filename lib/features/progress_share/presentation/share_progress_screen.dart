import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../../core/l10n/l10n.dart';
import '../../parent/presentation/pin_pad.dart';
import '../data/progress_share_service.dart';

/// L'élève exporte un résumé `.omniprogress` chiffré par un code de
/// partage à 4 chiffres saisi deux fois (T6.3).
class ShareProgressScreen extends ConsumerStatefulWidget {
  const ShareProgressScreen({super.key, required this.profileId});

  final String profileId;

  @override
  ConsumerState<ShareProgressScreen> createState() =>
      _ShareProgressScreenState();
}

class _ShareProgressScreenState extends ConsumerState<ShareProgressScreen> {
  String? _firstCode;
  String? _error;
  String? _done;
  bool _busy = false;

  Future<void> _onCode(String code) async {
    final l10n = context.l10n;
    if (_firstCode == null) {
      setState(() {
        _firstCode = code;
        _error = null;
      });
      return;
    }
    if (_firstCode != code) {
      setState(() {
        _firstCode = null;
        _error = l10n.shareCodeMismatch;
      });
      return;
    }
    setState(() => _busy = true);
    try {
      final dir = await ref.read(progressDirectoryProvider.future);
      final file = await ref
          .read(progressShareServiceProvider)
          .exportToDirectory(dir, widget.profileId, code);
      if (mounted) setState(() => _done = p.basename(file.path));
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
          _firstCode = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final dir = ref.watch(progressDirectoryProvider).valueOrNull;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.shareProgress)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.shareInfo),
          if (dir != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: SelectableText(
                l10n.backupFolder(dir.path),
                style: theme.textTheme.bodySmall,
              ),
            ),
          const SizedBox(height: 16),
          if (_done != null)
            Card(
              color: theme.colorScheme.secondaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child:
                    Text(l10n.shareDone(_done!), key: const Key('share_done')),
              ),
            ),
          Text(
            _firstCode == null ? l10n.shareChooseCode : l10n.shareConfirmCode,
            key: const Key('share_code_title'),
            style: theme.textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          Text(
            l10n.shareCodeHint,
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: 32,
            child: _error == null
                ? null
                : Center(
                    child: Text(
                      _error!,
                      key: const Key('share_error'),
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ),
          ),
          if (_busy) const LinearProgressIndicator(),
          Center(child: PinPad(onCompleted: _onCode, enabled: !_busy)),
        ],
      ),
    );
  }
}
