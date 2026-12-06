import 'dart:convert';

import 'fraction.dart';
import 'fraction_model_state.dart';

/// Forme du modèle visuel.
enum FractionShape {
  bar('bar'),
  circle('circle');

  const FractionShape(this.code);

  final String code;

  static FractionShape fromCode(String code) => values.firstWhere(
        (s) => s.code == code,
        orElse: () => throw FormatException('Forme inconnue : $code'),
      );
}

/// Consigne d'un item `FRACTION_MODEL`, lue depuis `items.params_json`.
///
/// Formats acceptés :
/// - `{"task":"represent","shape":"bar","target":{"num":3,"den":4}}`
/// - `{"task":"equivalent","shape":"bar","given":{"num":1,"den":2},"targetDen":4}`
/// - `{"task":"add","shape":"circle","operands":[{"num":1,"den":4},{"num":1,"den":2}]}`
sealed class FractionModelTask {
  const FractionModelTask({required this.shape});

  factory FractionModelTask.fromJson(Map<String, Object?> json) {
    final shape = FractionShape.fromCode(
      json['shape'] as String? ?? FractionShape.bar.code,
    );
    Fraction fraction(String key) {
      final raw = json[key];
      if (raw is! Map<String, Object?>) {
        throw FormatException('Champ "$key" manquant : $json');
      }
      final f = Fraction.fromJson(raw);
      if (f.numerator > f.denominator ||
          f.denominator > FractionModelState.maxParts) {
        throw FormatException('"$key" hors du modèle (≤ 1, ≤ 12 parts) : $f');
      }
      return f;
    }

    final targetDen = json['targetDen'];
    if (targetDen != null &&
        (targetDen is! int ||
            targetDen < FractionModelState.minParts ||
            targetDen > FractionModelState.maxParts)) {
      throw FormatException('"targetDen" invalide : $targetDen');
    }

    return switch (json['task']) {
      'represent' => RepresentTask(shape: shape, target: fraction('target')),
      'equivalent' => EquivalentTask(
          shape: shape,
          given: fraction('given'),
          targetDenominator: targetDen as int?,
        ),
      'add' => AddTask(
          shape: shape,
          operands: switch (json['operands']) {
            [final Map<String, Object?> a, final Map<String, Object?> b] =>
              _checkSumFits(Fraction.fromJson(a), Fraction.fromJson(b)),
            _ => throw FormatException('"operands" doit avoir 2 fractions'),
          },
        ),
      _ => throw FormatException('Tâche inconnue : ${json['task']}'),
    };
  }

  factory FractionModelTask.fromParamsJson(String paramsJson) =>
      FractionModelTask.fromJson(
        (jsonDecode(paramsJson) as Map).cast<String, Object?>(),
      );

  /// Une somme doit tenir dans une seule forme (≤ 1).
  static (Fraction, Fraction) _checkSumFits(Fraction a, Fraction b) {
    final sum = a + b;
    if (sum.numerator > sum.denominator) {
      throw FormatException('Somme $a + $b > 1 : non représentable');
    }
    return (a, b);
  }

  final FractionShape shape;

  /// Modèles affichés en lecture seule (référence) au-dessus de la réponse.
  List<Fraction> get referenceModels;

  /// Fraction attendue, toutes écritures équivalentes acceptées.
  Fraction get expected;
}

/// Colorier `target` sur un modèle à découper.
final class RepresentTask extends FractionModelTask {
  const RepresentTask({required super.shape, required this.target});

  final Fraction target;

  @override
  List<Fraction> get referenceModels => const [];

  @override
  Fraction get expected => target;
}

/// Construire une fraction équivalente à `given` (éventuellement en
/// `targetDenominator` parts).
final class EquivalentTask extends FractionModelTask {
  const EquivalentTask({
    required super.shape,
    required this.given,
    this.targetDenominator,
  });

  final Fraction given;
  final int? targetDenominator;

  @override
  List<Fraction> get referenceModels => [given];

  @override
  Fraction get expected => given;
}

/// Construire la somme de deux fractions.
final class AddTask extends FractionModelTask {
  const AddTask({required super.shape, required this.operands});

  final (Fraction, Fraction) operands;

  @override
  List<Fraction> get referenceModels => [operands.$1, operands.$2];

  @override
  Fraction get expected => operands.$1 + operands.$2;
}
