import '../../../core/database/enums.dart';
import '../../../core/math/number_entry.dart';
import '../../../core/math/rational.dart';

/// Opération appliquée aux deux membres d'une équation.
enum StepOperator {
  add('add', '+'),
  subtract('sub', '−'),
  multiply('mul', '×'),
  divide('div', '÷');

  const StepOperator(this.code, this.symbol);

  final String code;
  final String symbol;

  static StepOperator fromCode(String code) => values.firstWhere(
        (o) => o.code == code,
        orElse: () => throw FormatException('Opération inconnue : $code'),
      );

  /// Opération réciproque (`+` ↔ `−`, `×` ↔ `÷`).
  StepOperator get inverse => switch (this) {
        add => subtract,
        subtract => add,
        multiply => divide,
        divide => multiply,
      };

  bool get isAdditive => this == add || this == subtract;
}

/// Relation entre les deux membres (Sprint A : inéquations).
enum EquationRelation {
  equal('=', '=', '='),
  less('<', '<', '<'),
  lessOrEqual('<=', r'\le', '≤'),
  greater('>', '>', '>'),
  greaterOrEqual('>=', r'\ge', '≥');

  const EquationRelation(this.code, this.tex, this.symbol);

  /// Code JSON (`params_json.relation`, réponse, état).
  final String code;
  final String tex;
  final String symbol;

  static EquationRelation fromCode(Object? code) => values.firstWhere(
        (r) => r.code == code,
        orElse: () => throw FormatException('Relation inconnue : $code'),
      );

  bool get isInequality => this != equal;

  /// Sens inversé (multiplication ou division par un négatif).
  EquationRelation get flipped => switch (this) {
        equal => equal,
        less => greater,
        lessOrEqual => greaterOrEqual,
        greater => less,
        greaterOrEqual => lessOrEqual,
      };

  /// Relations proposées à l'apprenant pour une inéquation.
  static const inequalities = [less, lessOrEqual, greater, greaterOrEqual];
}

/// Bloc d'opération assemblé : un opérateur et un opérande exact.
class StepOperation {
  const StepOperation(this.operator, this.operand);

  factory StepOperation.fromJson(Map<String, Object?> json) {
    final op = json['op'];
    final operand = json['operand'];
    if (op is! String || operand is! String) {
      throw FormatException('Opération invalide : $json');
    }
    return StepOperation(StepOperator.fromCode(op), Rational.parse(operand));
  }

  final StepOperator operator;
  final Rational operand;

  StepOperation get inverse => StepOperation(operator.inverse, operand);

  /// Applique l'opération à une valeur. Lève une exception pour `÷ 0`.
  Rational applyTo(Rational value) => switch (operator) {
        StepOperator.add => value + operand,
        StepOperator.subtract => value - operand,
        StepOperator.multiply => value * operand,
        StepOperator.divide => value / operand,
      };

  /// Vrai si l'opération rend l'équation équivalente (pas `× 0`, `÷ 0`).
  bool get preservesEquivalence => operator.isAdditive || !operand.isZero;

  /// Vrai si l'opération inverse le sens d'une inéquation (`×` ou `÷` par
  /// un nombre négatif).
  bool get flipsInequality => !operator.isAdditive && operand.isNegative;

  Map<String, Object?> toJson() =>
      {'op': operator.code, 'operand': operand.toCanonical()};

  String display(DecimalSeparator separator, {bool preferDecimal = false}) {
    final value = NumberFormatting.plain(
      operand,
      separator,
      preferDecimal: preferDecimal,
    );
    return '${operator.symbol} ${operand.isNegative ? '($value)' : value}';
  }

  @override
  bool operator ==(Object other) =>
      other is StepOperation &&
      other.operator == operator &&
      other.operand == operand;

  @override
  int get hashCode => Object.hash(operator, operand);

  @override
  String toString() => '${operator.code} $operand';
}

/// Équation du premier degré `a·x + b = c` à coefficients rationnels exacts,
/// ou inéquation `a·x + b < c` (`≤`, `>`, `≥` ; Sprint A).
///
/// Couvre les équations à une inconnue et les proportions du fil
/// (`x/4 = 6/8` ⇔ `a = 1/4, b = 0, c = 3/4`).
class LinearEquation {
  LinearEquation({
    required this.a,
    required this.b,
    required this.c,
    this.variable = 'x',
    this.relation = EquationRelation.equal,
  }) {
    if (a.isZero) throw const FormatException('Coefficient de x nul');
    if (!RegExp(r'^[a-zA-Z]$').hasMatch(variable)) {
      throw FormatException('Inconnue invalide : $variable');
    }
  }

  final Rational a;
  final Rational b;
  final Rational c;
  final String variable;
  final EquationRelation relation;

  /// `x = c` (ou `x < c`…) : l'inconnue est isolée.
  bool get isSolved => a == Rational.one && b.isZero;

  /// Solution exacte.
  Rational get solution => (c - b) / a;

  LinearEquation apply(StepOperation op) {
    if (!op.preservesEquivalence) {
      throw ArgumentError.value(op, 'op', 'ne préserve pas l\'équivalence');
    }
    return switch (op.operator) {
      StepOperator.add || StepOperator.subtract => LinearEquation(
          a: a,
          b: op.applyTo(b),
          c: op.applyTo(c),
          variable: variable,
          relation: relation,
        ),
      StepOperator.multiply || StepOperator.divide => LinearEquation(
          a: op.applyTo(a),
          b: op.applyTo(b),
          c: op.applyTo(c),
          variable: variable,
          relation: op.flipsInequality ? relation.flipped : relation,
        ),
    };
  }

  /// Membre de gauche en TeX : `3x + 5`, `\frac{x}{4}`, `-2x - 1{,}5`.
  String lhsTex(DecimalSeparator separator, {bool preferDecimal = false}) {
    String num(Rational r) =>
        NumberFormatting.tex(r, separator, preferDecimal: preferDecimal);
    final magnitude = a.abs();
    final sign = a.isNegative ? '-' : '';
    final String term;
    if (magnitude == Rational.one) {
      term = '$sign$variable';
    } else if (magnitude.numerator == 1 && !preferDecimal) {
      term = '$sign\\frac{$variable}{${magnitude.denominator}}';
    } else {
      term = '$sign${num(magnitude)}$variable';
    }
    if (b.isZero) return term;
    return '$term ${b.isNegative ? '-' : '+'} ${num(b.abs())}';
  }

  String rhsTex(DecimalSeparator separator, {bool preferDecimal = false}) =>
      NumberFormatting.tex(c, separator, preferDecimal: preferDecimal);

  String toTex(DecimalSeparator separator, {bool preferDecimal = false}) =>
      '${lhsTex(separator, preferDecimal: preferDecimal)} ${relation.tex} '
      '${rhsTex(separator, preferDecimal: preferDecimal)}';

  @override
  bool operator ==(Object other) =>
      other is LinearEquation &&
      other.a == a &&
      other.b == b &&
      other.c == c &&
      other.variable == variable &&
      other.relation == relation;

  @override
  int get hashCode => Object.hash(a, b, c, variable, relation);

  @override
  String toString() => '$a·$variable + $b ${relation.code} $c';
}
