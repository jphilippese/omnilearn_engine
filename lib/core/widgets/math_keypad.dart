import 'package:flutter/material.dart';

import '../theme/omni_theme_data.dart';
import '../database/enums.dart';
import '../l10n/l10n.dart';
import '../math/number_entry.dart';

/// Clavier mathématique structuré (FR-5) : chiffres, séparateur décimal
/// localisé (`,` en FR, `.` en EN), signe, barre de fraction, effacement.
///
/// Aucun champ texte : chaque touche transforme une [NumberEntry].
class MathKeypad extends StatelessWidget {
  const MathKeypad({
    super.key,
    required this.entry,
    required this.onChanged,
    required this.separator,
    this.allowDecimal = true,
    this.allowNegative = true,
    this.allowFraction = true,
    this.enabled = true,
  });

  final NumberEntry entry;
  final ValueChanged<NumberEntry> onChanged;
  final DecimalSeparator separator;
  final bool allowDecimal;
  final bool allowNegative;
  final bool allowFraction;
  final bool enabled;

  void _press(KeypadKey key) {
    final next = entry.press(
      key,
      allowDecimal: allowDecimal,
      allowNegative: allowNegative,
      allowFraction: allowFraction,
    );
    if (next != entry) onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Widget key(
      KeypadKey k,
      String keyId, {
      String? label,
      IconData? icon,
      String? tooltip,
      bool available = true,
    }) {
      final onPressed = enabled && available ? () => _press(k) : null;
      // Libellé parlé : le nom de la touche (« Effacer », « Virgule »…)
      // plutôt que son symbole.
      final child = Semantics(
        label: tooltip ?? label,
        excludeSemantics: true,
        child: icon != null
            ? Icon(icon)
            : Text(
                label!,
                style: TextStyle(fontSize: context.omni.keypadFontSize),
              ),
      );
      return Padding(
        padding: const EdgeInsets.all(3),
        child: SizedBox(
          height: 48,
          child: Tooltip(
            message: tooltip ?? label ?? '',
            excludeFromSemantics: true,
            child: k.digit != null
                ? FilledButton.tonal(
                    key: Key(keyId),
                    onPressed: onPressed,
                    child: child,
                  )
                : OutlinedButton(
                    key: Key(keyId),
                    onPressed: onPressed,
                    child: child,
                  ),
          ),
        ),
      );
    }

    Widget digit(int d) => key(KeypadKey.values[d], 'kp_$d', label: '$d');

    TableRow row(List<Widget> cells) => TableRow(children: cells);

    return Table(
      key: const Key('math_keypad'),
      children: [
        row([
          digit(7),
          digit(8),
          digit(9),
          key(
            KeypadKey.backspace,
            'kp_back',
            icon: Icons.backspace_outlined,
            tooltip: l10n.kpBackspace,
          )
        ]),
        row([
          digit(4),
          digit(5),
          digit(6),
          key(
            KeypadKey.clear,
            'kp_clear',
            label: 'C',
            tooltip: l10n.kpClear,
          )
        ]),
        row([
          digit(1),
          digit(2),
          digit(3),
          key(
            KeypadKey.fraction,
            'kp_fraction',
            label: 'a/b',
            tooltip: l10n.kpFraction,
            available: allowFraction,
          )
        ]),
        row([
          key(
            KeypadKey.sign,
            'kp_sign',
            label: '±',
            tooltip: l10n.kpSign,
            available: allowNegative,
          ),
          digit(0),
          key(
            KeypadKey.decimal,
            'kp_decimal',
            label: separator.code,
            tooltip: l10n.kpDecimal,
            available: allowDecimal,
          ),
          const SizedBox.shrink(),
        ]),
      ],
    );
  }
}
