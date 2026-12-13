import 'exact_value.dart';
import 'rational.dart';

/// Évaluateur d'expressions exactes pour le contenu (`NUMERIC_RESPONSE`).
///
/// L'auteur d'un item écrit le calcul à partir des nombres de l'énoncé
/// (`"(1200 * 3 * 4) / 100"`, `"pi * 6^2"`, `"sqrt(5^2 + 12^2)"`) ;
/// `SeedBundle` recalcule ainsi chaque réponse déclarée. Grammaire :
///
/// ```text
/// expr   := term (('+' | '-') term)*
/// term   := unary (('*' | '/') unary)*
/// unary  := '-' unary | power
/// power  := atom ('^' '-'? integer)?
/// atom   := number | 'pi' | 'sqrt' '(' expr ')' | '(' expr ')'
/// number := digits ('.' digits)?
/// ```
///
/// Aucun flottant : `0.1 + 0.2 = 3/10` exactement. Lève [FormatException]
/// sur toute écriture invalide ou forme non prise en charge.
abstract final class ExactExpression {
  /// Longueur maximale d'une expression de contenu.
  static const maxLength = 200;

  static ExactValue evaluate(String source) {
    if (source.length > maxLength) {
      throw FormatException('expression trop longue : "$source"');
    }
    final parser = _Parser(source);
    final value = parser.expression();
    parser.skipSpaces();
    if (!parser.atEnd) {
      throw FormatException('caractère inattendu en ${parser.pos} : "$source"');
    }
    return value;
  }

  static ExactValue? tryEvaluate(String source) {
    try {
      return evaluate(source);
    } on FormatException {
      return null;
    } on ArgumentError {
      return null;
    }
  }
}

class _Parser {
  _Parser(this.source);

  final String source;
  int pos = 0;
  int depth = 0;

  bool get atEnd => pos >= source.length;

  void skipSpaces() {
    while (!atEnd && source[pos] == ' ') {
      pos++;
    }
  }

  bool accept(String token) {
    skipSpaces();
    if (source.startsWith(token, pos)) {
      pos += token.length;
      return true;
    }
    return false;
  }

  void expect(String token) {
    if (!accept(token)) {
      throw FormatException('"$token" attendu en $pos : "$source"');
    }
  }

  ExactValue expression() {
    if (++depth > 32) throw FormatException('expression trop imbriquée');
    var value = term();
    while (true) {
      if (accept('+')) {
        value = value + term();
      } else if (accept('-')) {
        value = value - term();
      } else {
        depth--;
        return value;
      }
    }
  }

  ExactValue term() {
    var value = unary();
    while (true) {
      if (accept('*')) {
        value = value * unary();
      } else if (accept('/')) {
        value = value / unary();
      } else {
        return value;
      }
    }
  }

  ExactValue unary() => accept('-') ? -unary() : power();

  ExactValue power() {
    final base = atom();
    if (!accept('^')) return base;
    final negative = accept('-');
    skipSpaces();
    final digits = _digits();
    if (digits.isEmpty) throw FormatException('exposant entier attendu');
    final exponent = int.parse(digits);
    return base.pow(negative ? -exponent : exponent);
  }

  ExactValue atom() {
    skipSpaces();
    if (accept('(')) {
      final value = expression();
      expect(')');
      return value;
    }
    if (accept('pi')) return ExactValue(Rational.one, pi: true);
    if (accept('sqrt')) {
      expect('(');
      final value = expression();
      expect(')');
      return value.sqrt();
    }
    final whole = _digits();
    if (whole.isEmpty) {
      throw FormatException('nombre attendu en $pos : "$source"');
    }
    var text = whole;
    if (!atEnd && source[pos] == '.') {
      pos++;
      final decimals = _digits();
      if (decimals.isEmpty) throw FormatException('décimales attendues');
      text = '$whole.$decimals';
    }
    if (text.replaceAll('.', '').length > 12) {
      throw FormatException('nombre trop long : $text');
    }
    return ExactValue(Rational.parse(text));
  }

  String _digits() {
    final start = pos;
    while (!atEnd && '0123456789'.contains(source[pos])) {
      pos++;
    }
    return source.substring(start, pos);
  }
}
