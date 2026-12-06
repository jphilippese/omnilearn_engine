import 'fsrs.dart';

/// Nature d'une séance.
enum SessionMode {
  /// 1 à 3 révisions espacées de 60 s à l'ouverture du profil (FR-7).
  warmUp('warm_up'),

  /// Pratique d'un concept du fil (encadrée par pré- et post-tests).
  practice('practice'),

  /// Test de positionnement de la première séance (adaptatif).
  placement('placement');

  const SessionMode(this.code);

  final String code;

  static SessionMode fromCode(String code) => values.firstWhere(
        (m) => m.code == code,
        orElse: () => throw FormatException('Mode inconnu : $code'),
      );
}

/// File d'items d'une séance, sérialisée dans l'instantané pour la reprise.
class SessionPlan {
  SessionPlan({
    required this.mode,
    required List<String> itemIds,
    this.index = 0,
  }) : itemIds = List.unmodifiable(itemIds) {
    if (itemIds.isEmpty) throw ArgumentError('Séance vide');
    if (index < 0 || index >= itemIds.length) {
      throw RangeError.index(index, itemIds, 'index');
    }
  }

  factory SessionPlan.fromJson(Map<String, Object?> json) {
    final ids = json['itemIds'];
    final mode = json['mode'] ?? 'practice';
    final index = json['index'] ?? 0;
    if (ids is! List ||
        ids.isEmpty ||
        ids.any((i) => i is! String) ||
        mode is! String ||
        index is! int ||
        index < 0 ||
        index >= ids.length) {
      throw FormatException('Plan invalide : $json');
    }
    return SessionPlan(
      mode: SessionMode.fromCode(mode),
      itemIds: ids.cast<String>(),
      index: index,
    );
  }

  /// Durée maximale d'un item de révision.
  static const warmUpItemDuration = Duration(seconds: 60);
  static const maxWarmUpItems = 3;

  final SessionMode mode;
  final List<String> itemIds;
  final int index;

  String get currentItemId => itemIds[index];
  bool get isLast => index == itemIds.length - 1;
  int get position => index + 1;
  int get length => itemIds.length;

  SessionPlan advanced() =>
      SessionPlan(mode: mode, itemIds: itemIds, index: index + 1);

  Map<String, Object?> toJson() =>
      {'mode': mode.code, 'itemIds': itemIds, 'index': index};
}

/// Bilan d'un item joué, converti en note FSRS et en maîtrise.
class ItemOutcome {
  int errors = 0;
  int maxHintLevel = 0;
  final misconceptions = <String>{};
  bool completed = false;
  bool timedOut = false;

  void record({
    required bool isCorrect,
    String? misconceptionId,
    int hintLevel = 0,
  }) {
    if (!isCorrect) errors++;
    if (misconceptionId != null) misconceptions.add(misconceptionId);
    if (hintLevel > maxHintLevel) maxHintLevel = hintLevel;
  }

  /// Réussi sans erreur ni indice → good ; avec un indice ou une erreur →
  /// hard ; sinon (ou non terminé dans le temps) → again.
  FsrsRating get rating {
    if (!completed || timedOut) return FsrsRating.again;
    if (errors == 0 && maxHintLevel == 0) return FsrsRating.good;
    if (errors <= 1 && maxHintLevel <= 1) return FsrsRating.hard;
    return FsrsRating.again;
  }

  /// Score procédural (0–100) : justesse du geste.
  double get proceduralScore => switch (rating) {
        FsrsRating.good || FsrsRating.easy => 100,
        FsrsRating.hard => 60,
        FsrsRating.again => completed ? 20 : 0,
      };

  /// Score conceptuel (0–100) : absence d'erreur type détectée.
  double get conceptualScore =>
      !completed ? 0 : (misconceptions.isEmpty ? 100 : 30);
}
