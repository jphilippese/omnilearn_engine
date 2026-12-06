import 'fraction.dart';

/// Modèle manipulable : une forme découpée en [parts] parts égales dont
/// certaines sont coloriées. Immuable.
class FractionModelState {
  const FractionModelState({this.parts = 1, this.shaded = const {}})
      : assert(parts >= minParts && parts <= maxParts),
        _anchorParts = parts,
        _anchorShaded = shaded;

  const FractionModelState._split({
    required this.parts,
    required this.shaded,
    required int anchorParts,
    required Set<int> anchorShaded,
  })  : _anchorParts = anchorParts,
        _anchorShaded = anchorShaded;

  /// Modèle de référence (lecture seule) coloriant les premières parts.
  factory FractionModelState.of(Fraction fraction) => FractionModelState(
        parts: fraction.denominator,
        shaded: {for (var i = 0; i < fraction.numerator; i++) i},
      );

  static const minParts = 1;
  static const maxParts = 12;

  final int parts;
  final Set<int> shaded;

  /// Dernier découpage colorié à la main : les redécoupages successifs
  /// (4 → 5 → 6) repartent de lui pour ne pas cumuler les arrondis.
  final int _anchorParts;
  final Set<int> _anchorShaded;

  Fraction get fraction => Fraction(shaded.length, parts);

  bool get canSplitMore => parts < maxParts;
  bool get canSplitLess => parts > minParts;

  /// Redécoupe la forme. Le coloriage est conservé au mieux : chaque nouvelle
  /// part est coloriée si son centre tombait dans une part coloriée du
  /// dernier découpage colorié à la main.
  FractionModelState split(int newParts) {
    final clamped = newParts.clamp(minParts, maxParts);
    if (clamped == parts) return this;
    final kept = <int>{
      for (var i = 0; i < clamped; i++)
        if (_anchorShaded
            .contains(((i + 0.5) * _anchorParts / clamped).floor()))
          i,
    };
    return FractionModelState._split(
      parts: clamped,
      shaded: kept,
      anchorParts: _anchorParts,
      anchorShaded: _anchorShaded,
    );
  }

  FractionModelState toggle(int index) {
    if (index < 0 || index >= parts) return this;
    final next = Set<int>.of(shaded);
    if (!next.remove(index)) next.add(index);
    return FractionModelState(parts: parts, shaded: next);
  }

  FractionModelState cleared() => FractionModelState(parts: parts);
}
