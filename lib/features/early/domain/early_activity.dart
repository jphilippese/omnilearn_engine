import 'dart:math';

/// Activités Éveil (3–5 ans, Could) : générées à la volée, sans contenu en
/// base et sans aucune donnée enregistrée.
enum EarlyActivityKind { count, compare, sort }

/// Objet dessiné (`CustomPainter`).
enum EarlyShape { apple, star, block }

enum EarlyColor { red, blue }

enum EarlySize { small, big }

/// Manche d'une activité Éveil.
sealed class EarlyRound {
  const EarlyRound();
}

/// Compter de 1 à 10 : combien d'objets ? Trois choix de réponse.
final class CountRound extends EarlyRound {
  CountRound({
    required this.count,
    required this.shape,
    required List<int> choices,
  }) : choices = List.unmodifiable(choices) {
    if (count < 1 || count > EarlyActivityGenerator.maxCount) {
      throw RangeError.range(count, 1, EarlyActivityGenerator.maxCount);
    }
    if (!choices.contains(count)) throw ArgumentError('Réponse absente');
  }

  final int count;
  final EarlyShape shape;
  final List<int> choices;

  bool isCorrect(int choice) => choice == count;
}

/// Question de comparaison.
enum CompareQuestion { more, fewer }

/// Réponse de comparaison : un des deux groupes, ou « autant ».
enum CompareAnswer { left, right, same }

/// Comparer deux collections : plus / moins / autant.
final class CompareRound extends EarlyRound {
  const CompareRound({
    required this.left,
    required this.right,
    required this.question,
    required this.shape,
  });

  final int left;
  final int right;
  final CompareQuestion question;
  final EarlyShape shape;

  CompareAnswer get answer {
    if (left == right) return CompareAnswer.same;
    final leftIsMore = left > right;
    return (question == CompareQuestion.more) == leftIsMore
        ? CompareAnswer.left
        : CompareAnswer.right;
  }

  bool isCorrect(CompareAnswer choice) => choice == answer;
}

/// Critère de tri.
enum SortCriterion { size, color }

/// Objet à trier.
class SortObject {
  const SortObject({
    required this.id,
    required this.shape,
    required this.color,
    required this.size,
  });

  final int id;
  final EarlyShape shape;
  final EarlyColor color;
  final EarlySize size;
}

/// Trier par taille ou par couleur dans deux paniers.
final class SortRound extends EarlyRound {
  SortRound({required this.criterion, required List<SortObject> objects})
      : objects = List.unmodifiable(objects);

  final SortCriterion criterion;
  final List<SortObject> objects;

  /// Panier (0 ou 1) qui convient à l'objet : petit/gros, rouge/bleu.
  int basketFor(SortObject o) => switch (criterion) {
        SortCriterion.size => o.size == EarlySize.small ? 0 : 1,
        SortCriterion.color => o.color == EarlyColor.red ? 0 : 1,
      };

  bool isCorrect(SortObject o, int basket) => basketFor(o) == basket;
}

/// Générateur de manches, déterministe pour un [Random] donné.
class EarlyActivityGenerator {
  EarlyActivityGenerator([Random? random]) : _random = random ?? Random();

  final Random _random;

  static const maxCount = 10;

  /// Taille d'une collection à comparer (lisible d'un coup d'œil).
  static const maxCompare = 8;

  EarlyRound next(EarlyActivityKind kind) => switch (kind) {
        EarlyActivityKind.count => count(),
        EarlyActivityKind.compare => compare(),
        EarlyActivityKind.sort => sort(),
      };

  EarlyShape _shape() => EarlyShape.values[_random.nextInt(3)];

  CountRound count() {
    final n = 1 + _random.nextInt(maxCount);
    final choices = <int>{n};
    while (choices.length < 3) {
      // Distracteurs proches (± 1 ou 2), dans 1..10.
      final delta = (_random.nextBool() ? 1 : -1) * (1 + _random.nextInt(2));
      final c = n + delta;
      if (c >= 1 && c <= maxCount) choices.add(c);
    }
    final list = choices.toList()..sort();
    return CountRound(count: n, shape: _shape(), choices: list);
  }

  CompareRound compare() {
    final left = 1 + _random.nextInt(maxCompare);
    // Un tour sur cinq environ : autant de chaque côté.
    final right = _random.nextInt(5) == 0
        ? left
        : () {
            int r;
            do {
              r = 1 + _random.nextInt(maxCompare);
            } while (r == left);
            return r;
          }();
    return CompareRound(
      left: left,
      right: right,
      question:
          _random.nextBool() ? CompareQuestion.more : CompareQuestion.fewer,
      shape: _shape(),
    );
  }

  SortRound sort() {
    final criterion =
        _random.nextBool() ? SortCriterion.size : SortCriterion.color;
    final shape = _shape();
    final objects = <SortObject>[];
    // 4 à 6 objets, au moins un dans chaque panier.
    final total = 4 + _random.nextInt(3);
    for (var i = 0; i < total; i++) {
      final forceFirst = i == 0;
      final forceSecond = i == 1;
      final color =
          criterion == SortCriterion.color && (forceFirst || forceSecond)
              ? (forceFirst ? EarlyColor.red : EarlyColor.blue)
              : EarlyColor.values[_random.nextInt(2)];
      final size =
          criterion == SortCriterion.size && (forceFirst || forceSecond)
              ? (forceFirst ? EarlySize.small : EarlySize.big)
              : EarlySize.values[_random.nextInt(2)];
      objects.add(
        SortObject(
          id: i,
          // Le critère varie, le reste est fixe pour ne pas distraire.
          shape: shape,
          color: criterion == SortCriterion.size ? EarlyColor.red : color,
          size: criterion == SortCriterion.color ? EarlySize.big : size,
        ),
      );
    }
    objects.shuffle(_random);
    return SortRound(criterion: criterion, objects: objects);
  }
}

/// Durée maximale d'une séance Éveil : la limite du profil, plafonnée à
/// 10 minutes.
Duration earlySessionLimit(int dailyLimitMinutes) =>
    Duration(minutes: dailyLimitMinutes.clamp(1, 10));
