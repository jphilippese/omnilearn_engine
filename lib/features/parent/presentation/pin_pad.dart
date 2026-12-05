import 'package:flutter/material.dart';

import '../../../core/l10n/l10n.dart';

/// Pavé numérique structuré pour le PIN à 4 chiffres (aucun clavier système).
class PinPad extends StatefulWidget {
  const PinPad({
    super.key,
    required this.onCompleted,
    this.enabled = true,
    this.length = 4,
  });

  final ValueChanged<String> onCompleted;
  final bool enabled;
  final int length;

  @override
  State<PinPad> createState() => _PinPadState();
}

class _PinPadState extends State<PinPad> {
  String _digits = '';

  void _press(String digit) {
    if (!widget.enabled || _digits.length >= widget.length) return;
    setState(() => _digits += digit);
    if (_digits.length == widget.length) {
      final pin = _digits;
      setState(() => _digits = '');
      widget.onCompleted(pin);
    }
  }

  void _erase() {
    if (_digits.isEmpty) return;
    setState(() => _digits = _digits.substring(0, _digits.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    Widget key(String digit) => _PadButton(
          key: Key('pin_key_$digit'),
          onPressed: widget.enabled ? () => _press(digit) : null,
          child: Text(digit, style: Theme.of(context).textTheme.headlineSmall),
        );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < widget.length; i++)
              Container(
                margin: const EdgeInsets.all(8),
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i < _digits.length ? scheme.primary : null,
                  border: Border.all(color: scheme.primary, width: 2),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        for (final row in const [
          ['1', '2', '3'],
          ['4', '5', '6'],
          ['7', '8', '9'],
        ])
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [for (final d in row) key(d)],
          ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(width: 88),
            key('0'),
            _PadButton(
              key: const Key('pin_key_erase'),
              onPressed: widget.enabled ? _erase : null,
              child: Icon(
                Icons.backspace_outlined,
                semanticLabel: context.l10n.deleteDigit,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PadButton extends StatelessWidget {
  const _PadButton({super.key, required this.onPressed, required this.child});

  final VoidCallback? onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.all(6),
        child: SizedBox(
          width: 76,
          height: 64,
          child: FilledButton.tonal(onPressed: onPressed, child: child),
        ),
      );
}
