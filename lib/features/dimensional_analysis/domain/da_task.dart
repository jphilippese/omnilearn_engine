import 'dart:convert';

import '../../../core/math/rational.dart';

/// Une valeur et ses unités (`58.44 g NaCl`, `1 h`).
///
/// [text] conserve l'écriture d'origine (zéros finaux compris) pour
/// l'affichage ; [value] est exact.
class DaMeasure {
  DaMeasure({required this.text, required List<String> units})
      : value = Rational.parse(text),
        units = List.unmodifiable(units) {
    if (value.isZero || value.isNegative) {
      throw FormatException('Valeur non positive : $text');
    }
    if (units.any((u) => u.trim().isEmpty)) {
      throw FormatException('Unité vide : $units');
    }
  }

  factory DaMeasure.fromJson(Object? json) {
    if (json is! Map) throw FormatException('Mesure invalide : $json');
    final value = json['value'];
    final units = json['units'];
    if (value is! String || units is! List || units.any((u) => u is! String)) {
      throw FormatException('Mesure invalide : $json');
    }
    return DaMeasure(text: value, units: units.cast<String>());
  }

  final String text;
  final Rational value;
  final List<String> units;
}

/// Facteur de conversion `top / bottom`, égal à 1 (`1000 m / 1 km`).
class ConversionFactor {
  ConversionFactor({
    required this.id,
    required this.top,
    required this.bottom,
  });

  factory ConversionFactor.fromJson(Object? json) {
    if (json is! Map || json['id'] is! String) {
      throw FormatException('Facteur invalide : $json');
    }
    return ConversionFactor(
      id: json['id'] as String,
      top: DaMeasure.fromJson(json['top']),
      bottom: DaMeasure.fromJson(json['bottom']),
    );
  }

  final String id;
  final DaMeasure top;
  final DaMeasure bottom;
}

/// Facteur posé dans la chaîne, éventuellement retourné.
class PlacedFactor {
  const PlacedFactor(this.factorId, {this.flipped = false});

  factory PlacedFactor.fromJson(Object? json) {
    if (json is! Map || json['id'] is! String) {
      throw FormatException('Facteur posé invalide : $json');
    }
    return PlacedFactor(
      json['id'] as String,
      flipped: json['flipped'] == true,
    );
  }

  /// Écriture compacte des solutions de contenu : `"id"` ou `"id:flipped"`.
  factory PlacedFactor.parse(String text) {
    final parts = text.split(':');
    if (parts.length > 2 || (parts.length == 2 && parts[1] != 'flipped')) {
      throw FormatException('Solution invalide : $text');
    }
    return PlacedFactor(parts[0], flipped: parts.length == 2);
  }

  final String factorId;
  final bool flipped;

  PlacedFactor toggled() => PlacedFactor(factorId, flipped: !flipped);

  Map<String, Object?> toJson() => {'id': factorId, 'flipped': flipped};

  @override
  bool operator ==(Object other) =>
      other is PlacedFactor &&
      other.factorId == factorId &&
      other.flipped == flipped;

  @override
  int get hashCode => Object.hash(factorId, flipped);
}

/// Consigne d'un item `DIMENSIONAL_ANALYSIS_BUILDER` (FR-4).
///
/// `params_json` :
/// ```json
/// {"start": {"value": "2.50", "units": ["mol NaCl"], "per": []},
///  "target": {"units": ["g NaCl"], "per": []},
///  "factors": [{"id": "mm", "top": {"value": "58.44", "units": ["g NaCl"]},
///               "bottom": {"value": "1", "units": ["mol NaCl"]}}],
///  "solution": ["mm"], "sigFigs": 3, "tolerancePct": 0.5}
/// ```
class DaTask {
  DaTask({
    required this.start,
    required List<String> startPer,
    required List<String> targetUnits,
    required List<String> targetPer,
    required List<ConversionFactor> factors,
    required List<PlacedFactor> solution,
    this.sigFigs,
    this.tolerancePct = 0.5,
    this.maxFactors = 4,
  })  : startPer = List.unmodifiable(startPer),
        targetUnits = List.unmodifiable(targetUnits),
        targetPer = List.unmodifiable(targetPer),
        factors = List.unmodifiable(factors),
        solution = List.unmodifiable(solution) {
    final ids = <String>{};
    for (final f in factors) {
      if (!ids.add(f.id)) throw FormatException('Facteur dupliqué : ${f.id}');
    }
    if (solution.isEmpty || solution.length > maxFactors) {
      throw const FormatException('Solution vide ou trop longue');
    }
    for (final p in solution) {
      if (!ids.contains(p.factorId)) {
        throw FormatException('Solution : facteur inconnu ${p.factorId}');
      }
    }
    if (sigFigs != null && (sigFigs! < 1 || sigFigs! > 9)) {
      throw FormatException('sigFigs invalide : $sigFigs');
    }
    if (tolerancePct < 0 || tolerancePct > 10) {
      throw FormatException('tolerancePct invalide : $tolerancePct');
    }
  }

  factory DaTask.fromParamsJson(String paramsJson) {
    final json = jsonDecode(paramsJson);
    if (json is! Map) throw FormatException('Objet attendu : $paramsJson');
    List<String> strings(Object? raw, String key) {
      if (raw == null) return const [];
      if (raw is! List || raw.any((u) => u is! String)) {
        throw FormatException('"$key" : liste de chaînes attendue');
      }
      return raw.cast<String>();
    }

    final start = json['start'];
    final target = json['target'];
    final factors = json['factors'];
    final solution = json['solution'];
    if (start is! Map || target is! Map || factors is! List) {
      throw FormatException('start/target/factors manquants : $paramsJson');
    }
    final sigFigs = json['sigFigs'];
    final tolerance = json['tolerancePct'] ?? 0.5;
    final maxFactors = json['maxFactors'] ?? 4;
    if ((sigFigs != null && sigFigs is! int) ||
        tolerance is! num ||
        maxFactors is! int) {
      throw FormatException('sigFigs/tolerancePct/maxFactors : $paramsJson');
    }
    return DaTask(
      start: DaMeasure.fromJson(start),
      startPer: strings(start['per'], 'start.per'),
      targetUnits: strings(target['units'], 'target.units'),
      targetPer: strings(target['per'], 'target.per'),
      factors: [for (final f in factors) ConversionFactor.fromJson(f)],
      solution: [
        for (final s in strings(solution, 'solution')) PlacedFactor.parse(s),
      ],
      sigFigs: sigFigs as int?,
      tolerancePct: tolerance.toDouble(),
      maxFactors: maxFactors,
    );
  }

  /// Grandeur de départ : `start.value start.units / startPer`.
  final DaMeasure start;
  final List<String> startPer;

  final List<String> targetUnits;
  final List<String> targetPer;

  /// Facteurs proposés (pertinents et distracteurs).
  final List<ConversionFactor> factors;

  /// Chaîne de référence, vérifiée à l'ingestion du contenu.
  final List<PlacedFactor> solution;

  /// Chiffres significatifs exigés (null = non évalués).
  final int? sigFigs;

  /// Tolérance relative acceptée sur la valeur, en %.
  final double tolerancePct;
  final int maxFactors;

  ConversionFactor factor(String id) => factors.firstWhere(
        (f) => f.id == id,
        orElse: () => throw ArgumentError.value(id, 'id', 'facteur inconnu'),
      );
}
