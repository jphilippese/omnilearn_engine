/// Avatars disponibles (emoji : aucun asset embarqué, aucun poids ajouté).
abstract final class Avatars {
  static const Map<String, String> all = {
    'fox': '🦊',
    'owl': '🦉',
    'cat': '🐱',
    'lion': '🦁',
    'panda': '🐼',
    'frog': '🐸',
    'rocket': '🚀',
    'star': '⭐',
  };

  static String glyph(String avatarId) => all[avatarId] ?? '🙂';
}
