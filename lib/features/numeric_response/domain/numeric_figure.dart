import '../../../core/database/enums.dart';

/// Figure géométrique dessinée par le code (`CustomPainter`), jamais une
/// image : aucun fichier, aucune illustration reprise d'une source.
enum NumericFigureKind {
  rectangle('rectangle', {'width', 'height'}),
  rightTriangle('right_triangle', {'leg_a', 'leg_b', 'hypotenuse'}),
  triangle('triangle', {'angle_a', 'angle_b', 'angle_c'}),
  circle('circle', {'radius', 'diameter'}),
  box('box', {'length', 'width', 'height'}),
  cylinder('cylinder', {'radius', 'height'}),
  lineAngles('line_angles', {'left', 'right'});

  const NumericFigureKind(this.code, this.slots);

  final String code;

  /// Emplacements d'étiquette reconnus par le dessin.
  final Set<String> slots;

  static NumericFigureKind fromCode(Object? code) => values.firstWhere(
        (k) => k.code == code,
        orElse: () => throw FormatException('Figure inconnue : $code'),
      );
}

/// `{"kind": "right_triangle", "labels": {"leg_a": "6 ft", "leg_b": "8 ft",
/// "hypotenuse": "?"}, "alt": {"en": "Right triangle …"}}`.
///
/// Les étiquettes sont courtes (nombre, unité, `?`) ; le texte alternatif
/// décrit la figure pour le lecteur d'écran (anglais requis).
class NumericFigure {
  NumericFigure({
    required this.kind,
    required Map<String, String> labels,
    required Map<String, String> alt,
  })  : labels = Map.unmodifiable(labels),
        alt = Map.unmodifiable(alt) {
    if (labels.isEmpty) throw const FormatException('Figure sans étiquette');
    for (final MapEntry(:key, :value) in labels.entries) {
      if (!kind.slots.contains(key)) {
        throw FormatException('Étiquette "$key" inconnue pour ${kind.code}');
      }
      if (value.trim().isEmpty || value.length > maxLabelLength) {
        throw FormatException('Étiquette "$key" vide ou trop longue');
      }
    }
    if (kind == NumericFigureKind.circle &&
        labels.containsKey('radius') &&
        labels.containsKey('diameter')) {
      throw const FormatException('Cercle : rayon OU diamètre');
    }
    if ((alt['en'] ?? '').trim().isEmpty) {
      throw const FormatException('Figure : texte alternatif "en" requis');
    }
  }

  factory NumericFigure.fromJson(Object? raw) {
    if (raw is! Map) throw const FormatException('Figure : objet attendu');
    final labels = raw['labels'];
    final alt = raw['alt'];
    if (labels is! Map || labels.values.any((v) => v is! String)) {
      throw const FormatException('Figure : "labels" invalide');
    }
    if (alt is! Map || alt.values.any((v) => v is! String)) {
      throw const FormatException('Figure : "alt" invalide');
    }
    return NumericFigure(
      kind: NumericFigureKind.fromCode(raw['kind']),
      labels: labels.cast<String, String>(),
      alt: alt.cast<String, String>(),
    );
  }

  static const maxLabelLength = 12;

  final NumericFigureKind kind;
  final Map<String, String> labels;
  final Map<String, String> alt;

  String altFor(AppLocale locale) =>
      alt[locale.code] ?? alt[AppLocale.en.code]!;
}
