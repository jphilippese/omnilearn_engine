import 'dart:convert';

import '../../../core/math/rational.dart';
import 'chemical_formula.dart';

/// Consigne `DYNAMIC_BALANCER` (`params_json`) :
///
/// ```json
/// {"reactants": ["H2", "O2"], "products": ["H2O"], "maxCoefficient": 10}
/// ```
///
/// Les plus petits coefficients entiers sont calculés (et vérifiés uniques).
class BalanceTask {
  BalanceTask({
    required List<ChemicalFormula> reactants,
    required List<ChemicalFormula> products,
    this.maxCoefficient = 10,
  })  : reactants = List.unmodifiable(reactants),
        products = List.unmodifiable(products) {
    if (reactants.isEmpty || products.isEmpty) {
      throw const FormatException('Réactifs et produits requis');
    }
    if (maxCoefficient < 2 || maxCoefficient > 20) {
      throw FormatException('maxCoefficient invalide : $maxCoefficient');
    }
    final left = {for (final f in reactants) ...f.atoms.keys};
    final right = {for (final f in products) ...f.atoms.keys};
    if (left.length != right.length || !left.containsAll(right)) {
      throw FormatException(
        'Éléments différents des deux côtés : $left / $right',
      );
    }
    solution = List.unmodifiable(_solve());
    if (solution.any((c) => c > maxCoefficient)) {
      throw FormatException('Coefficient > $maxCoefficient : $solution');
    }
  }

  factory BalanceTask.fromParamsJson(String paramsJson) {
    final json = jsonDecode(paramsJson);
    if (json is! Map) throw FormatException('Objet attendu : $paramsJson');
    List<ChemicalFormula> side(String key) {
      final raw = json[key];
      if (raw is! List || raw.any((f) => f is! String)) {
        throw FormatException('"$key" : liste de formules attendue');
      }
      return [for (final f in raw) ChemicalFormula.parse(f as String)];
    }

    final max = json['maxCoefficient'] ?? 10;
    if (max is! int) throw const FormatException('"maxCoefficient" entier');
    return BalanceTask(
      reactants: side('reactants'),
      products: side('products'),
      maxCoefficient: max,
    );
  }

  final List<ChemicalFormula> reactants;
  final List<ChemicalFormula> products;
  final int maxCoefficient;

  /// Plus petits coefficients entiers, réactifs puis produits.
  late final List<int> solution;

  List<ChemicalFormula> get species => [...reactants, ...products];

  /// Éléments dans l'ordre d'apparition.
  List<String> get elements => <String>{
        for (final f in species)
          for (final e in f.atoms.keys) e,
      }.toList();

  /// Atomes de chaque élément à gauche et à droite pour [coefficients].
  Map<String, (int, int)> count(List<int> coefficients) {
    final result = <String, (int, int)>{};
    for (final e in elements) {
      var left = 0;
      var right = 0;
      for (final (i, f) in reactants.indexed) {
        left += coefficients[i] * (f.atoms[e] ?? 0);
      }
      for (final (i, f) in products.indexed) {
        right += coefficients[reactants.length + i] * (f.atoms[e] ?? 0);
      }
      result[e] = (left, right);
    }
    return result;
  }

  bool isBalanced(List<int> coefficients) =>
      count(coefficients).values.every((c) => c.$1 == c.$2);

  /// `2 H2 + O2 → 2 H2O`.
  String plain(List<int> coefficients) {
    String side(List<ChemicalFormula> fs, int offset) => [
          for (final (i, f) in fs.indexed)
            coefficients[offset + i] == 1
                ? f.source
                : '${coefficients[offset + i]} ${f.source}',
        ].join(' + ');
    return '${side(reactants, 0)} → ${side(products, reactants.length)}';
  }

  /// Noyau de la matrice éléments × espèces (produits comptés négativement),
  /// par élimination exacte : il doit être de dimension 1.
  List<int> _solve() {
    final n = species.length;
    final rows = [
      for (final e in elements)
        [
          for (final f in reactants) Rational(f.atoms[e] ?? 0),
          for (final f in products) Rational(-(f.atoms[e] ?? 0)),
        ],
    ];
    final pivotCols = <int>[];
    var r = 0;
    for (var c = 0; c < n && r < rows.length; c++) {
      final p = [for (var k = r; k < rows.length; k++) k]
          .where((k) => !rows[k][c].isZero)
          .firstOrNull;
      if (p == null) continue;
      final tmp = rows[r];
      rows[r] = rows[p];
      rows[p] = tmp;
      final pivot = rows[r][c];
      rows[r] = [for (final v in rows[r]) v / pivot];
      for (var k = 0; k < rows.length; k++) {
        if (k == r || rows[k][c].isZero) continue;
        final factor = rows[k][c];
        rows[k] = [
          for (var j = 0; j < n; j++) rows[k][j] - factor * rows[r][j],
        ];
      }
      pivotCols.add(c);
      r++;
    }
    final free = [
      for (var c = 0; c < n; c++)
        if (!pivotCols.contains(c)) c,
    ];
    if (free.length != 1) {
      throw FormatException(
        free.isEmpty
            ? 'Équation impossible à équilibrer : ${plainSpecies()}'
            : 'Plusieurs équilibrages indépendants : ${plainSpecies()}',
      );
    }
    final values = List<Rational>.filled(n, Rational.one);
    for (final (row, c) in pivotCols.indexed) {
      values[c] = -rows[row][free.single];
    }
    var lcm = 1;
    for (final v in values) {
      lcm = lcm ~/ lcm.gcd(v.denominator) * v.denominator;
    }
    final ints = [for (final v in values) v.numerator * (lcm ~/ v.denominator)];
    var g = 0;
    for (final v in ints) {
      g = g.gcd(v);
    }
    final result = [for (final v in ints) v ~/ g];
    if (result.any((v) => v <= 0)) {
      throw FormatException('Coefficients non positifs : ${plainSpecies()}');
    }
    return result;
  }

  String plainSpecies() => '${reactants.join(' + ')} → ${products.join(' + ')}';
}
