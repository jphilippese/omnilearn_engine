import 'package:flutter/widgets.dart';
import 'package:flutter_math_fork/flutter_math.dart';

/// Formule `flutter_math_fork` qui ne déborde jamais et ne rétrécit jamais
/// (T7.1) : si elle dépasse la largeur disponible (texte agrandi ×2,
/// petits écrans), elle défile horizontalement à sa taille lisible. La clé
/// reste portée par le widget [Math] lui-même.
/// Style d'une formule : taille du jeton reçu, graisse normale (le gras
/// KaTeX a un sens mathématique et nuit à la lisibilité des fractions).
TextStyle? mathTextStyle(TextStyle? base) =>
    base?.copyWith(fontWeight: FontWeight.w400);

Widget fittedMath(String tex, {Key? key, TextStyle? textStyle}) =>
    LayoutBuilder(
      builder: (context, constraints) {
        final math =
            Math.tex(tex, key: key, textStyle: mathTextStyle(textStyle));
        if (!constraints.hasBoundedWidth) return math;
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: math,
        );
      },
    );
