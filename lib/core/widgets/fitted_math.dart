import 'package:flutter/widgets.dart';
import 'package:flutter_math_fork/flutter_math.dart';

/// Formule `flutter_math_fork` réduite à la largeur disponible plutôt que
/// de déborder (texte agrandi ×2, petits écrans). La clé reste portée par
/// le widget [Math] lui-même.
Widget fittedMath(String tex, {Key? key, TextStyle? textStyle}) => FittedBox(
      fit: BoxFit.scaleDown,
      child: Math.tex(tex, key: key, textStyle: textStyle),
    );
