import 'dart:convert';

import 'formula.dart';

enum FormulaTaskKind {
  /// Reconstruire `cible = …` à partir de la signification des grandeurs.
  rebuild,

  /// Isoler une variable dans une formule donnée.
  isolate;

  static FormulaTaskKind fromCode(Object? code) => switch (code) {
        'rebuild' => rebuild,
        'isolate' => isolate,
        _ => throw FormatException('Tâche de formule inconnue : $code'),
      };
}

/// Consigne `FORMULA_REBUILDER` (`params_json`) :
///
/// ```json
/// {"task":"isolate","target":"m",
///  "variables":[{"symbol":"m","name":{"en":"mass","fr":"masse"},"unit":"g"}, …],
///  "given":{"target":"n","num":["m"],"den":["M"]},
///  "expected":{"num":["n","M"],"den":[]}}
/// ```
class FormulaTask {
  FormulaTask({
    required this.kind,
    required this.target,
    required List<FormulaVariable> variables,
    required this.expected,
    this.given,
    this.maxPower = 3,
  }) : variables = List.unmodifiable(variables) {
    final symbols = <String>{};
    for (final v in variables) {
      if (!symbols.add(v.symbol)) {
        throw FormatException('Variable dupliquée : ${v.symbol}');
      }
    }
    if (!symbols.contains(target)) {
      throw FormatException('Cible $target absente des variables');
    }
    if (expected.isEmpty) throw const FormatException('Formule attendue vide');
    for (final s in expected.symbols) {
      if (!symbols.contains(s)) throw FormatException('Variable inconnue : $s');
      if (s == target) throw FormatException('$target des deux côtés');
    }
    if (expected.symbols.toSet().length != expected.symbols.length) {
      throw const FormatException('Variable répétée dans la formule attendue');
    }
    if ([...expected.numerator, ...expected.denominator]
        .any((t) => t.power > maxPower)) {
      throw FormatException('Puissance > $maxPower');
    }
    if (maxPower < 1 || maxPower > 3) {
      throw FormatException('maxPower invalide : $maxPower');
    }
    switch (kind) {
      case FormulaTaskKind.isolate:
        final g = given;
        if (g == null) throw const FormatException('"given" requis (isolate)');
        for (final s in [g.target, ...g.expression.symbols]) {
          if (!symbols.contains(s)) {
            throw FormatException('Variable inconnue : $s');
          }
        }
        if (!sameMonomial(g.isolate(target).monomial, expected.monomial)) {
          throw FormatException(
            'Formule attendue incohérente avec la formule donnée '
            '(${g.isolate(target).toPlain()})',
          );
        }
      case FormulaTaskKind.rebuild:
        if (given != null) {
          throw const FormatException('"given" réservé à "isolate"');
        }
    }
  }

  factory FormulaTask.fromParamsJson(String paramsJson) {
    final json = jsonDecode(paramsJson);
    if (json is! Map) throw FormatException('Objet attendu : $paramsJson');
    final vars = json['variables'];
    if (vars is! List || vars.isEmpty) {
      throw const FormatException('"variables" requis');
    }
    final target = json['target'];
    if (target is! String) throw const FormatException('"target" requis');
    final maxPower = json['maxPower'] ?? 3;
    if (maxPower is! int) throw const FormatException('"maxPower" entier');
    return FormulaTask(
      kind: FormulaTaskKind.fromCode(json['task']),
      target: target,
      variables: [for (final v in vars) FormulaVariable.fromJson(v)],
      expected: FormulaExpression.fromJson(json['expected']),
      given: json['given'] == null
          ? null
          : FormulaEquation.fromJson(json['given']),
      maxPower: maxPower,
    );
  }

  final FormulaTaskKind kind;
  final String target;
  final List<FormulaVariable> variables;
  final FormulaExpression expected;
  final FormulaEquation? given;
  final int maxPower;

  /// Tuiles proposées : toutes les variables sauf la cible.
  List<FormulaVariable> get tiles => [
        for (final v in variables)
          if (v.symbol != target) v
      ];

  FormulaVariable variable(String symbol) =>
      variables.firstWhere((v) => v.symbol == symbol);

  String texOf(String symbol) => variable(symbol).texSymbol;

  /// Formule attendue complète, en texte (`n = m / M`).
  String get expectedPlain => '$target = ${expected.toPlain()}';
}
