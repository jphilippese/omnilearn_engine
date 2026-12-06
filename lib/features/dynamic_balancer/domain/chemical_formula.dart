/// Morceau affichable d'une formule chimique : symbole ou parenthèse, avec
/// son indice éventuel (`H` + `2`). Les indices sont rendus touchables pour
/// détecter la tentation de les modifier (`MC_CHANGE_SUBSCRIPT`).
class FormulaPart {
  const FormulaPart(this.text, [this.subscript]);

  final String text;
  final int? subscript;
}

/// Formule chimique (`H2O`, `Ca(OH)2`, `Fe2(SO4)3`) : décompte des atomes.
class ChemicalFormula {
  ChemicalFormula._(this.source, this.parts, this.atoms);

  /// Lève une [FormatException] si la formule est mal écrite.
  factory ChemicalFormula.parse(String source) {
    final text = source.trim();
    if (text.isEmpty) throw const FormatException('Formule chimique vide');
    final parts = <FormulaPart>[];
    var i = 0;

    int? readNumber() {
      final start = i;
      while (i < text.length && _isDigit(text.codeUnitAt(i))) {
        i++;
      }
      if (start == i) return null;
      final n = int.parse(text.substring(start, i));
      if (n < 2) throw FormatException('Indice invalide dans $source');
      return n;
    }

    Map<String, int> group({required bool nested}) {
      final counts = <String, int>{};
      while (i < text.length) {
        final c = text[i];
        if (c == '(') {
          i++;
          parts.add(const FormulaPart('('));
          final inner = group(nested: true);
          if (i >= text.length || text[i] != ')') {
            throw FormatException('Parenthèse non fermée : $source');
          }
          i++;
          final n = readNumber();
          parts.add(FormulaPart(')', n));
          inner.forEach((k, v) => counts[k] = (counts[k] ?? 0) + v * (n ?? 1));
        } else if (c == ')') {
          if (!nested) throw FormatException('Parenthèse en trop : $source');
          return counts;
        } else if (_isUpper(c.codeUnitAt(0))) {
          var symbol = c;
          i++;
          if (i < text.length && _isLower(text.codeUnitAt(i))) {
            symbol += text[i];
            i++;
          }
          final n = readNumber();
          parts.add(FormulaPart(symbol, n));
          counts[symbol] = (counts[symbol] ?? 0) + (n ?? 1);
        } else {
          throw FormatException('Caractère inattendu "$c" dans $source');
        }
      }
      if (nested) throw FormatException('Parenthèse non fermée : $source');
      return counts;
    }

    final atoms = group(nested: false);
    if (atoms.isEmpty) throw FormatException('Formule sans atome : $source');
    return ChemicalFormula._(
      text,
      List.unmodifiable(parts),
      Map.unmodifiable(atoms),
    );
  }

  static bool _isDigit(int c) => c >= 0x30 && c <= 0x39;
  static bool _isUpper(int c) => c >= 0x41 && c <= 0x5A;
  static bool _isLower(int c) => c >= 0x61 && c <= 0x7A;

  final String source;
  final List<FormulaPart> parts;

  /// Atomes par élément, pour une unité de formule.
  final Map<String, int> atoms;

  /// TeX (`\mathrm{Ca(OH)_{2}}`).
  String toTex() {
    final b = StringBuffer(r'\mathrm{');
    for (final p in parts) {
      b.write(p.text);
      if (p.subscript != null) b.write('_{${p.subscript}}');
    }
    b.write('}');
    return b.toString();
  }

  @override
  String toString() => source;
}
