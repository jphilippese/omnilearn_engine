import 'dart:convert';

/// Variable d'une formule (tuile à assembler).
class FormulaVariable {
  const FormulaVariable({
    required this.symbol,
    required this.name,
    this.tex,
    this.unit,
  });

  factory FormulaVariable.fromJson(Object? json) {
    if (json is! Map || json['symbol'] is! String || json['name'] is! Map) {
      throw FormatException('Variable invalide : $json');
    }
    final symbol = (json['symbol'] as String).trim();
    if (symbol.isEmpty || symbol.contains(RegExp(r'[\s^/×*]'))) {
      throw FormatException('Symbole invalide : "$symbol"');
    }
    final name = (json['name'] as Map).cast<String, Object?>();
    if (name.values.any((v) => v is! String) ||
        !name.containsKey('en') ||
        !name.containsKey('fr')) {
      throw FormatException('Nom de variable EN/FR requis : $json');
    }
    return FormulaVariable(
      symbol: symbol,
      name: name.cast<String, String>(),
      tex: json['tex'] as String?,
      unit: json['unit'] as String?,
    );
  }

  final String symbol;

  /// Écriture TeX (ex. `\rho`) ; le symbole sinon.
  final String? tex;

  /// Nom par code de langue (`masse`, `mass`).
  final Map<String, String> name;

  /// Unité indicative (`g/mol`), affichée sur la tuile.
  final String? unit;

  String get texSymbol => tex ?? symbol;

  String nameFor(String code) => name[code] ?? name['en'] ?? symbol;

  Map<String, Object?> toJson() => {
        'symbol': symbol,
        if (tex != null) 'tex': tex,
        'name': name,
        if (unit != null) 'unit': unit,
      };
}

/// Facteur `symbole^puissance` d'un numérateur ou d'un dénominateur.
class FormulaTerm {
  const FormulaTerm(this.symbol, [this.power = 1]);

  /// `m`, `s^2`.
  factory FormulaTerm.parse(Object? raw) {
    if (raw is! String || raw.trim().isEmpty) {
      throw FormatException('Terme invalide : $raw');
    }
    final parts = raw.split('^');
    final power = parts.length == 2 ? int.tryParse(parts[1]) : 1;
    if (parts.length > 2 || power == null || power < 1) {
      throw FormatException('Terme invalide : $raw');
    }
    return FormulaTerm(parts[0].trim(), power);
  }

  final String symbol;
  final int power;

  FormulaTerm withPower(int p) => FormulaTerm(symbol, p);

  String toCanonical() => power == 1 ? symbol : '$symbol^$power';

  @override
  bool operator ==(Object other) =>
      other is FormulaTerm && other.symbol == symbol && other.power == power;

  @override
  int get hashCode => Object.hash(symbol, power);
}

/// Monôme `{symbole: exposant}` (exposants non nuls) : forme canonique
/// d'une expression, indépendante de l'ordre et de l'écriture.
typedef Monomial = Map<String, int>;

/// Expression `numérateur / dénominateur` assemblée en blocs.
class FormulaExpression {
  FormulaExpression({
    List<FormulaTerm> numerator = const [],
    List<FormulaTerm> denominator = const [],
  })  : numerator = List.unmodifiable(numerator),
        denominator = List.unmodifiable(denominator);

  factory FormulaExpression.fromJson(Object? json) {
    if (json is! Map) throw FormatException('Expression invalide : $json');
    List<FormulaTerm> side(String key) {
      final raw = json[key] ?? const <Object?>[];
      if (raw is! List) throw FormatException('"$key" : liste attendue');
      return [for (final t in raw) FormulaTerm.parse(t)];
    }

    return FormulaExpression(numerator: side('num'), denominator: side('den'));
  }

  final List<FormulaTerm> numerator;
  final List<FormulaTerm> denominator;

  bool get isEmpty => numerator.isEmpty && denominator.isEmpty;

  Iterable<String> get symbols =>
      [...numerator, ...denominator].map((t) => t.symbol);

  Monomial get monomial {
    final m = <String, int>{};
    for (final t in numerator) {
      m[t.symbol] = (m[t.symbol] ?? 0) + t.power;
    }
    for (final t in denominator) {
      m[t.symbol] = (m[t.symbol] ?? 0) - t.power;
    }
    m.removeWhere((_, e) => e == 0);
    return m;
  }

  /// Expression d'un monôme : exposants positifs en haut, négatifs en bas.
  factory FormulaExpression.ofMonomial(Monomial m) {
    final keys = m.keys.toList()..sort();
    return FormulaExpression(
      numerator: [
        for (final k in keys)
          if (m[k]! > 0) FormulaTerm(k, m[k]!),
      ],
      denominator: [
        for (final k in keys)
          if (m[k]! < 0) FormulaTerm(k, -m[k]!),
      ],
    );
  }

  /// Texte lisible (et parlable) : `m / M`, `n × M`, `s²`.
  String toPlain() {
    String join(List<FormulaTerm> terms) => terms
        .map((t) => '${t.symbol}${switch (t.power) {
              1 => '',
              2 => '²',
              3 => '³',
              _ => '^${t.power}',
            }}')
        .join(' × ');
    if (numerator.isEmpty && denominator.isEmpty) return '';
    final top = numerator.isEmpty ? '1' : join(numerator);
    if (denominator.isEmpty) return top;
    final bottom =
        denominator.length > 1 ? '(${join(denominator)})' : join(denominator);
    return '$top / $bottom';
  }

  /// TeX pour `flutter_math_fork`.
  String toTex(String Function(String symbol) texOf) {
    String join(List<FormulaTerm> terms) => terms
        .map((t) => t.power == 1
            ? texOf(t.symbol)
            : '{${texOf(t.symbol)}}^{${t.power}}')
        .join(r' \times ');
    if (isEmpty) return r'\square';
    final top = numerator.isEmpty ? '1' : join(numerator);
    if (denominator.isEmpty) return top;
    return '\\frac{$top}{${join(denominator)}}';
  }

  Map<String, Object?> toJson() => {
        'num': [for (final t in numerator) t.toCanonical()],
        'den': [for (final t in denominator) t.toCanonical()],
      };

  @override
  String toString() => jsonEncode(toJson());
}

/// Égalité `cible = expression`.
class FormulaEquation {
  FormulaEquation({required this.target, required this.expression}) {
    if (expression.symbols.contains(target)) {
      throw FormatException('$target apparaît des deux côtés');
    }
  }

  factory FormulaEquation.fromJson(Object? json) {
    if (json is! Map || json['target'] is! String) {
      throw FormatException('Formule invalide : $json');
    }
    return FormulaEquation(
      target: json['target'] as String,
      expression: FormulaExpression.fromJson(json),
    );
  }

  final String target;
  final FormulaExpression expression;

  /// Isole [symbol] : `n = m / M` → `m = n × M`. Lève une
  /// [FormatException] si la variable est absente ou si l'isoler exigerait
  /// une racine (exposant ≠ ±1).
  FormulaExpression isolate(String symbol) {
    // Relation : cible¹ × expression⁻¹ = 1.
    final relation = <String, int>{target: 1};
    expression.monomial.forEach((k, e) => relation[k] = (relation[k] ?? 0) - e);
    final a = relation[symbol];
    if (a == null || a == 0) {
      throw FormatException('$symbol absent de la formule');
    }
    if (a.abs() != 1) {
      throw FormatException('Isoler $symbol demande une racine');
    }
    // x^a × reste = 1  ⇒  x = reste^(−1/a).
    final result = <String, int>{
      for (final e in relation.entries)
        if (e.key != symbol) e.key: -e.value * a,
    };
    return FormulaExpression.ofMonomial(result);
  }

  Map<String, Object?> toJson() => {'target': target, ...expression.toJson()};
}

bool sameMonomial(Monomial a, Monomial b) =>
    a.length == b.length && a.entries.every((e) => b[e.key] == e.value);
