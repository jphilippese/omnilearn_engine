# Rapport de relecture du contenu OmniLearn

- Version du seed : 5
- Concepts : 64 · items : 395 (brouillons : 395, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Glossaire : 38 termes, relus EN 0 · FR 0 · ES 0
- Micro-leçons : 64 / 64 (brouillons : 64, vérifiés par le fondateur : 0, relus par un enseignant : 0)

Statuts : brouillon (non relu, jamais servi en release) → vérifié par le fondateur → relu par un enseignant (nom et accord). Pour chaque item, vérifier la consigne dans chaque langue, la réponse attendue et les erreurs types, puis cocher. La signature est lancée par Philippe uniquement : `dart run tool/review_content.dart sign --level founder …`.

## 10 · `frac_represent` — Représenter une fraction

- EN : Representing fractions · ES : Representar una fracción
- Tranche : PRIMARY_6_10

### Micro-leçon · brouillon

- Idée clé
  - EN : A fraction names equal parts of one whole: the bottom number says how many equal parts, the top number says how many we take.
  - FR : Une fraction désigne des parts égales d'un tout : le nombre du bas dit en combien de parts égales on coupe, le nombre du haut dit combien on en prend.
  - ES : Una fracción nombra partes iguales de un todo: el número de abajo dice en cuántas partes iguales se corta y el de arriba cuántas se toman.
- Analogie
  - EN : Cut a cake into 4 equal slices and eat 3 of them: you have eaten 3/4 of the cake.
  - FR : Coupe un gâteau en 4 parts égales et manges-en 3 : tu as mangé les 3/4 du gâteau.
  - ES : Corta un pastel en 4 trozos iguales y cómete 3: te has comido 3/4 del pastel.
- Exemple
  - EN : Show 2/5 of a chocolate bar.
  - FR : Montre les 2/5 d'une tablette de chocolat.
  - ES : Muestra 2/5 de una tableta de chocolate.
- Étape 1
  - EN : Look at the bottom number, 5: cut the bar into 5 equal parts.
  - FR : Regarde le nombre du bas, 5 : coupe la tablette en 5 parts égales.
  - ES : Mira el número de abajo, 5: corta la tableta en 5 partes iguales.
- Étape 2
  - EN : Look at the top number, 2: colour 2 of these parts.
  - FR : Regarde le nombre du haut, 2 : colorie 2 de ces parts.
  - ES : Mira el número de arriba, 2: colorea 2 de esas partes.
- Étape 3 : `\frac{2}{5}`
  - EN : 2 coloured parts out of 5 equal parts: that is 2/5 of the bar.
  - FR : 2 parts coloriées sur 5 parts égales : ce sont les 2/5 de la tablette.
  - ES : 2 partes coloreadas de 5 partes iguales: son 2/5 de la tableta.
- Piège
  - EN : Cutting the bar into parts of different sizes.
  - FR : Couper la tablette en parts de tailles différentes.
  - ES : Cortar la tableta en partes de tamaños distintos.
- Correction
  - EN : All the parts must be the same size, otherwise it is not a fraction of the bar.
  - FR : Toutes les parts doivent avoir la même taille, sinon ce n'est pas une fraction de la tablette.
  - ES : Todas las partes deben tener el mismo tamaño; si no, no es una fracción de la tableta.
- [ ] Leçon approuvée

### `frac_represent_place` · PLACEMENT · FRACTION_MODEL · brouillon

- EN : Cut the shape into equal parts and color 1/4.
- FR : Découpe la forme en parts égales et colorie 1/4.
- ES : Divide la figura en partes iguales y colorea 1/4.
- Réponse attendue : **1/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_represent_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Cut the shape into equal parts and color 1/2.
- FR : Découpe la forme en parts égales et colorie 1/2.
- ES : Divide la figura en partes iguales y colorea 1/2.
- Réponse attendue : **1/2**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_represent_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : A chocolate bar is cut into equal pieces. Show 3/4 of the bar.
- FR : Une tablette de chocolat est coupée en parts égales. Montre les 3/4 de la tablette.
- ES : Una tableta de chocolate se corta en partes iguales. Muestra 3/4 de la tableta.
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_represent_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : A pizza is shared fairly. Show 2/3 of the pizza.
- FR : Une pizza est partagée équitablement. Montre les 2/3 de la pizza.
- ES : Una pizza se reparte en partes iguales. Muestra 2/3 de la pizza.
- Réponse attendue : **2/3**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_represent_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Cut the shape into equal parts and color 3/5.
- FR : Découpe la forme en parts égales et colorie 3/5.
- ES : Divide la figura en partes iguales y colorea 3/5.
- Réponse attendue : **3/5**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_represent_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : Cut the shape into equal parts and color 2/6.
- FR : Découpe la forme en parts égales et colorie 2/6.
- ES : Divide la figura en partes iguales y colorea 2/6.
- Réponse attendue : **2/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 20 · `frac_equivalent` — Fractions équivalentes

- EN : Equivalent fractions · ES : Fracciones equivalentes
- Tranche : PRIMARY_6_10

### Micro-leçon · brouillon

- Idée clé
  - EN : Equivalent fractions show the same amount with a different number of parts: multiply (or divide) the top and the bottom by the same number.
  - FR : Des fractions équivalentes montrent la même quantité avec un nombre de parts différent : on multiplie (ou on divise) le haut et le bas par le même nombre.
  - ES : Las fracciones equivalentes muestran la misma cantidad con otro número de partes: se multiplica (o divide) arriba y abajo por el mismo número.
- Analogie
  - EN : Half a pizza cut into 2 big slices or into 4 smaller slices is still the same amount of pizza.
  - FR : Une demi-pizza coupée en 2 grandes parts ou en 4 plus petites, c'est toujours la même quantité de pizza.
  - ES : Media pizza cortada en 2 trozos grandes o en 4 más pequeños sigue siendo la misma cantidad de pizza.
- Exemple
  - EN : Write 2/3 with 9 equal parts.
  - FR : Écris 2/3 avec 9 parts égales.
  - ES : Escribe 2/3 con 9 partes iguales.
- Étape 1 : `3 \times 3 = 9`
  - EN : We go from 3 parts to 9 parts: 3 × 3 = 9. Each part is cut into 3.
  - FR : On passe de 3 parts à 9 parts : 3 × 3 = 9. Chaque part est coupée en 3.
  - ES : Pasamos de 3 partes a 9 partes: 3 × 3 = 9. Cada parte se corta en 3.
- Étape 2 : `2 \times 3 = 6`
  - EN : Multiply the top by 3 as well: 2 × 3 = 6.
  - FR : Multiplie aussi le haut par 3 : 2 × 3 = 6.
  - ES : Multiplica también el de arriba por 3: 2 × 3 = 6.
- Étape 3 : `\frac{2}{3} = \frac{2 \times 3}{3 \times 3} = \frac{6}{9}`
  - EN : So 2/3 = 6/9: the same amount, with smaller parts.
  - FR : Donc 2/3 = 6/9 : la même quantité, avec des parts plus petites.
  - ES : Así que 2/3 = 6/9: la misma cantidad, con partes más pequeñas.
- Piège : ~~`\frac{2+1}{3+1} = \frac{3}{4}`~~
  - EN : Adding the same number to the top and the bottom: 2/3 is not equal to 3/4.
  - FR : Ajouter le même nombre en haut et en bas : 2/3 n'est pas égal à 3/4.
  - ES : Sumar el mismo número arriba y abajo: 2/3 no es igual a 3/4.
- Correction : `\frac{2 \times 3}{3 \times 3} = \frac{6}{9}`
  - EN : Always multiply (or divide) the top and the bottom by the same number.
  - FR : Multiplie (ou divise) toujours le haut et le bas par le même nombre.
  - ES : Multiplica (o divide) siempre arriba y abajo por el mismo número.
- [ ] Leçon approuvée

### `frac_equivalent_place` · PLACEMENT · FRACTION_MODEL · brouillon

- EN : Build a fraction equal to 1/2 using 6 equal parts.
- FR : Construis une fraction égale à 1/2 avec 6 parts égales.
- ES : Construye una fracción igual a 1/2 con 6 partes iguales.
- Réponse attendue : **3/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_equivalent_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Build a fraction equal to 1/3 using 6 equal parts.
- FR : Construis une fraction égale à 1/3 avec 6 parts égales.
- ES : Construye una fracción igual a 1/3 con 6 partes iguales.
- Réponse attendue : **2/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_equivalent_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Half of the garden is planted. Show the same amount using 4 equal parts.
- FR : La moitié du jardin est plantée. Montre la même quantité avec 4 parts égales.
- ES : La mitad del jardín está plantada. Muestra la misma cantidad con 4 partes iguales.
- Réponse attendue : **2/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_equivalent_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Build a fraction equal to 2/3 using 6 equal parts.
- FR : Construis une fraction égale à 2/3 avec 6 parts égales.
- ES : Construye una fracción igual a 2/3 con 6 partes iguales.
- Réponse attendue : **4/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_equivalent_003` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Build a fraction equal to 3/4 using 8 equal parts.
- FR : Construis une fraction égale à 3/4 avec 8 parts égales.
- ES : Construye una fracción igual a 3/4 con 8 partes iguales.
- Réponse attendue : **6/8**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_equivalent_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Build a fraction equal to 3/4 using 12 equal parts.
- FR : Construis une fraction égale à 3/4 avec 12 parts égales.
- ES : Construye una fracción igual a 3/4 con 12 partes iguales.
- Réponse attendue : **9/12**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_equivalent_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : Build a fraction equal to 2/5 using 10 equal parts.
- FR : Construis une fraction égale à 2/5 avec 10 parts égales.
- ES : Construye una fracción igual a 2/5 con 10 partes iguales.
- Réponse attendue : **4/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 22 · `frac_compare` — Comparer des fractions

- EN : Comparing fractions · ES : Comparar fracciones
- Tranche : PRIMARY_6_10

### Micro-leçon · brouillon

- Idée clé
  - EN : To compare two fractions, write them with the same number of parts (the same denominator), then compare the tops.
  - FR : Pour comparer deux fractions, écris-les avec le même nombre de parts (le même dénominateur), puis compare les nombres du haut.
  - ES : Para comparar dos fracciones, escríbelas con el mismo número de partes (el mismo denominador) y compara los números de arriba.
- Analogie
  - EN : It is hard to compare 2 big slices with 3 small slices: cut everything the same size, then just count.
  - FR : Difficile de comparer 2 grandes parts et 3 petites : coupe tout à la même taille, puis compte.
  - ES : Es difícil comparar 2 trozos grandes con 3 pequeños: córtalo todo del mismo tamaño y luego cuenta.
- Exemple
  - EN : Which is bigger: 3/5 or 2/3?
  - FR : Qui est le plus grand : 3/5 ou 2/3 ?
  - ES : ¿Cuál es mayor: 3/5 o 2/3?
- Étape 1 : `5 \times 3 = 15`
  - EN : Find a number of parts that works for both: 5 × 3 = 15.
  - FR : Trouve un nombre de parts qui convient aux deux : 5 × 3 = 15.
  - ES : Busca un número de partes que sirva para las dos: 5 × 3 = 15.
- Étape 2 : `\frac{3}{5} = \frac{3 \times 3}{5 \times 3} = \frac{9}{15}`
  - EN : 3/5 = 9/15.
  - FR : 3/5 = 9/15.
  - ES : 3/5 = 9/15.
- Étape 3 : `\frac{2}{3} = \frac{2 \times 5}{3 \times 5} = \frac{10}{15}`
  - EN : 2/3 = 10/15.
  - FR : 2/3 = 10/15.
  - ES : 2/3 = 10/15.
- Étape 4 : `\frac{10}{15} > \frac{9}{15}`
  - EN : 10 parts is more than 9 parts of the same size: 2/3 is bigger than 3/5.
  - FR : 10 parts, c'est plus que 9 parts de même taille : 2/3 est plus grand que 3/5.
  - ES : 10 partes son más que 9 partes del mismo tamaño: 2/3 es mayor que 3/5.
- Piège : ~~`\frac{1}{8} > \frac{1}{4}`~~
  - EN : Thinking that 1/8 is bigger than 1/4 because 8 is bigger than 4.
  - FR : Croire que 1/8 est plus grand que 1/4 parce que 8 est plus grand que 4.
  - ES : Creer que 1/8 es mayor que 1/4 porque 8 es mayor que 4.
- Correction : `\frac{1}{8} < \frac{1}{4}`
  - EN : The more parts you cut, the smaller each part: 1/8 is smaller than 1/4.
  - FR : Plus on coupe de parts, plus chaque part est petite : 1/8 est plus petit que 1/4.
  - ES : Cuantas más partes cortas, más pequeña es cada una: 1/8 es menor que 1/4.
- [ ] Leçon approuvée

### `frac_compare_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : To compare 1/2 and 3/8, first write 1/2 with 8 equal parts.
- FR : Pour comparer 1/2 et 3/8, écris d'abord 1/2 avec 8 parts égales.
- ES : Para comparar 1/2 y 3/8, escribe primero 1/2 con 8 partes iguales.
- Réponse attendue : **4/8**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_compare_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : To compare 2/3 and 3/4, first write 2/3 with 12 equal parts.
- FR : Pour comparer 2/3 et 3/4, écris d'abord 2/3 avec 12 parts égales.
- ES : Para comparar 2/3 y 3/4, escribe primero 2/3 con 12 partes iguales.
- Réponse attendue : **8/12**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_compare_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : To compare 3/4 and 5/8, first write 3/4 with 8 equal parts.
- FR : Pour comparer 3/4 et 5/8, écris d'abord 3/4 avec 8 parts égales.
- ES : Para comparar 3/4 y 5/8, escribe primero 3/4 con 8 partes iguales.
- Réponse attendue : **6/8**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_compare_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : To compare 2/5 and 3/10, first write 2/5 with 10 equal parts.
- FR : Pour comparer 2/5 et 3/10, écris d'abord 2/5 avec 10 parts égales.
- ES : Para comparar 2/5 y 3/10, escribe primero 2/5 con 10 partes iguales.
- Réponse attendue : **4/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_compare_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : To compare 1/3 and 5/12, first write 1/3 with 12 equal parts.
- FR : Pour comparer 1/3 et 5/12, écris d'abord 1/3 avec 12 parts égales.
- ES : Para comparar 1/3 y 5/12, escribe primero 1/3 con 12 partes iguales.
- Réponse attendue : **4/12**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 25 · `frac_simplify` — Simplifier une fraction

- EN : Simplifying fractions · ES : Simplificar fracciones
- Tranche : PRIMARY_6_10

### Micro-leçon · brouillon

- Idée clé
  - EN : Simplifying a fraction means writing the same amount with fewer, bigger parts: divide the top and the bottom by the same number.
  - FR : Simplifier une fraction, c'est écrire la même quantité avec moins de parts, plus grandes : on divise le haut et le bas par le même nombre.
  - ES : Simplificar una fracción es escribir la misma cantidad con menos partes, más grandes: se divide arriba y abajo por el mismo número.
- Analogie
  - EN : 6 small slices out of 8 of a pizza is the same as 3 big slices out of 4.
  - FR : 6 petites parts sur 8 d'une pizza, c'est pareil que 3 grandes parts sur 4.
  - ES : 6 trozos pequeños de 8 de una pizza es lo mismo que 3 trozos grandes de 4.
- Exemple
  - EN : Simplify 9/12.
  - FR : Simplifie 9/12.
  - ES : Simplifica 9/12.
- Étape 1 : `9 = 3 \times 3 \qquad 12 = 3 \times 4`
  - EN : Find a number that divides both 9 and 12: 3.
  - FR : Trouve un nombre qui divise à la fois 9 et 12 : 3.
  - ES : Busca un número que divida a la vez 9 y 12: 3.
- Étape 2 : `\frac{9}{12} = \frac{9 \div 3}{12 \div 3}`
  - EN : Divide the top and the bottom by 3.
  - FR : Divise le haut et le bas par 3.
  - ES : Divide arriba y abajo entre 3.
- Étape 3 : `\frac{9}{12} = \frac{3}{4}`
  - EN : 9/12 = 3/4. 3 and 4 have no common divisor left: the fraction is fully simplified.
  - FR : 9/12 = 3/4. 3 et 4 n'ont plus de diviseur commun : la fraction est entièrement simplifiée.
  - ES : 9/12 = 3/4. 3 y 4 ya no tienen divisor común: la fracción está totalmente simplificada.
- Piège : ~~`\frac{9}{12} = \frac{3}{12}`~~
  - EN : Dividing only the top, or only the bottom.
  - FR : Diviser seulement le haut, ou seulement le bas.
  - ES : Dividir solo el número de arriba, o solo el de abajo.
- Correction : `\frac{9 \div 3}{12 \div 3} = \frac{3}{4}`
  - EN : Divide the top AND the bottom by the same number.
  - FR : Divise le haut ET le bas par le même nombre.
  - ES : Divide arriba Y abajo entre el mismo número.
- [ ] Leçon approuvée

### `frac_simplify_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Simplify 2/4: show the same amount with only 2 equal parts.
- FR : Simplifie 2/4 : montre la même quantité avec seulement 2 parts égales.
- ES : Simplifica 2/4: muestra la misma cantidad con solo 2 partes iguales.
- Réponse attendue : **1/2**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_simplify_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Simplify 4/8: show the same amount with only 2 equal parts.
- FR : Simplifie 4/8 : montre la même quantité avec seulement 2 parts égales.
- ES : Simplifica 4/8: muestra la misma cantidad con solo 2 partes iguales.
- Réponse attendue : **1/2**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_simplify_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Simplify 6/9: show the same amount with only 3 equal parts.
- FR : Simplifie 6/9 : montre la même quantité avec seulement 3 parts égales.
- ES : Simplifica 6/9: muestra la misma cantidad con solo 3 partes iguales.
- Réponse attendue : **2/3**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_simplify_003` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Simplify 9/12: show the same amount with only 4 equal parts.
- FR : Simplifie 9/12 : montre la même quantité avec seulement 4 parts égales.
- ES : Simplifica 9/12: muestra la misma cantidad con solo 4 partes iguales.
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_simplify_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Simplify 10/12: show the same amount with only 6 equal parts.
- FR : Simplifie 10/12 : montre la même quantité avec seulement 6 parts égales.
- ES : Simplifica 10/12: muestra la misma cantidad con solo 6 partes iguales.
- Réponse attendue : **5/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_simplify_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : Simplify 6/8: show the same amount with only 4 equal parts.
- FR : Simplifie 6/8 : montre la même quantité avec seulement 4 parts égales.
- ES : Simplifica 6/8: muestra la misma cantidad con solo 4 partes iguales.
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 27 · `frac_add_like` — Additionner des fractions de même dénominateur

- EN : Adding fractions with the same denominator · ES : Sumar fracciones con el mismo denominador
- Tranche : PRIMARY_6_10

### Micro-leçon · brouillon

- Idée clé
  - EN : When the parts are the same size (same denominator), add the tops and keep the bottom.
  - FR : Quand les parts ont la même taille (même dénominateur), on additionne les nombres du haut et on garde celui du bas.
  - ES : Cuando las partes son del mismo tamaño (mismo denominador), se suman los de arriba y se conserva el de abajo.
- Analogie
  - EN : 2 slices plus 3 slices of the same pizza make 5 slices: the slices did not change size.
  - FR : 2 parts plus 3 parts de la même pizza font 5 parts : les parts n'ont pas changé de taille.
  - ES : 2 trozos más 3 trozos de la misma pizza son 5 trozos: los trozos no cambiaron de tamaño.
- Exemple
  - EN : Mia reads 2/7 of a book on Monday and 3/7 on Tuesday. How much has she read?
  - FR : Mia lit 2/7 d'un livre lundi et 3/7 mardi. Quelle part a-t-elle lue ?
  - ES : Mía lee 2/7 de un libro el lunes y 3/7 el martes. ¿Qué parte ha leído?
- Étape 1
  - EN : Same denominator, 7: the parts are the same size.
  - FR : Même dénominateur, 7 : les parts ont la même taille.
  - ES : Mismo denominador, 7: las partes son del mismo tamaño.
- Étape 2 : `2 + 3 = 5`
  - EN : Add the tops: 2 + 3 = 5.
  - FR : Additionne les nombres du haut : 2 + 3 = 5.
  - ES : Suma los de arriba: 2 + 3 = 5.
- Étape 3 : `\frac{2}{7} + \frac{3}{7} = \frac{5}{7}`
  - EN : Keep the bottom: she has read 5/7 of the book.
  - FR : Garde celui du bas : elle a lu les 5/7 du livre.
  - ES : Conserva el de abajo: ha leído 5/7 del libro.
- Piège : ~~`\frac{2}{7} + \frac{3}{7} = \frac{5}{14}`~~
  - EN : Adding the bottoms too.
  - FR : Additionner aussi les nombres du bas.
  - ES : Sumar también los de abajo.
- Correction : `\frac{2}{7} + \frac{3}{7} = \frac{5}{7}`
  - EN : The size of the parts does not change: keep the denominator 7.
  - FR : La taille des parts ne change pas : garde le dénominateur 7.
  - ES : El tamaño de las partes no cambia: conserva el denominador 7.
- [ ] Leçon approuvée

### `frac_add_like_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Add 1/4 + 2/4 on the model.
- FR : Additionne 1/4 + 2/4 sur le modèle.
- ES : Suma 1/4 + 2/4 en el modelo.
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_like_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Tom paints 1/5 of a fence, then 2/5 more. How much is painted?
- FR : Tom peint 1/5 d'une clôture, puis encore 2/5. Quelle part est peinte ?
- ES : Tom pinta 1/5 de una valla y luego 2/5 más. ¿Cuánto está pintado?
- Réponse attendue : **3/5**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_like_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : A pizza has 8 slices. Ana eats 2/8 and Ben eats 3/8. How much did they eat?
- FR : Une pizza a 8 parts. Ana mange 2/8 et Ben 3/8. Quelle part ont-ils mangée ?
- ES : Una pizza tiene 8 porciones. Ana come 2/8 y Ben 3/8. ¿Cuánto comieron?
- Réponse attendue : **5/8**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_like_003` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Add 1/6 + 4/6 on the model.
- FR : Additionne 1/6 + 4/6 sur le modèle.
- ES : Suma 1/6 + 4/6 en el modelo.
- Réponse attendue : **5/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_like_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Add 3/10 + 4/10 on the model.
- FR : Additionne 3/10 + 4/10 sur le modèle.
- ES : Suma 3/10 + 4/10 en el modelo.
- Réponse attendue : **7/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_like_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : Add 2/7 + 3/7 on the model.
- FR : Additionne 2/7 + 3/7 sur le modèle.
- ES : Suma 2/7 + 3/7 en el modelo.
- Réponse attendue : **5/7**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 30 · `frac_add` — Additionner des fractions

- EN : Adding fractions · ES : Sumar fracciones
- Tranche : PRIMARY_6_10

### Micro-leçon · brouillon

- Idée clé
  - EN : To add fractions with different denominators, first cut them into parts of the same size, then add the tops.
  - FR : Pour additionner des fractions de dénominateurs différents, coupe-les d'abord en parts de même taille, puis additionne les nombres du haut.
  - ES : Para sumar fracciones con denominadores distintos, córtalas primero en partes del mismo tamaño y luego suma los de arriba.
- Analogie
  - EN : You cannot add 1 big slice and 1 small slice directly: cut the big one so that all the slices are the same size.
  - FR : On ne peut pas additionner directement 1 grande part et 1 petite : coupe la grande pour que toutes les parts aient la même taille.
  - ES : No puedes sumar directamente 1 trozo grande y 1 pequeño: corta el grande para que todos los trozos tengan el mismo tamaño.
- Exemple
  - EN : Add 1/2 + 1/8.
  - FR : Calcule 1/2 + 1/8.
  - ES : Calcula 1/2 + 1/8.
- Étape 1 : `2 \times 4 = 8`
  - EN : Common denominator: 8, because 2 × 4 = 8.
  - FR : Dénominateur commun : 8, car 2 × 4 = 8.
  - ES : Denominador común: 8, porque 2 × 4 = 8.
- Étape 2 : `\frac{1}{2} = \frac{1 \times 4}{2 \times 4} = \frac{4}{8}`
  - EN : Write 1/2 in eighths: 1/2 = 4/8.
  - FR : Écris 1/2 en huitièmes : 1/2 = 4/8.
  - ES : Escribe 1/2 en octavos: 1/2 = 4/8.
- Étape 3 : `\frac{4}{8} + \frac{1}{8} = \frac{5}{8}`
  - EN : Add the tops: 4/8 + 1/8 = 5/8.
  - FR : Additionne les nombres du haut : 4/8 + 1/8 = 5/8.
  - ES : Suma los de arriba: 4/8 + 1/8 = 5/8.
- Piège : ~~`\frac{1}{2} + \frac{1}{8} = \frac{2}{10}`~~
  - EN : Adding the tops together and the bottoms together.
  - FR : Additionner les nombres du haut entre eux et ceux du bas entre eux.
  - ES : Sumar los de arriba entre sí y los de abajo entre sí.
- Correction : `\frac{4}{8} + \frac{1}{8} = \frac{5}{8}`
  - EN : First the same denominator, then add only the tops.
  - FR : D'abord le même dénominateur, puis on additionne seulement les nombres du haut.
  - ES : Primero el mismo denominador y luego suma solo los de arriba.
- [ ] Leçon approuvée

### `frac_add_place` · PLACEMENT · FRACTION_MODEL · brouillon

- EN : Add 1/4 + 1/8 on the model.
- FR : Additionne 1/4 + 1/8 sur le modèle.
- ES : Suma 1/4 + 1/8 en el modelo.
- Réponse attendue : **3/8**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Add 1/2 + 1/3 on the model.
- FR : Additionne 1/2 + 1/3 sur le modèle.
- ES : Suma 1/2 + 1/3 en el modelo.
- Réponse attendue : **5/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Léa eats 1/4 of a pie, then 1/2 of the same pie. How much did she eat?
- FR : Léa mange 1/4 d'une tarte, puis 1/2 de la même tarte. Quelle part a-t-elle mangée ?
- ES : Lea come 1/4 de una tarta y luego 1/2 de la misma tarta. ¿Cuánto comió?
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : A ribbon: 1/3 is red and 1/6 is blue. Which fraction of the ribbon is colored?
- FR : Un ruban : 1/3 est rouge et 1/6 est bleu. Quelle fraction du ruban est colorée ?
- ES : Una cinta: 1/3 es roja y 1/6 es azul. ¿Qué fracción de la cinta está coloreada?
- Réponse attendue : **1/2**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Add 1/4 + 1/3 on the model.
- FR : Additionne 1/4 + 1/3 sur le modèle.
- ES : Suma 1/4 + 1/3 en el modelo.
- Réponse attendue : **7/12**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : Add 1/2 + 1/6 on the model.
- FR : Additionne 1/2 + 1/6 sur le modèle.
- ES : Suma 1/2 + 1/6 en el modelo.
- Réponse attendue : **2/3**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 32 · `frac_multiply_whole` — Multiplier une fraction par un entier

- EN : Multiplying a fraction by a whole number · ES : Multiplicar una fracción por un número entero
- Tranche : PRIMARY_6_10

### Micro-leçon · brouillon

- Idée clé
  - EN : Multiplying a fraction by a whole number means adding it several times: multiply the top, keep the bottom.
  - FR : Multiplier une fraction par un nombre entier, c'est l'additionner plusieurs fois : on multiplie le haut et on garde le bas.
  - ES : Multiplicar una fracción por un número entero es sumarla varias veces: se multiplica el de arriba y se conserva el de abajo.
- Analogie
  - EN : 3 friends each eat 2/10 of a cake: together they eat 6/10 of the cake.
  - FR : 3 amis mangent chacun 2/10 d'un gâteau : ensemble, ils en mangent les 6/10.
  - ES : 3 amigos se comen cada uno 2/10 de un pastel: juntos se comen 6/10 del pastel.
- Exemple
  - EN : Calculate 4 × 2/9.
  - FR : Calcule 4 × 2/9.
  - ES : Calcula 4 × 2/9.
- Étape 1 : `4 \times \frac{2}{9} = \frac{2}{9} + \frac{2}{9} + \frac{2}{9} + \frac{2}{9}`
  - EN : 4 × 2/9 means 2/9 + 2/9 + 2/9 + 2/9.
  - FR : 4 × 2/9, c'est 2/9 + 2/9 + 2/9 + 2/9.
  - ES : 4 × 2/9 es 2/9 + 2/9 + 2/9 + 2/9.
- Étape 2 : `4 \times 2 = 8`
  - EN : Multiply the top: 4 × 2 = 8.
  - FR : Multiplie le haut : 4 × 2 = 8.
  - ES : Multiplica el de arriba: 4 × 2 = 8.
- Étape 3 : `4 \times \frac{2}{9} = \frac{8}{9}`
  - EN : Keep the bottom: 4 × 2/9 = 8/9.
  - FR : Garde le bas : 4 × 2/9 = 8/9.
  - ES : Conserva el de abajo: 4 × 2/9 = 8/9.
- Piège : ~~`4 \times \frac{2}{9} = \frac{8}{36}`~~
  - EN : Multiplying the bottom as well.
  - FR : Multiplier aussi le nombre du bas.
  - ES : Multiplicar también el de abajo.
- Correction : `4 \times \frac{2}{9} = \frac{8}{9}`
  - EN : Only the number of parts grows; the parts are still ninths.
  - FR : Seul le nombre de parts augmente ; les parts restent des neuvièmes.
  - ES : Solo aumenta el número de partes; las partes siguen siendo novenos.
- [ ] Leçon approuvée

### `frac_multiply_whole_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : 2 × 1/4 means 1/4 + 1/4. Build it on the model.
- FR : 2 × 1/4, c'est 1/4 + 1/4. Construis-le sur le modèle.
- ES : 2 × 1/4 es 1/4 + 1/4. Constrúyelo en el modelo.
- Réponse attendue : **1/2**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_multiply_whole_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : 2 × 3/8 means 3/8 + 3/8. Build it on the model.
- FR : 2 × 3/8, c'est 3/8 + 3/8. Construis-le sur le modèle.
- ES : 2 × 3/8 es 3/8 + 3/8. Constrúyelo en el modelo.
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_multiply_whole_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : 2 × 2/6 means 2/6 + 2/6. Build it on the model.
- FR : 2 × 2/6, c'est 2/6 + 2/6. Construis-le sur le modèle.
- ES : 2 × 2/6 es 2/6 + 2/6. Constrúyelo en el modelo.
- Réponse attendue : **2/3**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_multiply_whole_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : 2 × 2/5 means 2/5 + 2/5. Build it on the model.
- FR : 2 × 2/5, c'est 2/5 + 2/5. Construis-le sur le modèle.
- ES : 2 × 2/5 es 2/5 + 2/5. Constrúyelo en el modelo.
- Réponse attendue : **4/5**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_multiply_whole_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : 2 × 1/6 means 1/6 + 1/6. Build it on the model.
- FR : 2 × 1/6, c'est 1/6 + 1/6. Construis-le sur le modèle.
- ES : 2 × 1/6 es 1/6 + 1/6. Constrúyelo en el modelo.
- Réponse attendue : **1/3**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_b_ar_02` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A 45-gallon tank is 2/3 full. How many gallons are in it?
- FR : Une cuve de 45 gallons est remplie aux 2/3. Combien de gallons contient-elle ?
- ES : — (repli anglais)
- Réponse attendue : **30**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 34 · `frac_decimal` — Fractions et nombres décimaux (dixièmes)

- EN : Fractions and decimals (tenths) · ES : Fracciones y decimales (décimas)
- Tranche : PRIMARY_6_10

### Micro-leçon · brouillon

- Idée clé
  - EN : Tenths link fractions and decimals: 1/10 = 0.1. Write the fraction with 10 parts, then read it as a decimal.
  - FR : Les dixièmes relient fractions et nombres décimaux : 1/10 = 0,1. Écris la fraction avec 10 parts, puis lis-la comme un nombre décimal.
  - ES : Las décimas unen fracciones y decimales: 1/10 = 0,1. Escribe la fracción con 10 partes y léela como un número decimal.
- Analogie
  - EN : On a ruler, each centimetre is cut into 10 millimetres: 7 millimetres is 7/10 of a centimetre, or 0.7 cm.
  - FR : Sur une règle, chaque centimètre est coupé en 10 millimètres : 7 millimètres, c'est 7/10 de centimètre, soit 0,7 cm.
  - ES : En una regla, cada centímetro se divide en 10 milímetros: 7 milímetros son 7/10 de centímetro, o sea 0,7 cm.
- Exemple
  - EN : Write 1/2 as a decimal.
  - FR : Écris 1/2 sous forme de nombre décimal.
  - ES : Escribe 1/2 como número decimal.
- Étape 1 : `2 \times 5 = 10`
  - EN : To get 10 parts, multiply 2 by 5.
  - FR : Pour obtenir 10 parts, multiplie 2 par 5.
  - ES : Para obtener 10 partes, multiplica 2 por 5.
- Étape 2 : `\frac{1}{2} = \frac{1 \times 5}{2 \times 5} = \frac{5}{10}`
  - EN : Do the same to the top: 1/2 = 5/10.
  - FR : Fais pareil en haut : 1/2 = 5/10.
  - ES : Haz lo mismo arriba: 1/2 = 5/10.
- Étape 3 : `\frac{5}{10} = 0.5`
  - EN : 5 tenths is 0.5.
  - FR : 5 dixièmes, c'est 0,5.
  - ES : 5 décimas son 0,5.
- Piège : ~~`\frac{1}{2} = 1.2`~~
  - EN : Writing the digits of the fraction side by side: 1/2 is not 1.2.
  - FR : Écrire les chiffres de la fraction côte à côte : 1/2 n'est pas 1,2.
  - ES : Escribir las cifras de la fracción una al lado de otra: 1/2 no es 1,2.
- Correction : `\frac{1}{2} = \frac{5}{10} = 0.5`
  - EN : First write the fraction in tenths: the decimal shows the number of tenths.
  - FR : Écris d'abord la fraction en dixièmes : le nombre décimal montre le nombre de dixièmes.
  - ES : Escribe primero la fracción en décimas: el decimal muestra el número de décimas.
- [ ] Leçon approuvée

### `frac_decimal_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Write 1/2 in tenths (with 10 equal parts). Which decimal is it?
- FR : Écris 1/2 en dixièmes (avec 10 parts égales). Quel nombre décimal est-ce ?
- ES : Escribe 1/2 en décimas (con 10 partes iguales). ¿Qué número decimal es?
- Réponse attendue : **5/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_decimal_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Write 1/5 in tenths (with 10 equal parts). Which decimal is it?
- FR : Écris 1/5 en dixièmes (avec 10 parts égales). Quel nombre décimal est-ce ?
- ES : Escribe 1/5 en décimas (con 10 partes iguales). ¿Qué número decimal es?
- Réponse attendue : **2/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_decimal_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Write 3/5 in tenths (with 10 equal parts). Which decimal is it?
- FR : Écris 3/5 en dixièmes (avec 10 parts égales). Quel nombre décimal est-ce ?
- ES : Escribe 3/5 en décimas (con 10 partes iguales). ¿Qué número decimal es?
- Réponse attendue : **6/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_decimal_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Write 4/5 in tenths (with 10 equal parts). Which decimal is it?
- FR : Écris 4/5 en dixièmes (avec 10 parts égales). Quel nombre décimal est-ce ?
- ES : Escribe 4/5 en décimas (con 10 partes iguales). ¿Qué número decimal es?
- Réponse attendue : **8/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_decimal_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : Write 2/5 in tenths (with 10 equal parts). Which decimal is it?
- FR : Écris 2/5 en dixièmes (avec 10 parts égales). Quel nombre décimal est-ce ?
- ES : Escribe 2/5 en décimas (con 10 partes iguales). ¿Qué número decimal es?
- Réponse attendue : **4/10**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 36 · `frac_add_to_one` — Compléter jusqu'à l'unité

- EN : Making a whole · ES : Completar la unidad
- Tranche : PRIMARY_6_10

### Micro-leçon · brouillon

- Idée clé
  - EN : A whole is all the parts together: 7/7 = 1. To complete the whole, count the missing parts.
  - FR : Un tout, ce sont toutes les parts réunies : 7/7 = 1. Pour compléter le tout, compte les parts qui manquent.
  - ES : Un todo son todas las partes juntas: 7/7 = 1. Para completar el todo, cuenta las partes que faltan.
- Analogie
  - EN : A box of 6 eggs holds 4 eggs: 2 more eggs fill it. 4/6 + 2/6 = 6/6 = 1 full box.
  - FR : Une boîte de 6 œufs en contient 4 : 2 œufs de plus la remplissent. 4/6 + 2/6 = 6/6 = 1 boîte pleine.
  - ES : Una caja de 6 huevos tiene 4: con 2 huevos más se llena. 4/6 + 2/6 = 6/6 = 1 caja llena.
- Exemple
  - EN : A tank is 3/7 full. How much is needed to fill it?
  - FR : Une cuve est remplie aux 3/7. Combien faut-il ajouter pour la remplir ?
  - ES : Un depósito está lleno en 3/7. ¿Cuánto falta para llenarlo?
- Étape 1 : `1 = \frac{7}{7}`
  - EN : Full means 7/7.
  - FR : Pleine, c'est 7/7.
  - ES : Lleno significa 7/7.
- Étape 2 : `7 - 3 = 4`
  - EN : Missing parts: 7 − 3 = 4.
  - FR : Parts manquantes : 7 − 3 = 4.
  - ES : Partes que faltan: 7 − 3 = 4.
- Étape 3 : `\frac{3}{7} + \frac{4}{7} = \frac{7}{7} = 1`
  - EN : We need 4/7 more: 3/7 + 4/7 = 7/7 = 1.
  - FR : Il faut encore 4/7 : 3/7 + 4/7 = 7/7 = 1.
  - ES : Faltan 4/7: 3/7 + 4/7 = 7/7 = 1.
- Piège : ~~`1 - \frac{3}{7} = 4`~~
  - EN : Forgetting the denominator: 1 − 3/7 is not 4.
  - FR : Oublier le dénominateur : 1 − 3/7, ce n'est pas 4.
  - ES : Olvidar el denominador: 1 − 3/7 no es 4.
- Correction : `1 - \frac{3}{7} = \frac{4}{7}`
  - EN : The answer is a number of sevenths: 4/7.
  - FR : La réponse est un nombre de septièmes : 4/7.
  - ES : La respuesta es un número de séptimos: 4/7.
- [ ] Leçon approuvée

### `frac_add_to_one_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : 1/4 of the cake is eaten and 3/4 is left. Add them: how much cake was there?
- FR : 1/4 du gâteau est mangé et il en reste 3/4. Additionne : combien de gâteau y avait-il ?
- ES : Se comió 1/4 del pastel y quedan 3/4. Súmalos: ¿cuánto pastel había?
- Réponse attendue : **1/1**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_to_one_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : 2/5 of the cake is eaten and 3/5 is left. Add them: how much cake was there?
- FR : 2/5 du gâteau est mangé et il en reste 3/5. Additionne : combien de gâteau y avait-il ?
- ES : Se comió 2/5 del pastel y quedan 3/5. Súmalos: ¿cuánto pastel había?
- Réponse attendue : **1/1**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_to_one_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : 3/8 of the cake is eaten and 5/8 is left. Add them: how much cake was there?
- FR : 3/8 du gâteau est mangé et il en reste 5/8. Additionne : combien de gâteau y avait-il ?
- ES : Se comió 3/8 del pastel y quedan 5/8. Súmalos: ¿cuánto pastel había?
- Réponse attendue : **1/1**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_to_one_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : 5/6 of the cake is eaten and 1/6 is left. Add them: how much cake was there?
- FR : 5/6 du gâteau est mangé et il en reste 1/6. Additionne : combien de gâteau y avait-il ?
- ES : Se comió 5/6 del pastel y quedan 1/6. Súmalos: ¿cuánto pastel había?
- Réponse attendue : **1/1**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_add_to_one_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : 1/3 of the cake is eaten and 2/3 is left. Add them: how much cake was there?
- FR : 1/3 du gâteau est mangé et il en reste 2/3. Additionne : combien de gâteau y avait-il ?
- ES : Se comió 1/3 del pastel y quedan 2/3. Súmalos: ¿cuánto pastel había?
- Réponse attendue : **1/1**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 38 · `frac_word_problems` — Problèmes avec des fractions

- EN : Fraction word problems · ES : Problemas con fracciones
- Tranche : PRIMARY_6_10

### Micro-leçon · brouillon

- Idée clé
  - EN : Read the story, find the whole and the parts, then choose the operation: putting together means adding, taking away means subtracting.
  - FR : Lis l'histoire, trouve le tout et les parts, puis choisis l'opération : réunir, c'est additionner ; enlever, c'est soustraire.
  - ES : Lee la historia, busca el todo y las partes y elige la operación: juntar es sumar; quitar es restar.
- Analogie
  - EN : Be a detective: first find the clues (the fractions), then decide what happens to them.
  - FR : Sois détective : trouve d'abord les indices (les fractions), puis décide ce qui leur arrive.
  - ES : Sé detective: primero busca las pistas (las fracciones) y luego decide qué les pasa.
- Exemple
  - EN : Sam walks 1/4 of a path before lunch and 3/8 after lunch. What part of the path has he walked?
  - FR : Sam parcourt 1/4 d'un chemin avant le déjeuner et 3/8 après. Quelle part du chemin a-t-il parcourue ?
  - ES : Sam recorre 1/4 de un camino antes de comer y 3/8 después. ¿Qué parte del camino ha recorrido?
- Étape 1 : `\frac{1}{4} + \frac{3}{8}`
  - EN : Clues: 1/4 and 3/8 of the same path. He walks both parts: we add.
  - FR : Indices : 1/4 et 3/8 du même chemin. Il parcourt les deux : on additionne.
  - ES : Pistas: 1/4 y 3/8 del mismo camino. Recorre las dos partes: sumamos.
- Étape 2 : `\frac{1}{4} = \frac{2}{8}`
  - EN : Common denominator 8: 1/4 = 2/8.
  - FR : Dénominateur commun 8 : 1/4 = 2/8.
  - ES : Denominador común 8: 1/4 = 2/8.
- Étape 3 : `\frac{2}{8} + \frac{3}{8} = \frac{5}{8}`
  - EN : 2/8 + 3/8 = 5/8.
  - FR : 2/8 + 3/8 = 5/8.
  - ES : 2/8 + 3/8 = 5/8.
- Étape 4
  - EN : Answer with a sentence: Sam has walked 5/8 of the path.
  - FR : Réponds par une phrase : Sam a parcouru les 5/8 du chemin.
  - ES : Responde con una frase: Sam ha recorrido 5/8 del camino.
- Piège : ~~`\frac{1}{4} + \frac{3}{8} = \frac{4}{12}`~~
  - EN : Adding the fractions before giving them the same denominator.
  - FR : Additionner les fractions avant de leur donner le même dénominateur.
  - ES : Sumar las fracciones antes de darles el mismo denominador.
- Correction : `\frac{2}{8} + \frac{3}{8} = \frac{5}{8}`
  - EN : Same denominator first, then add the tops, and check that the answer makes sense in the story.
  - FR : D'abord le même dénominateur, ensuite on additionne les nombres du haut, puis on vérifie que la réponse a du sens dans l'histoire.
  - ES : Primero el mismo denominador, luego suma los de arriba y comprueba que la respuesta tiene sentido en la historia.
- [ ] Leçon approuvée

### `frac_word_problems_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Ana eats 1/4 of a pizza and Ben eats 1/3. What fraction of the pizza did they eat?
- FR : Ana mange 1/4 d'une pizza et Ben 1/3. Quelle fraction de la pizza ont-ils mangée ?
- ES : Ana come 1/4 de una pizza y Ben 1/3. ¿Qué fracción de la pizza comieron?
- Réponse attendue : **7/12**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_word_problems_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Léa paints 1/2 of a fence in the morning and 1/6 in the afternoon. How much is painted?
- FR : Léa peint 1/2 d'une clôture le matin et 1/6 l'après-midi. Quelle part est peinte ?
- ES : Lea pinta 1/2 de una valla por la mañana y 1/6 por la tarde. ¿Qué parte está pintada?
- Réponse attendue : **2/3**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_word_problems_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : A tank is 1/3 full. We add 1/6 of a tank. How full is it now?
- FR : Une cuve est remplie au 1/3. On ajoute 1/6 de cuve. Quelle part est remplie maintenant ?
- ES : Un depósito está lleno en 1/3. Añadimos 1/6 de depósito. ¿Qué parte está llena ahora?
- Réponse attendue : **1/2**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_word_problems_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Tom walks 1/2 km, then 1/4 km. How many kilometres did he walk?
- FR : Tom marche 1/2 km, puis 1/4 km. Combien de kilomètres a-t-il parcourus ?
- ES : Tom camina 1/2 km y luego 1/4 km. ¿Cuántos kilómetros caminó?
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `frac_word_problems_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : A recipe uses 2/3 of a cup of flour and 1/4 of a cup of sugar. How many cups in all?
- FR : Une recette utilise 2/3 de tasse de farine et 1/4 de tasse de sucre. Combien de tasses en tout ?
- ES : Una receta usa 2/3 de taza de harina y 1/4 de taza de azúcar. ¿Cuántas tazas en total?
- Réponse attendue : **11/12**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_a_ar_02` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Of 36 recruits, 3/4 pass the run test. How many pass?
- FR : Sur 36 recrues, les 3/4 réussissent l’épreuve de course. Combien réussissent ?
- ES : — (repli anglais)
- Réponse attendue : **27**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 40 · `ratio_proportion` — Rapports et proportions

- EN : Ratios and proportions · ES : Razones y proporciones
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : A proportion says that two ratios are equal: a/b = c/d. To find a missing value, multiply both sides to get it alone.
  - FR : Une proportion dit que deux rapports sont égaux : a/b = c/d. Pour trouver une valeur manquante, multiplie les deux membres pour l'isoler.
  - ES : Una proporción dice que dos razones son iguales: a/b = c/d. Para hallar un valor que falta, multiplica los dos miembros para dejarlo solo.
- Analogie
  - EN : A recipe for 4 people made for 8: every ingredient is multiplied by the same number, 2.
  - FR : Une recette pour 4 personnes préparée pour 8 : chaque ingrédient est multiplié par le même nombre, 2.
  - ES : Una receta para 4 personas preparada para 8: cada ingrediente se multiplica por el mismo número, 2.
- Exemple
  - EN : A drink uses 2 L of syrup for 5 L of water. How much syrup s for 15 L of water? Solve s/15 = 2/5.
  - FR : Une boisson utilise 2 L de sirop pour 5 L d'eau. Combien de sirop s pour 15 L d'eau ? Résous s/15 = 2/5.
  - ES : Una bebida usa 2 L de jarabe por 5 L de agua. ¿Cuánto jarabe s para 15 L de agua? Resuelve s/15 = 2/5.
- Étape 1 : `\frac{s}{15} = \frac{2}{5}`
  - EN : Write the proportion with the unknown on top.
  - FR : Écris la proportion avec l'inconnue en haut.
  - ES : Escribe la proporción con la incógnita arriba.
- Étape 2 : `s = \frac{2}{5} \times 15`
  - EN : Multiply both sides by 15.
  - FR : Multiplie les deux membres par 15.
  - ES : Multiplica los dos miembros por 15.
- Étape 3 : `s = \frac{30}{5} = 6`
  - EN : 2 × 15 = 30, then 30 ÷ 5 = 6.
  - FR : 2 × 15 = 30, puis 30 ÷ 5 = 6.
  - ES : 2 × 15 = 30 y luego 30 ÷ 5 = 6.
- Étape 4 : `\frac{6}{15} = \frac{2}{5}`
  - EN : Check: 6/15 = 2/5. You need 6 L of syrup.
  - FR : Vérifie : 6/15 = 2/5. Il faut 6 L de sirop.
  - ES : Comprueba: 6/15 = 2/5. Hacen falta 6 L de jarabe.
- Piège : ~~`s = 2 + 10 = 12`~~
  - EN : Adding instead of multiplying: water goes from 5 to 15, so adding 10 to the syrup.
  - FR : Additionner au lieu de multiplier : l'eau passe de 5 à 15, alors on ajoute 10 au sirop.
  - ES : Sumar en lugar de multiplicar: el agua pasa de 5 a 15, así que se suma 10 al jarabe.
- Correction : `s = 2 \times 3 = 6`
  - EN : Proportions work by multiplying: the water is multiplied by 3, so the syrup is multiplied by 3.
  - FR : Les proportions fonctionnent par multiplication : l'eau est multipliée par 3, donc le sirop aussi.
  - ES : Las proporciones funcionan multiplicando: el agua se multiplica por 3, así que el jarabe también.
- [ ] Leçon approuvée

### `ratio_proportion_place` · PLACEMENT · STEP_SOLVER · brouillon

- EN : Solve x/10 = 3/5.
- FR : Résous x/10 = 3/5.
- ES : Resuelve x/10 = 3/5.
- Réponse attendue : **x = 6**
  - Étape s1 : × 10 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ratio_proportion_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve x/6 = 2/3.
- FR : Résous x/6 = 2/3.
- ES : Resuelve x/6 = 2/3.
- Réponse attendue : **x = 4**
  - Étape s1 : × 6 → 4
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ratio_proportion_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : A recipe uses 6 eggs for 8 people. Solve x/4 = 6/8 to find the eggs needed for 4 people.
- FR : Une recette utilise 6 œufs pour 8 personnes. Résous x/4 = 6/8 pour trouver les œufs nécessaires pour 4 personnes.
- ES : Una receta usa 6 huevos para 8 personas. Resuelve x/4 = 6/8 para hallar los huevos para 4 personas.
- Réponse attendue : **x = 3**
  - Étape s1 : × 4 → 3
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ratio_proportion_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : 3 out of 5 students walk to school. In a school of 20 students, how many walk? Solve x/20 = 3/5.
- FR : 3 élèves sur 5 vont à l'école à pied. Dans une école de 20 élèves, combien y vont à pied ? Résous x/20 = 3/5.
- ES : 3 de cada 5 alumnos van a pie a la escuela. En una escuela de 20 alumnos, ¿cuántos van a pie? Resuelve x/20 = 3/5.
- Réponse attendue : **x = 12**
  - Étape s1 : × 20 → 12
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ratio_proportion_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : 4 out of 5 seeds sprout. How many of 15 seeds sprout? Solve x/15 = 4/5.
- FR : 4 graines sur 5 germent. Combien de graines germent sur 15 ? Résous x/15 = 4/5.
- ES : 4 de cada 5 semillas germinan. ¿Cuántas de 15 semillas germinan? Resuelve x/15 = 4/5.
- Réponse attendue : **x = 12**
  - Étape s1 : × 15 → 12
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ratio_proportion_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve x/9 = 2/3.
- FR : Résous x/9 = 2/3.
- ES : Resuelve x/9 = 2/3.
- Réponse attendue : **x = 6**
  - Étape s1 : × 9 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_a_ar_05` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A recipe uses 3 cups of flour for 2 cups of milk. How many cups of flour go with 8 cups of milk?
- FR : Une recette utilise 3 tasses de farine pour 2 tasses de lait. Combien de tasses de farine pour 8 tasses de lait ?
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_05` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : The ratio of boys to girls in a class of 36 is 4 : 5. How many girls are in the class?
- FR : Dans une classe de 36 élèves, le rapport garçons/filles est 4 : 5. Combien y a-t-il de filles ?
- ES : — (repli anglais)
- Réponse attendue : **20**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 42 · `unit_rate` — Taux unitaires

- EN : Unit rates · ES : Tasas unitarias
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : A unit rate is the amount for ONE unit: the price of 1 item, the distance in 1 hour. Divide the total by the number of units.
  - FR : Un taux unitaire, c'est la quantité pour UNE unité : le prix d'un article, la distance en une heure. On divise le total par le nombre d'unités.
  - ES : Una tasa unitaria es la cantidad para UNA unidad: el precio de un artículo, la distancia en una hora. Se divide el total entre el número de unidades.
- Analogie
  - EN : If 4 tickets cost 20 €, one ticket costs 20 ÷ 4 = 5 €.
  - FR : Si 4 billets coûtent 20 €, un billet coûte 20 ÷ 4 = 5 €.
  - ES : Si 4 entradas cuestan 20 €, una entrada cuesta 20 ÷ 4 = 5 €.
- Exemple
  - EN : 6 bottles cost 9 €. Find the price p of one bottle. Solve 6p = 9.
  - FR : 6 bouteilles coûtent 9 €. Trouve le prix p d'une bouteille. Résous 6p = 9.
  - ES : 6 botellas cuestan 9 €. Halla el precio p de una botella. Resuelve 6p = 9.
- Étape 1 : `6p = 9`
  - EN : 6 times the price of one bottle equals 9.
  - FR : 6 fois le prix d'une bouteille égale 9.
  - ES : 6 veces el precio de una botella es igual a 9.
- Étape 2 : `\frac{6p}{6} = \frac{9}{6}`
  - EN : Divide both sides by 6.
  - FR : Divise les deux membres par 6.
  - ES : Divide los dos miembros entre 6.
- Étape 3 : `p = 1.5`
  - EN : p = 1.5: one bottle costs 1.50 €.
  - FR : p = 1,5 : une bouteille coûte 1,50 €.
  - ES : p = 1,5: una botella cuesta 1,50 €.
- Piège : ~~`p = \frac{6}{9}`~~
  - EN : Dividing the wrong way: 6 ÷ 9 gives bottles per euro, not the price of a bottle.
  - FR : Diviser dans le mauvais sens : 6 ÷ 9 donne des bouteilles par euro, pas le prix d'une bouteille.
  - ES : Dividir al revés: 6 ÷ 9 da botellas por euro, no el precio de una botella.
- Correction : `p = \frac{9}{6} = 1.5`
  - EN : Price of one bottle = total price ÷ number of bottles.
  - FR : Prix d'une bouteille = prix total ÷ nombre de bouteilles.
  - ES : Precio de una botella = precio total ÷ número de botellas.
- [ ] Leçon approuvée

### `unit_rate_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : 4 kg of apples cost 10 €. Find the price c of 1 kg. Solve 4c = 10.
- FR : 4 kg de pommes coûtent 10 €. Trouve le prix c d'un kg. Résous 4c = 10.
- ES : 4 kg de manzanas cuestan 10 €. Halla el precio c de 1 kg. Resuelve 4c = 10.
- Réponse attendue : **c = 2.5**
  - Étape s1 : ÷ 4 → 2.5
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_rate_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : 5 pens cost 12.50 €. Find the price p of one pen. Solve 5p = 12.5.
- FR : 5 stylos coûtent 12,50 €. Trouve le prix p d'un stylo. Résous 5p = 12,5.
- ES : 5 bolígrafos cuestan 12,50 €. Halla el precio p de un bolígrafo. Resuelve 5p = 12,5.
- Réponse attendue : **p = 2.5**
  - Étape s1 : ÷ 5 → 2.5
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_rate_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : A car travels 180 km in 3 h. Find its speed v in km per hour. Solve 3v = 180.
- FR : Une voiture parcourt 180 km en 3 h. Trouve sa vitesse v en km par heure. Résous 3v = 180.
- ES : Un coche recorre 180 km en 3 h. Halla su velocidad v en km por hora. Resuelve 3v = 180.
- Réponse attendue : **v = 60**
  - Étape s1 : ÷ 3 → 60
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_rate_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A printer prints 96 pages in 8 min. Find r, the pages per minute. Solve 8r = 96.
- FR : Une imprimante imprime 96 pages en 8 min. Trouve r, le nombre de pages par minute. Résous 8r = 96.
- ES : Una impresora imprime 96 páginas en 8 min. Halla r, las páginas por minuto. Resuelve 8r = 96.
- Réponse attendue : **r = 12**
  - Étape s1 : ÷ 8 → 12
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_rate_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : 6 bottles cost 9 €. Find the price b of one bottle. Solve 6b = 9.
- FR : 6 bouteilles coûtent 9 €. Trouve le prix b d'une bouteille. Résous 6b = 9.
- ES : 6 botellas cuestan 9 €. Halla el precio b de una botella. Resuelve 6b = 9.
- Réponse attendue : **b = 1.5**
  - Étape s1 : ÷ 6 → 1.5
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_a_ar_06` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A convoy drives 195 miles in 3 hours. At that speed, how far does it drive in 5 hours?
- FR : Un convoi parcourt 195 miles en 3 heures. À cette vitesse, quelle distance parcourt-il en 5 heures ?
- ES : — (repli anglais)
- Réponse attendue : **325**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-07 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_06` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A machine caps 360 bottles in 8 minutes. How many bottles does it cap in 1 hour?
- FR : Une machine bouche 360 bouteilles en 8 minutes. Combien en bouche-t-elle en 1 heure ?
- ES : — (repli anglais)
- Réponse attendue : **2700**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-07 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 44 · `percent` — Pourcentages

- EN : Percentages · ES : Porcentajes
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : A percentage is a fraction out of 100: 30 % = 30/100 = 0.3. Taking 30 % of a number means multiplying it by 0.3.
  - FR : Un pourcentage est une fraction sur 100 : 30 % = 30/100 = 0,3. Prendre 30 % d'un nombre, c'est le multiplier par 0,3.
  - ES : Un porcentaje es una fracción sobre 100: 30 % = 30/100 = 0,3. Tomar el 30 % de un número es multiplicarlo por 0,3.
- Analogie
  - EN : A battery at 60 %: out of 100 small squares, 60 are full.
  - FR : Une batterie à 60 % : sur 100 petits carrés, 60 sont pleins.
  - ES : Una batería al 60 %: de 100 cuadritos, 60 están llenos.
- Exemple
  - EN : 30 % of a number n is 12. Find n. Solve 0.3n = 12.
  - FR : 30 % d'un nombre n valent 12. Trouve n. Résous 0,3n = 12.
  - ES : El 30 % de un número n es 12. Halla n. Resuelve 0,3n = 12.
- Étape 1 : `30\,\% = \frac{30}{100} = 0.3`
  - EN : Write 30 % as a decimal: 30/100 = 0.3.
  - FR : Écris 30 % en décimal : 30/100 = 0,3.
  - ES : Escribe 30 % como decimal: 30/100 = 0,3.
- Étape 2 : `0.3n = 12`
  - EN : Write the equation.
  - FR : Écris l'équation.
  - ES : Escribe la ecuación.
- Étape 3 : `n = \frac{12}{0.3} = 40`
  - EN : Divide both sides by 0.3: n = 40.
  - FR : Divise les deux membres par 0,3 : n = 40.
  - ES : Divide los dos miembros entre 0,3: n = 40.
- Étape 4 : `0.3 \times 40 = 12`
  - EN : Check: 30 % of 40 is 12.
  - FR : Vérifie : 30 % de 40 font 12.
  - ES : Comprueba: el 30 % de 40 es 12.
- Piège : ~~`30n = 12`~~
  - EN : Using 30 instead of 0.3 in the calculation.
  - FR : Utiliser 30 au lieu de 0,3 dans le calcul.
  - ES : Usar 30 en lugar de 0,3 en el cálculo.
- Correction : `0.3n = 12`
  - EN : Always divide the percentage by 100 first: 30 % = 0.3.
  - FR : Divise toujours le pourcentage par 100 d'abord : 30 % = 0,3.
  - ES : Divide siempre primero el porcentaje entre 100: 30 % = 0,3.
- [ ] Leçon approuvée

### `percent_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : 10 % of n is 7. Solve 0.1n = 7.
- FR : 10 % de n valent 7. Résous 0,1n = 7.
- ES : El 10 % de n es 7. Resuelve 0,1n = 7.
- Réponse attendue : **n = 70**
  - Étape s1 : ÷ 0.1 → 70
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `percent_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : 20 % of a number n is 15. Solve 0.2n = 15.
- FR : 20 % d'un nombre n valent 15. Résous 0,2n = 15.
- ES : El 20 % de un número n es 15. Resuelve 0,2n = 15.
- Réponse attendue : **n = 75**
  - Étape s1 : ÷ 0.2 → 75
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `percent_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : After a 25 % discount, a coat costs 60 €. Find the original price p. Solve 0.75p = 60.
- FR : Après une remise de 25 %, un manteau coûte 60 €. Trouve le prix initial p. Résous 0,75p = 60.
- ES : Tras un descuento del 25 %, un abrigo cuesta 60 €. Halla el precio original p. Resuelve 0,75p = 60.
- Réponse attendue : **p = 80**
  - Étape s1 : ÷ 0.75 → 80
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `percent_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A price rises by 20 % to 54 €. Find the old price p. Solve 1.2p = 54.
- FR : Un prix augmente de 20 % et passe à 54 €. Trouve l'ancien prix p. Résous 1,2p = 54.
- ES : Un precio sube un 20 % hasta 54 €. Halla el precio anterior p. Resuelve 1,2p = 54.
- Réponse attendue : **p = 45**
  - Étape s1 : ÷ 1.2 → 45
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `percent_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : 40 % of n is 18. Solve 0.4n = 18.
- FR : 40 % de n valent 18. Résous 0,4n = 18.
- ES : El 40 % de n es 18. Resuelve 0,4n = 18.
- Réponse attendue : **n = 45**
  - Étape s1 : ÷ 0.4 → 45
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_a_ar_03` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A $60 jacket is on sale for 25% off. What is the sale price?
- FR : Une veste à 60 $ est soldée à −25 %. Quel est le prix soldé ?
- ES : — (repli anglais)
- Réponse attendue : **45**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_03` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A meal costs $80. You add a 15% tip. What is the total?
- FR : Un repas coûte 80 $. Tu ajoutes 15 % de pourboire. Quel est le total ?
- ES : — (repli anglais)
- Réponse attendue : **92**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 46 · `ratio_scale` — Échelles de cartes et de plans

- EN : Scales on maps and plans · ES : Escalas de mapas y planos
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : A scale links a length on the map to the real length: multiply the map length by the scale ratio, and keep track of the units.
  - FR : Une échelle relie une longueur sur la carte à la longueur réelle : multiplie la longueur sur la carte par le rapport de l'échelle, en suivant les unités.
  - ES : Una escala relaciona una longitud del mapa con la longitud real: multiplica la longitud del mapa por la razón de la escala, vigilando las unidades.
- Analogie
  - EN : A toy car at scale 1 to 43 is 43 times smaller than the real car.
  - FR : Une petite voiture à l'échelle 1/43 est 43 fois plus petite que la vraie.
  - ES : Un coche de juguete a escala 1:43 es 43 veces más pequeño que el coche real.
- Exemple
  - EN : On a map, 1 cm represents 5 km. A river is 3.2 cm long on the map. How long is it really?
  - FR : Sur une carte, 1 cm représente 5 km. Une rivière mesure 3,2 cm sur la carte. Quelle est sa vraie longueur ?
  - ES : En un mapa, 1 cm representa 5 km. Un río mide 3,2 cm en el mapa. ¿Cuánto mide en realidad?
- Étape 1 : `\frac{5\text{ km}}{1\text{ cm}}`
  - EN : The scale as a ratio: 5 km for 1 cm.
  - FR : L'échelle en rapport : 5 km pour 1 cm.
  - ES : La escala como razón: 5 km por cada 1 cm.
- Étape 2 : `3.2\text{ cm} \times \frac{5\text{ km}}{1\text{ cm}}`
  - EN : Multiply the map length by this ratio: the centimetres cancel.
  - FR : Multiplie la longueur sur la carte par ce rapport : les centimètres se simplifient.
  - ES : Multiplica la longitud del mapa por esta razón: los centímetros se simplifican.
- Étape 3 : `= 16\text{ km}`
  - EN : 3.2 × 5 = 16: the river is 16 km long.
  - FR : 3,2 × 5 = 16 : la rivière mesure 16 km.
  - ES : 3,2 × 5 = 16: el río mide 16 km.
- Piège : ~~`3.2 \div 5 = 0.64\text{ km}`~~
  - EN : Dividing by the scale instead of multiplying.
  - FR : Diviser par l'échelle au lieu de multiplier.
  - ES : Dividir entre la escala en lugar de multiplicar.
- Correction : `3.2 \times 5 = 16\text{ km}`
  - EN : Real lengths are bigger than on the map: the result must be bigger.
  - FR : Les longueurs réelles sont plus grandes que sur la carte : le résultat doit être plus grand.
  - ES : Las longitudes reales son mayores que en el mapa: el resultado debe ser mayor.
- [ ] Leçon approuvée

### `ratio_scale_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : On a map, 1 cm stands for 5 km. Two towns are 7 cm apart on the map. What is the real distance in km?
- FR : Sur une carte, 1 cm représente 5 km. Deux villes sont à 7 cm sur la carte. Quelle est la distance réelle en km ?
- ES : En un mapa, 1 cm representa 5 km. Dos pueblos están a 7 cm en el mapa. ¿Cuál es la distancia real en km?
- Réponse attendue : **35 km**
- Démarche : 7 cm × (5 km / 1 cm)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ratio_scale_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : On a hiking map, 1 cm stands for 2 km. The trail measures 4.5 cm. How long is it in km?
- FR : Sur une carte de randonnée, 1 cm représente 2 km. Le sentier mesure 4,5 cm. Quelle est sa longueur en km ?
- ES : En un mapa de senderismo, 1 cm representa 2 km. El sendero mide 4,5 cm. ¿Cuánto mide en km?
- Réponse attendue : **9 km**
- Démarche : 4.5 cm × (2 km / 1 cm)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ratio_scale_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : On a house plan, 1 cm stands for 0.5 m. A wall measures 12 cm on the plan. How long is it in metres?
- FR : Sur un plan de maison, 1 cm représente 0,5 m. Un mur mesure 12 cm sur le plan. Quelle est sa longueur en mètres ?
- ES : En un plano de casa, 1 cm representa 0,5 m. Una pared mide 12 cm en el plano. ¿Cuánto mide en metros?
- Réponse attendue : **6 m**
- Démarche : 12 cm × (0.5 m / 1 cm)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ratio_scale_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : On a road map, 1 cm stands for 25 km. A road measures 6 cm. What is the real length in km?
- FR : Sur une carte routière, 1 cm représente 25 km. Une route mesure 6 cm. Quelle est sa longueur réelle en km ?
- ES : En un mapa de carreteras, 1 cm representa 25 km. Una carretera mide 6 cm. ¿Cuál es su longitud real en km?
- Réponse attendue : **150 km**
- Démarche : 6 cm × (25 km / 1 cm)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ratio_scale_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : On a map, 1 cm stands for 4 km. A lake is 3.5 cm long on the map. How long is it in km?
- FR : Sur une carte, 1 cm représente 4 km. Un lac mesure 3,5 cm sur la carte. Quelle est sa longueur en km ?
- ES : En un mapa, 1 cm representa 4 km. Un lago mide 3,5 cm en el mapa. ¿Cuánto mide en km?
- Réponse attendue : **14 km**
- Démarche : 3.5 cm × (4 km / 1 cm)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_a_ar_14` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : On a map, 1 inch stands for 25 miles. Two towns are 3.5 inches apart on the map. What is the real distance?
- FR : Sur une carte, 1 pouce représente 25 miles. Deux villes sont à 3,5 pouces l’une de l’autre sur la carte. Quelle est la distance réelle ?
- ES : — (repli anglais)
- Réponse attendue : **175/2**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 48 · `percent_change` — Pourcentages d'évolution

- EN : Percent increase and decrease · ES : Aumentos y descuentos porcentuales
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : An increase of x % multiplies by (1 + x/100); a decrease of x % multiplies by (1 − x/100). To go back to the starting value, divide.
  - FR : Une hausse de x % multiplie par (1 + x/100) ; une baisse de x % multiplie par (1 − x/100). Pour retrouver la valeur de départ, on divise.
  - ES : Un aumento del x % multiplica por (1 + x/100); una bajada del x % multiplica por (1 − x/100). Para volver al valor inicial, se divide.
- Analogie
  - EN : A 20 % sale: you pay 80 % of the price, so the price is multiplied by 0.8.
  - FR : Des soldes de 20 % : tu paies 80 % du prix, donc le prix est multiplié par 0,8.
  - ES : Rebajas del 20 %: pagas el 80 % del precio, así que el precio se multiplica por 0,8.
- Exemple
  - EN : After a 20 % increase, a ticket costs 30 €. What was the price p before? Solve 1.2p = 30.
  - FR : Après une hausse de 20 %, un billet coûte 30 €. Quel était le prix p avant ? Résous 1,2p = 30.
  - ES : Tras una subida del 20 %, una entrada cuesta 30 €. ¿Cuál era el precio p antes? Resuelve 1,2p = 30.
- Étape 1 : `1 + \frac{20}{100} = 1.2`
  - EN : An increase of 20 % means multiplying by 1.2.
  - FR : Une hausse de 20 %, c'est multiplier par 1,2.
  - ES : Subir un 20 % es multiplicar por 1,2.
- Étape 2 : `1.2p = 30`
  - EN : Write the equation.
  - FR : Écris l'équation.
  - ES : Escribe la ecuación.
- Étape 3 : `p = \frac{30}{1.2} = 25`
  - EN : Divide by 1.2: p = 25 €.
  - FR : Divise par 1,2 : p = 25 €.
  - ES : Divide entre 1,2: p = 25 €.
- Étape 4 : `25 \times 1.2 = 30`
  - EN : Check: 25 × 1.2 = 30.
  - FR : Vérifie : 25 × 1,2 = 30.
  - ES : Comprueba: 25 × 1,2 = 30.
- Piège : ~~`30 \times 0.8 = 24`~~
  - EN : Taking 20 % off the new price to go back: that gives 24 €, not 25 €.
  - FR : Retirer 20 % au nouveau prix pour revenir en arrière : on obtient 24 €, pas 25 €.
  - ES : Quitar un 20 % al precio nuevo para volver atrás: da 24 €, no 25 €.
- Correction : `30 \div 1.2 = 25`
  - EN : The 20 % was calculated on the old price: divide by 1.2 to undo it.
  - FR : Les 20 % ont été calculés sur l'ancien prix : divise par 1,2 pour revenir en arrière.
  - ES : El 20 % se calculó sobre el precio antiguo: divide entre 1,2 para deshacerlo.
- [ ] Leçon approuvée

### `percent_change_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : A price goes up by 20 % to 60 €. With p the old price: Solve 1.2p = 60.
- FR : Un prix augmente de 20 % et passe à 60 €. Avec p l'ancien prix : Résous 1,2p = 60.
- ES : Un precio sube un 20 % y pasa a 60 €. Con p el precio anterior: Resuelve 1,2p = 60.
- Réponse attendue : **p = 50**
  - Étape s1 : ÷ 1.2 → 50
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `percent_change_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : After a 25 % discount, a jacket costs 45 €. With p the original price: Solve 0.75p = 45.
- FR : Après une remise de 25 %, une veste coûte 45 €. Avec p le prix de départ : Résous 0,75p = 45.
- ES : Tras un descuento del 25 %, una chaqueta cuesta 45 €. Con p el precio inicial: Resuelve 0,75p = 45.
- Réponse attendue : **p = 60**
  - Étape s1 : ÷ 0.75 → 60
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `percent_change_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : A village grows by 10 % to 5500 people. With n the population before: Solve 1.1n = 5500.
- FR : Un village augmente de 10 % et compte 5500 habitants. Avec n la population d'avant : Résous 1,1n = 5500.
- ES : Un pueblo crece un 10 % hasta 5500 habitantes. Con n la población anterior: Resuelve 1,1n = 5500.
- Réponse attendue : **n = 5000**
  - Étape s1 : ÷ 1.1 → 5000
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `percent_change_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A price drops by 30 % to 42 €. With p the old price: Solve 0.7p = 42.
- FR : Un prix baisse de 30 % et passe à 42 €. Avec p l'ancien prix : Résous 0,7p = 42.
- ES : Un precio baja un 30 % hasta 42 €. Con p el precio anterior: Resuelve 0,7p = 42.
- Réponse attendue : **p = 60**
  - Étape s1 : ÷ 0.7 → 60
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `percent_change_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : A salary rises by 5 % to 2100 €. With s the old salary: Solve 1.05s = 2100.
- FR : Un salaire augmente de 5 % et passe à 2100 €. Avec s l'ancien salaire : Résous 1,05s = 2100.
- ES : Un sueldo sube un 5 % hasta 2100 €. Con s el sueldo anterior: Resuelve 1,05s = 2100.
- Réponse attendue : **s = 2000**
  - Étape s1 : ÷ 1.05 → 2000
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_a_ar_13` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A town grew from 4,000 to 4,600 people. What was the percent increase?
- FR : Une ville est passée de 4 000 à 4 600 habitants. Quel est le pourcentage d’augmentation ?
- ES : — (repli anglais)
- Réponse attendue : **15**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_13` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A price drops from $50 to $42. What is the percent decrease?
- FR : Un prix passe de 50 $ à 42 $. Quel est le pourcentage de baisse ?
- ES : — (repli anglais)
- Réponse attendue : **16**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 50 · `eq_one_step` — Équations à une étape

- EN : One-step equations · ES : Ecuaciones de un paso
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : An equation is a balance: do the same operation on both sides to get x alone. Undo + with −, and × with ÷.
  - FR : Une équation est une balance : fais la même opération des deux côtés pour isoler x. On défait + avec −, et × avec ÷.
  - ES : Una ecuación es una balanza: haz la misma operación en los dos lados para dejar x sola. Se deshace + con − y × con ÷.
- Analogie
  - EN : A balanced seesaw: if you take 3 kg off one side, take 3 kg off the other side too.
  - FR : Une balance en équilibre : si tu enlèves 3 kg d'un côté, enlève aussi 3 kg de l'autre.
  - ES : Un balancín equilibrado: si quitas 3 kg de un lado, quita también 3 kg del otro.
- Exemple
  - EN : Solve x + 9 = 15.
  - FR : Résous x + 9 = 15.
  - ES : Resuelve x + 9 = 15.
- Étape 1 : `x + 9 = 15`
  - EN : x has + 9 with it: undo it with − 9.
  - FR : x est accompagné de + 9 : on le défait avec − 9.
  - ES : x va acompañada de + 9: se deshace con − 9.
- Étape 2 : `x + 9 - 9 = 15 - 9`
  - EN : Subtract 9 from both sides.
  - FR : Soustrais 9 des deux côtés.
  - ES : Resta 9 en los dos lados.
- Étape 3 : `x = 6`
  - EN : x = 6. Check: 6 + 9 = 15.
  - FR : x = 6. Vérifie : 6 + 9 = 15.
  - ES : x = 6. Comprueba: 6 + 9 = 15.
- Piège : ~~`x + 9 - 9 = 15`~~
  - EN : Doing the operation on one side only.
  - FR : Faire l'opération d'un seul côté.
  - ES : Hacer la operación solo en un lado.
- Correction : `x + 9 - 9 = 15 - 9`
  - EN : Whatever you do on the left, do it on the right.
  - FR : Tout ce que tu fais à gauche, fais-le aussi à droite.
  - ES : Todo lo que hagas a la izquierda, hazlo también a la derecha.
- [ ] Leçon approuvée

### `eq_one_step_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve x − 4 = 9.
- FR : Résous x − 4 = 9.
- ES : Resuelve x − 4 = 9.
- Réponse attendue : **x = 13**
  - Étape s1 : + 4 → 13
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_one_step_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve x + 7 = 12.
- FR : Résous x + 7 = 12.
- ES : Resuelve x + 7 = 12.
- Réponse attendue : **x = 5**
  - Étape s1 : − 7 → 5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_one_step_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : 4 identical notebooks cost 28 €. Solve 4n = 28 to find the price of one notebook.
- FR : 4 cahiers identiques coûtent 28 €. Résous 4n = 28 pour trouver le prix d'un cahier.
- ES : 4 cuadernos iguales cuestan 28 €. Resuelve 4n = 28 para hallar el precio de un cuaderno.
- Réponse attendue : **n = 7**
  - Étape s1 : ÷ 4 → 7
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_one_step_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : Solve 6y = 42.
- FR : Résous 6y = 42.
- ES : Resuelve 6y = 42.
- Réponse attendue : **y = 7**
  - Étape s1 : ÷ 6 → 7
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_one_step_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve n + 12 = 30.
- FR : Résous n + 12 = 30.
- ES : Resuelve n + 12 = 30.
- Réponse attendue : **n = 18**
  - Étape s1 : − 12 → 18
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 60 · `eq_two_step` — Équations à deux étapes

- EN : Two-step equations · ES : Ecuaciones de dos pasos
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : With two operations, undo them in reverse order: first the + or −, then the × or ÷.
  - FR : Avec deux opérations, on les défait dans l'ordre inverse : d'abord le + ou le −, ensuite le × ou le ÷.
  - ES : Con dos operaciones, se deshacen en orden inverso: primero el + o el −, después el × o el ÷.
- Analogie
  - EN : Getting undressed: you take off your coat before your jumper, the reverse of getting dressed.
  - FR : Se déshabiller : on enlève le manteau avant le pull, à l'inverse de quand on s'habille.
  - ES : Desvestirse: te quitas el abrigo antes que el jersey, al revés que al vestirte.
- Exemple
  - EN : Solve 4x − 7 = 13.
  - FR : Résous 4x − 7 = 13.
  - ES : Resuelve 4x − 7 = 13.
- Étape 1 : `4x - 7 + 7 = 13 + 7`
  - EN : Undo − 7: add 7 to both sides.
  - FR : Défais − 7 : ajoute 7 des deux côtés.
  - ES : Deshaz − 7: suma 7 en los dos lados.
- Étape 2 : `4x = 20`
  - EN : Now 4x = 20.
  - FR : On obtient 4x = 20.
  - ES : Ahora 4x = 20.
- Étape 3 : `x = \frac{20}{4} = 5`
  - EN : Undo × 4: divide both sides by 4.
  - FR : Défais × 4 : divise les deux côtés par 4.
  - ES : Deshaz × 4: divide los dos lados entre 4.
- Étape 4 : `4 \times 5 - 7 = 13`
  - EN : Check: 4 × 5 − 7 = 13.
  - FR : Vérifie : 4 × 5 − 7 = 13.
  - ES : Comprueba: 4 × 5 − 7 = 13.
- Piège : ~~`x - 7 = \frac{13}{4}`~~
  - EN : Dividing by 4 first and forgetting to divide the − 7 as well.
  - FR : Diviser d'abord par 4 en oubliant de diviser aussi le − 7.
  - ES : Dividir primero entre 4 y olvidar dividir también el − 7.
- Correction : `4x = 20 \;\Rightarrow\; x = 5`
  - EN : Remove the + or − first, then divide.
  - FR : Enlève d'abord le + ou le −, puis divise.
  - ES : Quita primero el + o el − y luego divide.
- [ ] Leçon approuvée

### `eq_two_step_place` · PLACEMENT · STEP_SOLVER · brouillon

- EN : Solve 3x − 2 = 13.
- FR : Résous 3x − 2 = 13.
- ES : Resuelve 3x − 2 = 13.
- Réponse attendue : **x = 5**
  - Étape s1 : + 2 → 15
  - Étape s2 : ÷ 3 → 5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_two_step_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve 4x + 3 = 19.
- FR : Résous 4x + 3 = 19.
- ES : Resuelve 4x + 3 = 19.
- Réponse attendue : **x = 4**
  - Étape s1 : − 3 → 16
  - Étape s2 : ÷ 4 → 4
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_two_step_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve 3x + 5 = 20.
- FR : Résous 3x + 5 = 20.
- ES : Resuelve 3x + 5 = 20.
- Réponse attendue : **x = 5**
  - Étape s1 : − 5 → 15
  - Étape s2 : ÷ 3 → 5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_two_step_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve 2x − 3 = 11.
- FR : Résous 2x − 3 = 11.
- ES : Resuelve 2x − 3 = 11.
- Réponse attendue : **x = 7**
  - Étape s1 : + 3 → 14
  - Étape s2 : ÷ 2 → 7
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_two_step_003` · PRACTICE · STEP_SOLVER · brouillon

- EN : A taxi charges 1.50 € plus 2 € per km. The ride cost 6.50 €. Solve 2d + 1.5 = 6.5.
- FR : Un taxi facture 1,50 € plus 2 € par km. La course a coûté 6,50 €. Résous 2d + 1,5 = 6,5.
- ES : Un taxi cobra 1,50 € más 2 € por km. El viaje costó 6,50 €. Resuelve 2d + 1,5 = 6,5.
- Réponse attendue : **d = 2.5**
  - Étape s1 : − 1.5 → 5
  - Étape s2 : ÷ 2 → 2.5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_two_step_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : Solve 5x − 7 = 18.
- FR : Résous 5x − 7 = 18.
- ES : Resuelve 5x − 7 = 18.
- Réponse attendue : **x = 5**
  - Étape s1 : + 7 → 25
  - Étape s2 : ÷ 5 → 5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_two_step_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve 2x + 9 = 21.
- FR : Résous 2x + 9 = 21.
- ES : Resuelve 2x + 9 = 21.
- Réponse attendue : **x = 6**
  - Étape s1 : − 9 → 12
  - Étape s2 : ÷ 2 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_a_mk_04` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Solve 5x − 7 = 18. What is x?
- FR : Résous 5x − 7 = 18. Que vaut x ?
- ES : — (repli anglais)
- Réponse attendue : **5**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-07 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 62 · `eq_negative` — Équations avec des nombres négatifs

- EN : Equations with negative numbers · ES : Ecuaciones con números negativos
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : Negative numbers follow the same balance rules, but watch the signs: dividing by a negative number changes the sign.
  - FR : Les nombres négatifs suivent les mêmes règles de la balance, mais attention aux signes : diviser par un nombre négatif change le signe.
  - ES : Los números negativos siguen las mismas reglas de la balanza, pero cuidado con los signos: dividir entre un número negativo cambia el signo.
- Analogie
  - EN : A thermometer: from −2 °C, going down 3 degrees lands on −5 °C.
  - FR : Un thermomètre : à partir de −2 °C, descendre de 3 degrés mène à −5 °C.
  - ES : Un termómetro: desde −2 °C, bajar 3 grados lleva a −5 °C.
- Exemple
  - EN : Solve −3x + 4 = 19.
  - FR : Résous −3x + 4 = 19.
  - ES : Resuelve −3x + 4 = 19.
- Étape 1 : `-3x = 19 - 4 = 15`
  - EN : Subtract 4 from both sides.
  - FR : Soustrais 4 des deux côtés.
  - ES : Resta 4 en los dos lados.
- Étape 2 : `x = \frac{15}{-3}`
  - EN : Divide both sides by −3.
  - FR : Divise les deux côtés par −3.
  - ES : Divide los dos lados entre −3.
- Étape 3 : `x = -5`
  - EN : A positive number divided by a negative number is negative: x = −5.
  - FR : Un positif divisé par un négatif donne un négatif : x = −5.
  - ES : Un positivo dividido entre un negativo da negativo: x = −5.
- Étape 4 : `-3 \times (-5) + 4 = 19`
  - EN : Check: −3 × (−5) + 4 = 15 + 4 = 19.
  - FR : Vérifie : −3 × (−5) + 4 = 15 + 4 = 19.
  - ES : Comprueba: −3 × (−5) + 4 = 15 + 4 = 19.
- Piège : ~~`x = \frac{15}{3} = 5`~~
  - EN : Dividing by 3 instead of −3 and losing the sign.
  - FR : Diviser par 3 au lieu de −3 et perdre le signe.
  - ES : Dividir entre 3 en lugar de −3 y perder el signo.
- Correction : `x = \frac{15}{-3} = -5`
  - EN : Divide by the whole coefficient, sign included.
  - FR : Divise par le coefficient entier, signe compris.
  - ES : Divide entre el coeficiente completo, con su signo.
- [ ] Leçon approuvée

### `eq_negative_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve −x + 4 = 1.
- FR : Résous −x + 4 = 1.
- ES : Resuelve −x + 4 = 1.
- Réponse attendue : **x = 3**
  - Étape s1 : − 4 → −3
  - Étape s2 : ÷ (−1) → 3
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_negative_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve −2x + 5 = 11.
- FR : Résous −2x + 5 = 11.
- ES : Resuelve −2x + 5 = 11.
- Réponse attendue : **x = −3**
  - Étape s1 : − 5 → 6
  - Étape s2 : ÷ (−2) → −3
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_negative_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve 3x + 10 = 4.
- FR : Résous 3x + 10 = 4.
- ES : Resuelve 3x + 10 = 4.
- Réponse attendue : **x = −2**
  - Étape s1 : − 10 → −6
  - Étape s2 : ÷ 3 → −2
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_negative_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : Solve −4x − 6 = 10.
- FR : Résous −4x − 6 = 10.
- ES : Resuelve −4x − 6 = 10.
- Réponse attendue : **x = −4**
  - Étape s1 : + 6 → 16
  - Étape s2 : ÷ (−4) → −4
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_negative_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve 5x + 12 = −3.
- FR : Résous 5x + 12 = −3.
- ES : Resuelve 5x + 12 = −3.
- Réponse attendue : **x = −3**
  - Étape s1 : − 12 → −15
  - Étape s2 : ÷ 5 → −3
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_b_mk_04` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Solve −4x + 9 = −7. What is x?
- FR : Résous −4x + 9 = −7. Que vaut x ?
- ES : — (repli anglais)
- Réponse attendue : **4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-07 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 64 · `eq_fraction_coeff` — Équations à coefficients fractionnaires

- EN : Equations with fractional coefficients · ES : Ecuaciones con coeficientes fraccionarios
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : If x is multiplied by a fraction a/b, multiply both sides by the inverse fraction b/a.
  - FR : Si x est multiplié par une fraction a/b, multiplie les deux membres par la fraction inverse b/a.
  - ES : Si x está multiplicada por una fracción a/b, multiplica los dos miembros por la fracción inversa b/a.
- Analogie
  - EN : To undo 'take 3/5 of', you scale back up by 5/3.
  - FR : Pour défaire « prendre les 3/5 de », on agrandit de 5/3.
  - ES : Para deshacer «tomar 3/5 de», se amplía por 5/3.
- Exemple
  - EN : Solve (3/5)x − 2 = 7.
  - FR : Résous (3/5)x − 2 = 7.
  - ES : Resuelve (3/5)x − 2 = 7.
- Étape 1 : `\frac{3}{5}x = 9`
  - EN : Add 2 to both sides.
  - FR : Ajoute 2 des deux côtés.
  - ES : Suma 2 en los dos lados.
- Étape 2 : `x = 9 \times \frac{5}{3}`
  - EN : Multiply both sides by 5/3, the inverse of 3/5.
  - FR : Multiplie les deux côtés par 5/3, l'inverse de 3/5.
  - ES : Multiplica los dos lados por 5/3, la inversa de 3/5.
- Étape 3 : `x = \frac{45}{3} = 15`
  - EN : 9 × 5 = 45 and 45 ÷ 3 = 15.
  - FR : 9 × 5 = 45 et 45 ÷ 3 = 15.
  - ES : 9 × 5 = 45 y 45 ÷ 3 = 15.
- Étape 4 : `\frac{3}{5} \times 15 - 2 = 7`
  - EN : Check: 3/5 of 15 is 9, and 9 − 2 = 7.
  - FR : Vérifie : les 3/5 de 15 font 9, et 9 − 2 = 7.
  - ES : Comprueba: 3/5 de 15 es 9, y 9 − 2 = 7.
- Piège : ~~`x = 9 \times \frac{3}{5}`~~
  - EN : Multiplying by 3/5 again instead of its inverse.
  - FR : Multiplier encore par 3/5 au lieu de son inverse.
  - ES : Multiplicar otra vez por 3/5 en lugar de por su inversa.
- Correction : `x = 9 \times \frac{5}{3} = 15`
  - EN : Undo a multiplication by 3/5 with a multiplication by 5/3.
  - FR : On défait une multiplication par 3/5 avec une multiplication par 5/3.
  - ES : Una multiplicación por 3/5 se deshace multiplicando por 5/3.
- [ ] Leçon approuvée

### `eq_fraction_coeff_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve x/2 + 3 = 7.
- FR : Résous x/2 + 3 = 7.
- ES : Resuelve x/2 + 3 = 7.
- Réponse attendue : **x = 8**
  - Étape s1 : − 3 → 4
  - Étape s2 : × 2 → 8
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_fraction_coeff_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve (2/3)x + 1 = 5.
- FR : Résous (2/3)x + 1 = 5.
- ES : Resuelve (2/3)x + 1 = 5.
- Réponse attendue : **x = 6**
  - Étape s1 : − 1 → 4
  - Étape s2 : × 3/2 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_fraction_coeff_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : 3/4 of a class, that is 9 students, walk to school. How many students n in the class? Solve (3/4)n = 9.
- FR : Les 3/4 d'une classe, soit 9 élèves, viennent à pied. Combien d'élèves n dans la classe ? Résous (3/4)n = 9.
- ES : Los 3/4 de una clase, es decir 9 alumnos, van a pie. ¿Cuántos alumnos n hay en la clase? Resuelve (3/4)n = 9.
- Réponse attendue : **n = 12**
  - Étape s1 : × 4/3 → 12
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_fraction_coeff_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : Solve (3/5)x − 2 = 4.
- FR : Résous (3/5)x − 2 = 4.
- ES : Resuelve (3/5)x − 2 = 4.
- Réponse attendue : **x = 10**
  - Étape s1 : + 2 → 6
  - Étape s2 : × 5/3 → 10
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_fraction_coeff_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve (2/5)x = 6.
- FR : Résous (2/5)x = 6.
- ES : Resuelve (2/5)x = 6.
- Réponse attendue : **x = 15**
  - Étape s1 : × 5/2 → 15
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 65 · `eq_word_problems` — Mettre un problème en équation

- EN : Writing and solving equations from a story · ES : Plantear y resolver ecuaciones a partir de un problema
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : To turn a problem into an equation: name the unknown with a letter, translate each sentence, then solve.
  - FR : Pour mettre un problème en équation : nomme l'inconnue par une lettre, traduis chaque phrase, puis résous.
  - ES : Para plantear un problema como ecuación: nombra la incógnita con una letra, traduce cada frase y resuelve.
- Analogie
  - EN : Like translating from one language to another: '8 € per ticket' becomes 8n.
  - FR : Comme traduire d'une langue à une autre : « 8 € par billet » devient 8n.
  - ES : Como traducir de un idioma a otro: «8 € por entrada» se convierte en 8n.
- Exemple
  - EN : A cinema charges 8 € per ticket plus a 5 € booking fee. A group pays 61 €. How many tickets n?
  - FR : Un cinéma facture 8 € par billet plus 5 € de frais de réservation. Un groupe paie 61 €. Combien de billets n ?
  - ES : Un cine cobra 8 € por entrada más 5 € de gastos de reserva. Un grupo paga 61 €. ¿Cuántas entradas n?
- Étape 1
  - EN : The unknown: n, the number of tickets.
  - FR : L'inconnue : n, le nombre de billets.
  - ES : La incógnita: n, el número de entradas.
- Étape 2 : `8n + 5 = 61`
  - EN : Translate: 8 € per ticket gives 8n, plus 5 € once, for a total of 61.
  - FR : Traduis : 8 € par billet donne 8n, plus 5 € une fois, pour un total de 61.
  - ES : Traduce: 8 € por entrada da 8n, más 5 € una vez, para un total de 61.
- Étape 3 : `8n = 56 \;\Rightarrow\; n = 7`
  - EN : Solve: 8n = 56, so n = 7.
  - FR : Résous : 8n = 56, donc n = 7.
  - ES : Resuelve: 8n = 56, así que n = 7.
- Étape 4
  - EN : Answer with a sentence: the group bought 7 tickets.
  - FR : Réponds par une phrase : le groupe a acheté 7 billets.
  - ES : Responde con una frase: el grupo compró 7 entradas.
- Piège : ~~`13n = 61`~~
  - EN : Attaching the fixed fee to the unknown: (8 + 5)n.
  - FR : Accrocher les frais fixes à l'inconnue : (8 + 5)n.
  - ES : Unir los gastos fijos a la incógnita: (8 + 5)n.
- Correction : `8n + 5 = 61`
  - EN : Only the amount that repeats goes with n; the fixed fee is added once.
  - FR : Seule la quantité qui se répète va avec n ; les frais fixes s'ajoutent une seule fois.
  - ES : Solo la cantidad que se repite va con n; los gastos fijos se suman una vez.
- [ ] Leçon approuvée

### `eq_word_problems_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Concert tickets cost 7 € each plus a 5 € booking fee. The total is 47 €. With t the number of tickets: Solve 7t + 5 = 47.
- FR : Des places de concert coûtent 7 € chacune, plus 5 € de frais. Le total est de 47 €. Avec t le nombre de places : Résous 7t + 5 = 47.
- ES : Las entradas cuestan 7 € cada una más 5 € de gastos. El total es 47 €. Con t el número de entradas: Resuelve 7t + 5 = 47.
- Réponse attendue : **t = 6**
  - Étape s1 : − 5 → 42
  - Étape s2 : ÷ 7 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_word_problems_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : A phone plan costs 15 € per month plus 30 € to start. We paid 120 €. With m the number of months: Solve 15m + 30 = 120.
- FR : Un forfait coûte 15 € par mois plus 30 € à l'ouverture. On a payé 120 €. Avec m le nombre de mois : Résous 15m + 30 = 120.
- ES : Una tarifa cuesta 15 € al mes más 30 € de alta. Pagamos 120 €. Con m el número de meses: Resuelve 15m + 30 = 120.
- Réponse attendue : **m = 6**
  - Étape s1 : − 30 → 90
  - Étape s2 : ÷ 15 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_word_problems_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : A taxi charges 4 € plus 2 € per km. The ride costs 22 €. With k the distance in km: Solve 2k + 4 = 22.
- FR : Un taxi facture 4 € plus 2 € par km. La course coûte 22 €. Avec k la distance en km : Résous 2k + 4 = 22.
- ES : Un taxi cobra 4 € más 2 € por km. El viaje cuesta 22 €. Con k la distancia en km: Resuelve 2k + 4 = 22.
- Réponse attendue : **k = 9**
  - Étape s1 : − 4 → 18
  - Étape s2 : ÷ 2 → 9
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_word_problems_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A pool charges 20 € a year plus 12 € per visit. Mia paid 92 €. With v the number of visits: Solve 12v + 20 = 92.
- FR : Une piscine coûte 20 € par an plus 12 € par entrée. Mia a payé 92 €. Avec v le nombre d'entrées : Résous 12v + 20 = 92.
- ES : Una piscina cuesta 20 € al año más 12 € por entrada. Mía pagó 92 €. Con v el número de entradas: Resuelve 12v + 20 = 92.
- Réponse attendue : **v = 6**
  - Étape s1 : − 20 → 72
  - Étape s2 : ÷ 12 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `eq_word_problems_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Notebooks cost 3 € each and a bag costs 6 €. Sam spends 27 €. With c the number of notebooks: Solve 3c + 6 = 27.
- FR : Des cahiers coûtent 3 € chacun et un sac 6 €. Sam dépense 27 €. Avec c le nombre de cahiers : Résous 3c + 6 = 27.
- ES : Los cuadernos cuestan 3 € cada uno y una bolsa 6 €. Sam gasta 27 €. Con c el número de cuadernos: Resuelve 3c + 6 = 27.
- Réponse attendue : **c = 7**
  - Étape s1 : − 6 → 21
  - Étape s2 : ÷ 3 → 7
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_a_ar_10` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A phone plan costs $25 a month plus $0.10 per text. One month’s bill is $38. How many texts were sent?
- FR : Un forfait coûte 25 $ par mois plus 0,10 $ par SMS. La facture d’un mois est de 38 $. Combien de SMS ont été envoyés ?
- ES : — (repli anglais)
- Réponse attendue : **130**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_10` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Sam is 4 years older than twice Lee’s age. Sam is 30. How old is Lee?
- FR : Sam a 4 ans de plus que le double de l’âge de Lee. Sam a 30 ans. Quel âge a Lee ?
- ES : — (repli anglais)
- Réponse attendue : **13**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 66 · `slope_proportional` — Proportionnalité et pente (y = kx)

- EN : Proportional relationships and slope (y = kx) · ES : Proporcionalidad y pendiente (y = kx)
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : In a proportional situation, y = kx: the slope k is the amount of y for 1 unit of x, so k = y ÷ x.
  - FR : Dans une situation de proportionnalité, y = kx : la pente k est la quantité de y pour 1 unité de x, donc k = y ÷ x.
  - ES : En una situación proporcional, y = kx: la pendiente k es la cantidad de y por cada unidad de x, así que k = y ÷ x.
- Analogie
  - EN : Fuel: if 1 litre costs k euros, x litres cost k times x.
  - FR : Le carburant : si 1 litre coûte k euros, x litres coûtent k fois x.
  - ES : El combustible: si 1 litro cuesta k euros, x litros cuestan k por x.
- Exemple
  - EN : A candle burns 15 mm in 5 minutes (y = kx). Find k.
  - FR : Une bougie brûle de 15 mm en 5 minutes (y = kx). Trouve k.
  - ES : Una vela se consume 15 mm en 5 minutos (y = kx). Halla k.
- Étape 1 : `5k = 15`
  - EN : Replace x by 5 and y by 15.
  - FR : Remplace x par 5 et y par 15.
  - ES : Sustituye x por 5 e y por 15.
- Étape 2 : `k = \frac{15}{5} = 3`
  - EN : Divide both sides by 5.
  - FR : Divise les deux membres par 5.
  - ES : Divide los dos miembros entre 5.
- Étape 3 : `y = 3x`
  - EN : k = 3 mm per minute, so y = 3x.
  - FR : k = 3 mm par minute, donc y = 3x.
  - ES : k = 3 mm por minuto, así que y = 3x.
- Piège : ~~`k = \frac{5}{15}`~~
  - EN : Computing x ÷ y instead of y ÷ x.
  - FR : Calculer x ÷ y au lieu de y ÷ x.
  - ES : Calcular x ÷ y en lugar de y ÷ x.
- Correction : `k = \frac{15}{5} = 3`
  - EN : The slope is 'y per x': y on top, x underneath.
  - FR : La pente, c'est « y par x » : y en haut, x en bas.
  - ES : La pendiente es «y por cada x»: y arriba, x abajo.
- [ ] Leçon approuvée

### `slope_proportional_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : A tap fills 18 L in 6 min (y = kx). Find k in L per minute. Solve 6k = 18.
- FR : Un robinet remplit 18 L en 6 min (y = kx). Trouve k en L par minute. Résous 6k = 18.
- ES : Un grifo llena 18 L en 6 min (y = kx). Halla k en L por minuto. Resuelve 6k = 18.
- Réponse attendue : **k = 3**
  - Étape s1 : ÷ 6 → 3
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `slope_proportional_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : A spring stretches 12 cm under 4 kg (y = kx). Find the slope k. Solve 4k = 12.
- FR : Un ressort s'allonge de 12 cm sous 4 kg (y = kx). Trouve la pente k. Résous 4k = 12.
- ES : Un muelle se estira 12 cm con 4 kg (y = kx). Halla la pendiente k. Resuelve 4k = 12.
- Réponse attendue : **k = 3**
  - Étape s1 : ÷ 4 → 3
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `slope_proportional_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : A line y = kx passes through (5, 8). Find k. Solve 5k = 8.
- FR : Une droite y = kx passe par (5 ; 8). Trouve k. Résous 5k = 8.
- ES : Una recta y = kx pasa por (5, 8). Halla k. Resuelve 5k = 8.
- Réponse attendue : **k = 1.6**
  - Étape s1 : ÷ 5 → 1.6
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `slope_proportional_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : y = kx and y = 10 when x = 2.5. Find k. Solve 2.5k = 10.
- FR : y = kx et y = 10 quand x = 2,5. Trouve k. Résous 2,5k = 10.
- ES : y = kx e y = 10 cuando x = 2,5. Halla k. Resuelve 2,5k = 10.
- Réponse attendue : **k = 4**
  - Étape s1 : ÷ 2.5 → 4
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `slope_proportional_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : A line y = kx passes through (8, 6). Find k as a fraction. Solve 8k = 6.
- FR : Une droite y = kx passe par (8 ; 6). Trouve k sous forme de fraction. Résous 8k = 6.
- ES : Una recta y = kx pasa por (8, 6). Halla k como fracción. Resuelve 8k = 6.
- Réponse attendue : **k = 3/4**
  - Étape s1 : ÷ 8 → 3/4
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 67 · `linear_function` — Fonctions affines f(x) = mx + b

- EN : Linear functions f(x) = mx + b · ES : Funciones lineales f(x) = mx + b
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : In f(x) = mx + b, b is the starting value and m is how much f changes when x grows by 1. To find x for a given output, solve mx + b = that output.
  - FR : Dans f(x) = mx + b, b est la valeur de départ et m indique de combien f change quand x augmente de 1. Pour trouver x à partir d'une image, résous mx + b = cette image.
  - ES : En f(x) = mx + b, b es el valor inicial y m indica cuánto cambia f cuando x aumenta 1. Para hallar x a partir de un resultado, resuelve mx + b = ese resultado.
- Analogie
  - EN : A taxi: b is the pick-up fee and m is the price per kilometre.
  - FR : Un taxi : b est la prise en charge et m le prix par kilomètre.
  - ES : Un taxi: b es la bajada de bandera y m el precio por kilómetro.
- Exemple
  - EN : f(x) = 3x + 2. For which x is f(x) = 20?
  - FR : f(x) = 3x + 2. Pour quel x a-t-on f(x) = 20 ?
  - ES : f(x) = 3x + 2. ¿Para qué x se cumple f(x) = 20?
- Étape 1 : `3x + 2 = 20`
  - EN : Write the equation.
  - FR : Écris l'équation.
  - ES : Escribe la ecuación.
- Étape 2 : `3x = 18`
  - EN : Subtract 2 from both sides.
  - FR : Soustrais 2 des deux côtés.
  - ES : Resta 2 en los dos lados.
- Étape 3 : `x = 6`
  - EN : Divide by 3: x = 6.
  - FR : Divise par 3 : x = 6.
  - ES : Divide entre 3: x = 6.
- Étape 4 : `f(6) = 3 \times 6 + 2 = 20`
  - EN : Check: f(6) = 3 × 6 + 2 = 20.
  - FR : Vérifie : f(6) = 3 × 6 + 2 = 20.
  - ES : Comprueba: f(6) = 3 × 6 + 2 = 20.
- Piège : ~~`f(20) = 62`~~
  - EN : Computing f(20) instead of solving f(x) = 20.
  - FR : Calculer f(20) au lieu de résoudre f(x) = 20.
  - ES : Calcular f(20) en lugar de resolver f(x) = 20.
- Correction : `3x + 2 = 20 \;\Rightarrow\; x = 6`
  - EN : f(x) = 20 means the output is 20: look for the input x.
  - FR : f(x) = 20 veut dire que l'image vaut 20 : on cherche l'antécédent x.
  - ES : f(x) = 20 significa que el resultado es 20: se busca la x de entrada.
- [ ] Leçon approuvée

### `linear_function_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : f(x) = 2x + 1. For which x is f(x) = 11? Solve 2x + 1 = 11.
- FR : f(x) = 2x + 1. Pour quel x a-t-on f(x) = 11 ? Résous 2x + 1 = 11.
- ES : f(x) = 2x + 1. ¿Para qué x se cumple f(x) = 11? Resuelve 2x + 1 = 11.
- Réponse attendue : **x = 5**
  - Étape s1 : − 1 → 10
  - Étape s2 : ÷ 2 → 5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `linear_function_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : f(x) = 4x − 3. For which x is f(x) = 25? Solve 4x − 3 = 25.
- FR : f(x) = 4x − 3. Pour quel x a-t-on f(x) = 25 ? Résous 4x − 3 = 25.
- ES : f(x) = 4x − 3. ¿Para qué x se cumple f(x) = 25? Resuelve 4x − 3 = 25.
- Réponse attendue : **x = 7**
  - Étape s1 : + 3 → 28
  - Étape s2 : ÷ 4 → 7
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `linear_function_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : f(x) = −2x + 9. For which x is f(x) = 1? Solve −2x + 9 = 1.
- FR : f(x) = −2x + 9. Pour quel x a-t-on f(x) = 1 ? Résous −2x + 9 = 1.
- ES : f(x) = −2x + 9. ¿Para qué x se cumple f(x) = 1? Resuelve −2x + 9 = 1.
- Réponse attendue : **x = 4**
  - Étape s1 : − 9 → −8
  - Étape s2 : ÷ (−2) → 4
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `linear_function_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : f(x) = 6x + 4. For which x is f(x) = 40? Solve 6x + 4 = 40.
- FR : f(x) = 6x + 4. Pour quel x a-t-on f(x) = 40 ? Résous 6x + 4 = 40.
- ES : f(x) = 6x + 4. ¿Para qué x se cumple f(x) = 40? Resuelve 6x + 4 = 40.
- Réponse attendue : **x = 6**
  - Étape s1 : − 4 → 36
  - Étape s2 : ÷ 6 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `linear_function_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : f(x) = 3x − 7. For which x is f(x) = 14? Solve 3x − 7 = 14.
- FR : f(x) = 3x − 7. Pour quel x a-t-on f(x) = 14 ? Résous 3x − 7 = 14.
- ES : f(x) = 3x − 7. ¿Para qué x se cumple f(x) = 14? Resuelve 3x − 7 = 14.
- Réponse attendue : **x = 7**
  - Étape s1 : + 7 → 21
  - Étape s2 : ÷ 3 → 7
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_a_mk_09` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A line passes through (1, 2) and (3, 8). What is its slope?
- FR : Une droite passe par (1, 2) et (3, 8). Quelle est sa pente ?
- ES : — (repli anglais)
- Réponse attendue : **3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_09` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : f(x) = −3x + 7. What is f(4)?
- FR : f(x) = −3x + 7. Que vaut f(4) ?
- ES : — (repli anglais)
- Réponse attendue : **−5**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 68 · `system_substitution` — Systèmes simples par substitution

- EN : Simple systems by substitution · ES : Sistemas sencillos por sustitución
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : If one equation gives y in terms of x, replace y in the other equation: you get an equation with x only.
  - FR : Si une équation donne y en fonction de x, remplace y dans l'autre équation : tu obtiens une équation avec x seulement.
  - ES : Si una ecuación da y en función de x, sustituye y en la otra ecuación: obtienes una ecuación solo con x.
- Analogie
  - EN : Swapping a word for its synonym: the sentence keeps the same meaning.
  - FR : Remplacer un mot par son synonyme : la phrase garde le même sens.
  - ES : Cambiar una palabra por su sinónimo: la frase conserva el mismo sentido.
- Exemple
  - EN : y = 2x and x + y = 21. Find x and y.
  - FR : y = 2x et x + y = 21. Trouve x et y.
  - ES : y = 2x y x + y = 21. Halla x e y.
- Étape 1 : `x + 2x = 21`
  - EN : Replace y by 2x in the second equation.
  - FR : Remplace y par 2x dans la deuxième équation.
  - ES : Sustituye y por 2x en la segunda ecuación.
- Étape 2 : `3x = 21 \;\Rightarrow\; x = 7`
  - EN : 3x = 21, so x = 7.
  - FR : 3x = 21, donc x = 7.
  - ES : 3x = 21, así que x = 7.
- Étape 3 : `y = 2 \times 7 = 14`
  - EN : Then y = 2 × 7 = 14.
  - FR : Puis y = 2 × 7 = 14.
  - ES : Después y = 2 × 7 = 14.
- Étape 4
  - EN : Check in both equations: 14 = 2 × 7 and 7 + 14 = 21.
  - FR : Vérifie dans les deux équations : 14 = 2 × 7 et 7 + 14 = 21.
  - ES : Comprueba en las dos ecuaciones: 14 = 2 × 7 y 7 + 14 = 21.
- Piège
  - EN : Stopping after finding x and forgetting y.
  - FR : S'arrêter après avoir trouvé x et oublier y.
  - ES : Detenerse tras hallar x y olvidar y.
- Correction
  - EN : Once x is found, put it back into an equation to get y.
  - FR : Une fois x trouvé, remets-le dans une équation pour obtenir y.
  - ES : Cuando tengas x, sustitúyela en una ecuación para obtener y.
- [ ] Leçon approuvée

### `system_substitution_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : y = 3x and x + y = 24. Replace y in the second equation. Solve 4x = 24.
- FR : y = 3x et x + y = 24. Remplace y dans la deuxième équation. Résous 4x = 24.
- ES : y = 3x y x + y = 24. Sustituye y en la segunda ecuación. Resuelve 4x = 24.
- Réponse attendue : **x = 6**
  - Étape s1 : ÷ 4 → 6
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `system_substitution_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : y = x + 4 and x + y = 20. Replace y in the second equation. Solve 2x + 4 = 20.
- FR : y = x + 4 et x + y = 20. Remplace y dans la deuxième équation. Résous 2x + 4 = 20.
- ES : y = x + 4 y x + y = 20. Sustituye y en la segunda ecuación. Resuelve 2x + 4 = 20.
- Réponse attendue : **x = 8**
  - Étape s1 : − 4 → 16
  - Étape s2 : ÷ 2 → 8
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `system_substitution_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : y = 2x − 1 and x + y = 14. Replace y in the second equation. Solve 3x − 1 = 14.
- FR : y = 2x − 1 et x + y = 14. Remplace y dans la deuxième équation. Résous 3x − 1 = 14.
- ES : y = 2x − 1 y x + y = 14. Sustituye y en la segunda ecuación. Resuelve 3x − 1 = 14.
- Réponse attendue : **x = 5**
  - Étape s1 : + 1 → 15
  - Étape s2 : ÷ 3 → 5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `system_substitution_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : y = 4x and x + y = 35. Replace y in the second equation. Solve 5x = 35.
- FR : y = 4x et x + y = 35. Remplace y dans la deuxième équation. Résous 5x = 35.
- ES : y = 4x y x + y = 35. Sustituye y en la segunda ecuación. Resuelve 5x = 35.
- Réponse attendue : **x = 7**
  - Étape s1 : ÷ 5 → 7
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `system_substitution_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : y = x + 6 and x + y = 30. Replace y in the second equation. Solve 2x + 6 = 30.
- FR : y = x + 6 et x + y = 30. Remplace y dans la deuxième équation. Résous 2x + 6 = 30.
- ES : y = x + 6 y x + y = 30. Sustituye y en la segunda ecuación. Resuelve 2x + 6 = 30.
- Réponse attendue : **x = 12**
  - Étape s1 : − 6 → 24
  - Étape s2 : ÷ 2 → 12
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_a_mk_08` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : x + y = 10 and y = 2x + 1. What is x?
- FR : x + y = 10 et y = 2x + 1. Que vaut x ?
- ES : — (repli anglais)
- Réponse attendue : **3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 70 · `unit_conversion` — Conversions d'unités

- EN : Unit conversions · ES : Conversiones de unidades
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : To convert, multiply by a conversion factor equal to 1, such as 1000 m / 1 km: the old unit cancels, the new one remains.
  - FR : Pour convertir, multiplie par un facteur de conversion égal à 1, comme 1000 m / 1 km : l'ancienne unité se simplifie, la nouvelle reste.
  - ES : Para convertir, multiplica por un factor de conversión igual a 1, como 1000 m / 1 km: la unidad antigua se simplifica y queda la nueva.
- Analogie
  - EN : Changing a note for coins: the amount is the same, only the coins differ.
  - FR : Faire la monnaie d'un billet : la somme est la même, seules les pièces changent.
  - ES : Cambiar un billete por monedas: la cantidad es la misma, solo cambian las monedas.
- Exemple
  - EN : Convert 72 km/h into m/s.
  - FR : Convertis 72 km/h en m/s.
  - ES : Convierte 72 km/h en m/s.
- Étape 1 : `72\,\frac{\text{km}}{\text{h}} \times \frac{1000\text{ m}}{1\text{ km}}`
  - EN : Kilometres to metres: multiply by 1000 m / 1 km.
  - FR : Des kilomètres aux mètres : multiplie par 1000 m / 1 km.
  - ES : De kilómetros a metros: multiplica por 1000 m / 1 km.
- Étape 2 : `\times \frac{1\text{ h}}{3600\text{ s}}`
  - EN : Hours to seconds: multiply by 1 h / 3600 s.
  - FR : Des heures aux secondes : multiplie par 1 h / 3600 s.
  - ES : De horas a segundos: multiplica por 1 h / 3600 s.
- Étape 3 : `= 20\,\frac{\text{m}}{\text{s}}`
  - EN : 72 × 1000 ÷ 3600 = 20: the speed is 20 m/s.
  - FR : 72 × 1000 ÷ 3600 = 20 : la vitesse est de 20 m/s.
  - ES : 72 × 1000 ÷ 3600 = 20: la velocidad es 20 m/s.
- Piège : ~~`72\text{ km} \times \frac{1\text{ km}}{1000\text{ m}}`~~
  - EN : Writing the factor upside down: the unit does not cancel.
  - FR : Écrire le facteur à l'envers : l'unité ne se simplifie pas.
  - ES : Escribir el factor al revés: la unidad no se simplifica.
- Correction : `72\text{ km} \times \frac{1000\text{ m}}{1\text{ km}}`
  - EN : Put the unit you want to remove on the opposite side of the fraction so that it cancels.
  - FR : Place l'unité à faire disparaître de l'autre côté de la fraction pour qu'elle se simplifie.
  - ES : Pon la unidad que quieres quitar en el lado opuesto de la fracción para que se simplifique.
- [ ] Leçon approuvée

### `unit_conversion_place` · PLACEMENT · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A rope is 750 cm long. How many metres is that?
- FR : Une corde mesure 750 cm. Combien de mètres cela fait-il ?
- ES : Una cuerda mide 750 cm. ¿Cuántos metros son?
- Réponse attendue : **7.5 m**
- Démarche : 750 cm × (1 m / 100 cm)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_conversion_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A bag of flour weighs 3.2 kg. How many grams is that?
- FR : Un sac de farine pèse 3,2 kg. Combien de grammes cela fait-il ?
- ES : Una bolsa de harina pesa 3,2 kg. ¿Cuántos gramos son?
- Réponse attendue : **3200 g**
- Démarche : 3.2 kg × (1000 g / 1 kg)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_conversion_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A school run is 2.5 km long. How many metres is that?
- FR : Le parcours de l'école mesure 2,5 km. Combien de mètres cela fait-il ?
- ES : El recorrido escolar mide 2,5 km. ¿Cuántos metros son?
- Réponse attendue : **2500 m**
- Démarche : 2.5 km × (1000 m / 1 km)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_conversion_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A train travels at 90 km/h. What is its speed in m/s?
- FR : Un train roule à 90 km/h. Quelle est sa vitesse en m/s ?
- ES : Un tren va a 90 km/h. ¿Cuál es su velocidad en m/s?
- Réponse attendue : **25 m/s**
- Démarche : 90 km/h × (1000 m / 1 km) × (1 h / 60 min) × (1 min / 60 s)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_conversion_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A race is 4500 m long. How many kilometres is that?
- FR : Une course mesure 4500 m. Combien de kilomètres cela fait-il ?
- ES : Una carrera mide 4500 m. ¿Cuántos kilómetros son?
- Réponse attendue : **4.5 km**
- Démarche : 4500 m × (1 km / 1000 m)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_conversion_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A film lasts 2.5 h. How many minutes is that?
- FR : Un film dure 2,5 h. Combien de minutes cela fait-il ?
- ES : Una película dura 2,5 h. ¿Cuántos minutos son?
- Réponse attendue : **150 min**
- Démarche : 2.5 h × (60 min / 1 h)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 72 · `unit_speed` — Convertir des débits et vitesses

- EN : Converting rates (km/h, m/s, L/min) · ES : Convertir velocidades y caudales
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : A rate has two units, like m/s or L/min. Convert the unit on top and the unit underneath, one at a time.
  - FR : Un débit ou une vitesse a deux unités, comme m/s ou L/min. Convertis l'unité du haut puis celle du bas, une à la fois.
  - ES : Un caudal o una velocidad tiene dos unidades, como m/s o L/min. Convierte la unidad de arriba y luego la de abajo, una cada vez.
- Analogie
  - EN : Two doors to open: the unit on top, then the unit underneath.
  - FR : Deux portes à ouvrir : l'unité du haut, puis celle du bas.
  - ES : Dos puertas que abrir: la unidad de arriba y luego la de abajo.
- Exemple
  - EN : A pump delivers 3 L/min. What is that in mL/s?
  - FR : Une pompe débite 3 L/min. Combien cela fait-il en mL/s ?
  - ES : Una bomba da 3 L/min. ¿Cuánto es en mL/s?
- Étape 1 : `3\,\frac{\text{L}}{\text{min}} \times \frac{1000\text{ mL}}{1\text{ L}}`
  - EN : Litres to millilitres on top: multiply by 1000 mL / 1 L.
  - FR : En haut, des litres aux millilitres : multiplie par 1000 mL / 1 L.
  - ES : Arriba, de litros a mililitros: multiplica por 1000 mL / 1 L.
- Étape 2 : `\times \frac{1\text{ min}}{60\text{ s}}`
  - EN : Minutes to seconds underneath: multiply by 1 min / 60 s.
  - FR : En bas, des minutes aux secondes : multiplie par 1 min / 60 s.
  - ES : Abajo, de minutos a segundos: multiplica por 1 min / 60 s.
- Étape 3 : `= 50\,\frac{\text{mL}}{\text{s}}`
  - EN : 3 × 1000 ÷ 60 = 50: the pump delivers 50 mL/s.
  - FR : 3 × 1000 ÷ 60 = 50 : la pompe débite 50 mL/s.
  - ES : 3 × 1000 ÷ 60 = 50: la bomba da 50 mL/s.
- Piège : ~~`3000 \times 60 = 180\,000`~~
  - EN : Multiplying by 60 instead of dividing.
  - FR : Multiplier par 60 au lieu de diviser.
  - ES : Multiplicar por 60 en lugar de dividir.
- Correction : `3000 \div 60 = 50`
  - EN : Ask yourself: in one second, is there more or less than in one minute? Less, so divide.
  - FR : Demande-toi : en une seconde, y en a-t-il plus ou moins qu'en une minute ? Moins, donc on divise.
  - ES : Pregúntate: en un segundo, ¿hay más o menos que en un minuto? Menos, así que se divide.
- [ ] Leçon approuvée

### `unit_speed_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A cyclist rides at 36 km/h. What is the speed in m/s?
- FR : Une cycliste roule à 36 km/h. Quelle est sa vitesse en m/s ?
- ES : Una ciclista va a 36 km/h. ¿Cuál es su velocidad en m/s?
- Réponse attendue : **10 m/s**
- Démarche : 36 km/h × (1000 m / 1 km) × (1 h / 60 min) × (1 min / 60 s)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_speed_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A cheetah runs at 20 m/s. What is its speed in km/h?
- FR : Un guépard court à 20 m/s. Quelle est sa vitesse en km/h ?
- ES : Un guepardo corre a 20 m/s. ¿Cuál es su velocidad en km/h?
- Réponse attendue : **72 km/h**
- Démarche : 20 m/s × (1 km / 1000 m) × (60 s / 1 min) × (60 min / 1 h)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_speed_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A tap delivers 1.5 L/min. What is its flow in mL/s?
- FR : Un robinet débite 1,5 L/min. Quel est son débit en mL/s ?
- ES : Un grifo da 1,5 L/min. ¿Cuál es su caudal en mL/s?
- Réponse attendue : **25 mL/s**
- Démarche : 1.5 L/min × (1000 mL / 1 L) × (1 min / 60 s)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_speed_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A boat sails at 54 km/h. What is its speed in m/s?
- FR : Un bateau navigue à 54 km/h. Quelle est sa vitesse en m/s ?
- ES : Un barco navega a 54 km/h. ¿Cuál es su velocidad en m/s?
- Réponse attendue : **15 m/s**
- Démarche : 54 km/h × (1000 m / 1 km) × (1 h / 60 min) × (1 min / 60 s)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `unit_speed_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A runner moves at 5 m/s. What is the speed in km/h?
- FR : Un coureur avance à 5 m/s. Quelle est sa vitesse en km/h ?
- ES : Un corredor va a 5 m/s. ¿Cuál es su velocidad en km/h?
- Réponse attendue : **18 km/h**
- Démarche : 5 m/s × (1 km / 1000 m) × (60 s / 1 min) × (60 min / 1 h)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 74 · `density` — Masse volumique

- EN : Density · ES : Densidad
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : Density ρ = m / V is the mass of one unit of volume. So m = ρ × V and V = m / ρ.
  - FR : La masse volumique ρ = m / V est la masse d'une unité de volume. Donc m = ρ × V et V = m / ρ.
  - ES : La densidad ρ = m / V es la masa de una unidad de volumen. Así, m = ρ × V y V = m / ρ.
- Analogie
  - EN : A suitcase full of books is heavier than one full of clothes: same volume, more mass.
  - FR : Une valise pleine de livres est plus lourde qu'une valise pleine de vêtements : même volume, plus de masse.
  - ES : Una maleta llena de libros pesa más que una llena de ropa: mismo volumen, más masa.
- Exemple
  - EN : Olive oil has a density of 0.92 g/mL. What is the mass of 500 mL?
  - FR : L'huile d'olive a une masse volumique de 0,92 g/mL. Quelle est la masse de 500 mL ?
  - ES : El aceite de oliva tiene una densidad de 0,92 g/mL. ¿Cuál es la masa de 500 mL?
- Étape 1 : `m = \rho \times V`
  - EN : We want a mass: m = ρ × V.
  - FR : On cherche une masse : m = ρ × V.
  - ES : Buscamos una masa: m = ρ × V.
- Étape 2 : `m = 0.92\,\frac{\text{g}}{\text{mL}} \times 500\text{ mL}`
  - EN : Replace the values: the millilitres cancel.
  - FR : Remplace par les valeurs : les millilitres se simplifient.
  - ES : Sustituye los valores: los mililitros se simplifican.
- Étape 3 : `m = 460\text{ g}`
  - EN : m = 460 g.
  - FR : m = 460 g.
  - ES : m = 460 g.
- Piège : ~~`500 \div 0.92 \approx 543\text{ g}`~~
  - EN : Dividing the volume by the density to get a mass.
  - FR : Diviser le volume par la masse volumique pour obtenir une masse.
  - ES : Dividir el volumen entre la densidad para obtener una masa.
- Correction : `0.92 \times 500 = 460\text{ g}`
  - EN : Follow the units: g/mL × mL gives g.
  - FR : Suis les unités : g/mL × mL donne des g.
  - ES : Sigue las unidades: g/mL × mL da g.
- [ ] Leçon approuvée

### `density_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A bottle holds 100 mL of oil (density 0.92 g/mL). What is the mass of the oil?
- FR : Une bouteille contient 100 mL d'huile (masse volumique 0,92 g/mL). Quelle est la masse de l'huile ?
- ES : Una botella contiene 100 mL de aceite (densidad 0,92 g/mL). ¿Cuál es la masa del aceite?
- Réponse attendue : **92 g oil**
- Démarche : 100 mL oil × (0.92 g oil / 1 mL oil)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `density_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A glass holds 250 mL of milk (density 1.03 g/mL). What is the mass of the milk, to 3 significant figures?
- FR : Un verre contient 250 mL de lait (masse volumique 1,03 g/mL). Quelle est la masse du lait, avec 3 chiffres significatifs ?
- ES : Un vaso contiene 250 mL de leche (densidad 1,03 g/mL). ¿Cuál es la masa de la leche, con 3 cifras significativas?
- Réponse attendue : **258 g milk**
- Démarche : 250 mL milk × (1.03 g milk / 1 mL milk)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `density_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : An aluminium block has a mass of 351 g (density 2.70 g/cm³). What is its volume?
- FR : Un bloc d'aluminium a une masse de 351 g (masse volumique 2,70 g/cm³). Quel est son volume ?
- ES : Un bloque de aluminio tiene una masa de 351 g (densidad 2,70 g/cm³). ¿Cuál es su volumen?
- Réponse attendue : **130 cm³ Al**
- Démarche : 351 g Al × (1 cm³ Al / 2.70 g Al)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `density_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 60.0 mL of ethanol (density 0.789 g/mL), to 3 significant figures?
- FR : Quelle est la masse de 60,0 mL d'éthanol (masse volumique 0,789 g/mL), avec 3 chiffres significatifs ?
- ES : ¿Cuál es la masa de 60,0 mL de etanol (densidad 0,789 g/mL), con 3 cifras significativas?
- Réponse attendue : **47.3 g ethanol**
- Démarche : 60.0 mL ethanol × (0.789 g ethanol / 1 mL ethanol)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `density_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A jar holds 300 g of honey (density 1.42 g/mL). What volume is that, to 3 significant figures?
- FR : Un pot contient 300 g de miel (masse volumique 1,42 g/mL). Quel volume cela représente-t-il, avec 3 chiffres significatifs ?
- ES : Un tarro contiene 300 g de miel (densidad 1,42 g/mL). ¿Qué volumen es, con 3 cifras significativas?
- Réponse attendue : **211 mL honey**
- Démarche : 300 g honey × (1 mL honey / 1.42 g honey)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 76 · `area_conversion` — Conversions d'aires

- EN : Converting areas · ES : Conversión de áreas
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : An area has squared units: 1 m = 100 cm, so 1 m² = 100 × 100 = 10 000 cm².
  - FR : Une aire a des unités au carré : 1 m = 100 cm, donc 1 m² = 100 × 100 = 10 000 cm².
  - ES : Un área tiene unidades al cuadrado: 1 m = 100 cm, así que 1 m² = 100 × 100 = 10 000 cm².
- Analogie
  - EN : A square tile of 1 m by 1 m holds 100 rows of 100 small squares of 1 cm.
  - FR : Un carreau de 1 m sur 1 m contient 100 rangées de 100 petits carrés de 1 cm.
  - ES : Una baldosa de 1 m por 1 m contiene 100 filas de 100 cuadraditos de 1 cm.
- Exemple
  - EN : A table top measures 1.5 m². What is that in cm²?
  - FR : Un plateau de table mesure 1,5 m². Combien cela fait-il en cm² ?
  - ES : Un tablero de mesa mide 1,5 m². ¿Cuánto es en cm²?
- Étape 1 : `1\text{ m}^2 = 100 \times 100 = 10\,000\text{ cm}^2`
  - EN : 1 m² = 100 × 100 = 10 000 cm².
  - FR : 1 m² = 100 × 100 = 10 000 cm².
  - ES : 1 m² = 100 × 100 = 10 000 cm².
- Étape 2 : `1.5\text{ m}^2 \times \frac{10\,000\text{ cm}^2}{1\text{ m}^2}`
  - EN : Multiply by 10 000 cm² / 1 m².
  - FR : Multiplie par 10 000 cm² / 1 m².
  - ES : Multiplica por 10 000 cm² / 1 m².
- Étape 3 : `= 15\,000\text{ cm}^2`
  - EN : The table top measures 15 000 cm².
  - FR : Le plateau mesure 15 000 cm².
  - ES : El tablero mide 15 000 cm².
- Piège : ~~`1.5\text{ m}^2 = 150\text{ cm}^2`~~
  - EN : Using the length factor 100 for an area.
  - FR : Utiliser le facteur 100 des longueurs pour une aire.
  - ES : Usar el factor 100 de las longitudes para un área.
- Correction : `1.5\text{ m}^2 = 15\,000\text{ cm}^2`
  - EN : For areas, square the factor: 100 × 100 = 10 000.
  - FR : Pour les aires, on élève le facteur au carré : 100 × 100 = 10 000.
  - ES : Para áreas, eleva el factor al cuadrado: 100 × 100 = 10 000.
- [ ] Leçon approuvée

### `area_conversion_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A rug covers 3 m². What is its area in cm²?
- FR : Un tapis couvre 3 m². Quelle est son aire en cm² ?
- ES : Una alfombra cubre 3 m². ¿Cuál es su área en cm²?
- Réponse attendue : **30000 cm²**
- Démarche : 3 m² × (10000 cm² / 1 m²)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `area_conversion_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A poster has an area of 25000 cm². What is it in m²?
- FR : Une affiche a une aire de 25000 cm². Combien cela fait-il en m² ?
- ES : Un póster tiene un área de 25000 cm². ¿Cuánto es en m²?
- Réponse attendue : **2.5 m²**
- Démarche : 25000 cm² × (1 m² / 10000 cm²)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `area_conversion_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A field covers 2.5 ha. What is its area in m²?
- FR : Un champ couvre 2,5 ha. Quelle est son aire en m² ?
- ES : Un campo cubre 2,5 ha. ¿Cuál es su área en m²?
- Réponse attendue : **25000 m²**
- Démarche : 2.5 ha × (10000 m² / 1 ha)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `area_conversion_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A table top measures 4.2 m². What is its area in cm²?
- FR : Un plateau de table mesure 4,2 m². Quelle est son aire en cm² ?
- ES : Un tablero de mesa mide 4,2 m². ¿Cuál es su área en cm²?
- Réponse attendue : **42000 cm²**
- Démarche : 4.2 m² × (10000 cm² / 1 m²)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `area_conversion_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A park covers 0.8 km². What is its area in m²?
- FR : Un parc couvre 0,8 km². Quelle est son aire en m² ?
- ES : Un parque cubre 0,8 km². ¿Cuál es su área en m²?
- Réponse attendue : **800000 m²**
- Démarche : 0.8 km² × (1000000 m² / 1 km²)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 77 · `volume_conversion` — Conversions de volumes et de contenances

- EN : Converting volumes and capacities · ES : Conversión de volúmenes y capacidades
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : Volumes have cubed units: 1 dm = 10 cm, so 1 dm³ = 1000 cm³. And 1 L = 1 dm³ = 1000 cm³, so 1 mL = 1 cm³.
  - FR : Les volumes ont des unités au cube : 1 dm = 10 cm, donc 1 dm³ = 1000 cm³. Et 1 L = 1 dm³ = 1000 cm³, donc 1 mL = 1 cm³.
  - ES : Los volúmenes tienen unidades al cubo: 1 dm = 10 cm, así que 1 dm³ = 1000 cm³. Y 1 L = 1 dm³ = 1000 cm³, así que 1 mL = 1 cm³.
- Analogie
  - EN : A one-litre carton is a cube of 10 cm by 10 cm by 10 cm.
  - FR : Une brique d'un litre, c'est un cube de 10 cm sur 10 cm sur 10 cm.
  - ES : Un envase de un litro es un cubo de 10 cm por 10 cm por 10 cm.
- Exemple
  - EN : An aquarium holds 45 000 cm³. How many litres is that?
  - FR : Un aquarium contient 45 000 cm³. Combien de litres cela fait-il ?
  - ES : Un acuario contiene 45 000 cm³. ¿Cuántos litros son?
- Étape 1 : `1\text{ L} = 1000\text{ cm}^3`
  - EN : 1 L = 1000 cm³.
  - FR : 1 L = 1000 cm³.
  - ES : 1 L = 1000 cm³.
- Étape 2 : `45\,000\text{ cm}^3 \times \frac{1\text{ L}}{1000\text{ cm}^3}`
  - EN : Multiply by 1 L / 1000 cm³.
  - FR : Multiplie par 1 L / 1000 cm³.
  - ES : Multiplica por 1 L / 1000 cm³.
- Étape 3 : `= 45\text{ L}`
  - EN : The aquarium holds 45 L.
  - FR : L'aquarium contient 45 L.
  - ES : El acuario contiene 45 L.
- Piège : ~~`45\,000\text{ cm}^3 = 450\text{ L}`~~
  - EN : Using 100 instead of 1000 for volumes.
  - FR : Utiliser 100 au lieu de 1000 pour les volumes.
  - ES : Usar 100 en lugar de 1000 para los volúmenes.
- Correction : `45\,000\text{ cm}^3 = 45\text{ L}`
  - EN : For volumes, cube the factor: 10 × 10 × 10 = 1000.
  - FR : Pour les volumes, on élève le facteur au cube : 10 × 10 × 10 = 1000.
  - ES : Para volúmenes, eleva el factor al cubo: 10 × 10 × 10 = 1000.
- [ ] Leçon approuvée

### `volume_conversion_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A water tank holds 2.5 m³. How many litres is that?
- FR : Une cuve contient 2,5 m³. Combien de litres cela fait-il ?
- ES : Un depósito contiene 2,5 m³. ¿Cuántos litros son?
- Réponse attendue : **2500 L**
- Démarche : 2.5 m³ × (1000 L / 1 m³)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `volume_conversion_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A bottle has a volume of 750 cm³. How many litres is that?
- FR : Une bouteille a un volume de 750 cm³. Combien de litres cela fait-il ?
- ES : Una botella tiene un volumen de 750 cm³. ¿Cuántos litros son?
- Réponse attendue : **0.75 L**
- Démarche : 750 cm³ × (1 mL / 1 cm³) × (1 L / 1000 mL)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `volume_conversion_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A jug holds 3 L. What is that in cm³?
- FR : Une carafe contient 3 L. Combien cela fait-il en cm³ ?
- ES : Una jarra contiene 3 L. ¿Cuánto es en cm³?
- Réponse attendue : **3000 cm³**
- Démarche : 3 L × (1000 mL / 1 L) × (1 cm³ / 1 mL)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `volume_conversion_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : An aquarium holds 0.4 m³. How many litres is that?
- FR : Un aquarium contient 0,4 m³. Combien de litres cela fait-il ?
- ES : Un acuario contiene 0,4 m³. ¿Cuántos litros son?
- Réponse attendue : **400 L**
- Démarche : 0.4 m³ × (1000 L / 1 m³)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `volume_conversion_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A box has a volume of 4 dm³. How many mL is that?
- FR : Une boîte a un volume de 4 dm³. Combien de mL cela fait-il ?
- ES : Una caja tiene un volumen de 4 dm³. ¿Cuántos mL son?
- Réponse attendue : **4000 mL**
- Démarche : 4 dm³ × (1 L / 1 dm³) × (1000 mL / 1 L)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 78 · `powers_of_ten` — Très grands et très petits nombres (puissances de 10)

- EN : Very large and very small numbers (powers of 10) · ES : Números muy grandes y muy pequeños (potencias de 10)
- Tranche : MIDDLE_11_14

### Micro-leçon · brouillon

- Idée clé
  - EN : Very big or very small numbers use powers of 10: 3 600 000 = 3.6 × 10⁶. Converting often means multiplying or dividing by a power of 10.
  - FR : Les très grands ou très petits nombres s'écrivent avec des puissances de 10 : 3 600 000 = 3,6 × 10⁶. Convertir revient souvent à multiplier ou diviser par une puissance de 10.
  - ES : Los números muy grandes o muy pequeños se escriben con potencias de 10: 3 600 000 = 3,6 × 10⁶. Convertir suele ser multiplicar o dividir por una potencia de 10.
- Analogie
  - EN : Each power of 10 moves the decimal point one place, like a lift going up or down one floor.
  - FR : Chaque puissance de 10 déplace la virgule d'un rang, comme un ascenseur qui monte ou descend d'un étage.
  - ES : Cada potencia de 10 mueve la coma un lugar, como un ascensor que sube o baja un piso.
- Exemple
  - EN : A runner trains for 7 200 000 ms in a week. How many hours is that?
  - FR : Une coureuse s'entraîne 7 200 000 ms dans la semaine. Combien d'heures cela fait-il ?
  - ES : Una corredora entrena 7 200 000 ms en una semana. ¿Cuántas horas son?
- Étape 1 : `7\,200\,000\text{ ms} \times \frac{1\text{ s}}{10^3\text{ ms}} = 7200\text{ s}`
  - EN : Milliseconds to seconds: divide by 1000, which is 10 to the power 3.
  - FR : Des millisecondes aux secondes : divise par 1000, c'est-à-dire 10 puissance 3.
  - ES : De milisegundos a segundos: divide entre 1000, es decir, 10 elevado a 3.
- Étape 2 : `7200\text{ s} \times \frac{1\text{ h}}{3600\text{ s}}`
  - EN : Seconds to hours: divide by 3600.
  - FR : Des secondes aux heures : divise par 3600.
  - ES : De segundos a horas: divide entre 3600.
- Étape 3 : `= 2\text{ h}`
  - EN : That is 2 hours.
  - FR : Cela fait 2 heures.
  - ES : Son 2 horas.
- Piège : ~~`7\,200\,000 \div 10^3 = 72\,000`~~
  - EN : Losing count of the zeros when dividing by 1000.
  - FR : Perdre le compte des zéros en divisant par 1000.
  - ES : Perder la cuenta de los ceros al dividir entre 1000.
- Correction : `7\,200\,000 \div 10^3 = 7200`
  - EN : Dividing by 10³ moves the decimal point 3 places to the left: count them.
  - FR : Diviser par 10³ déplace la virgule de 3 rangs vers la gauche : compte-les.
  - ES : Dividir entre 10³ mueve la coma 3 lugares a la izquierda: cuéntalos.
- [ ] Leçon approuvée

### `powers_of_ten_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Write 0.0045 km in millimetres (×10³, then ×10³ again).
- FR : Écris 0,0045 km en millimètres (×10³, puis encore ×10³).
- ES : Escribe 0,0045 km en milímetros (×10³ y otra vez ×10³).
- Réponse attendue : **4500 mm**
- Démarche : 0.0045 km × (1000 m / 1 km) × (1000 mm / 1 m)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `powers_of_ten_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A machine has run for 3600000 s. How many hours is that?
- FR : Une machine a fonctionné 3600000 s. Combien d'heures cela fait-il ?
- ES : Una máquina ha funcionado 3600000 s. ¿Cuántas horas son?
- Réponse attendue : **1000 h**
- Démarche : 3600000 s × (1 min / 60 s) × (1 h / 60 min)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `powers_of_ten_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A sack contains 2500000 mg of rice. How many kilograms is that?
- FR : Un sac contient 2500000 mg de riz. Combien de kilogrammes cela fait-il ?
- ES : Un saco contiene 2500000 mg de arroz. ¿Cuántos kilogramos son?
- Réponse attendue : **2.5 kg**
- Démarche : 2500000 mg × (1 g / 1000 mg) × (1 kg / 1000 g)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `powers_of_ten_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Write 0.00072 km in centimetres.
- FR : Écris 0,00072 km en centimètres.
- ES : Escribe 0,00072 km en centímetros.
- Réponse attendue : **72 cm**
- Démarche : 0.00072 km × (1000 m / 1 km) × (100 cm / 1 m)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `powers_of_ten_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Write 0.035 kg in milligrams.
- FR : Écris 0,035 kg en milligrammes.
- ES : Escribe 0,035 kg en miligramos.
- Réponse attendue : **35000 mg**
- Démarche : 0.035 kg × (1000 g / 1 kg) × (1000 mg / 1 g)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 80 · `mole_mass` — Moles et grammes (NaCl)

- EN : Moles and grams (NaCl) · ES : Moles y gramos (NaCl)
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

### Micro-leçon · brouillon

- Idée clé
  - EN : The mole counts particles in packs. The molar mass M (in g/mol) converts between moles and grams: m = n × M and n = m / M.
  - FR : La mole compte les particules par paquets. La masse molaire M (en g/mol) fait le lien entre moles et grammes : m = n × M et n = m / M.
  - ES : El mol cuenta partículas por paquetes. La masa molar M (en g/mol) relaciona moles y gramos: m = n × M y n = m / M.
- Analogie
  - EN : Like buying eggs by the dozen: count the dozens, then multiply by the mass of one dozen.
  - FR : Comme acheter des œufs à la douzaine : on compte les douzaines, puis on multiplie par la masse d'une douzaine.
  - ES : Como comprar huevos por docenas: cuentas las docenas y multiplicas por la masa de una docena.
- Exemple
  - EN : What is the mass of 0.250 mol of NaCl (M = 58.44 g/mol)?
  - FR : Quelle est la masse de 0,250 mol de NaCl (M = 58,44 g/mol) ?
  - ES : ¿Cuál es la masa de 0,250 mol de NaCl (M = 58,44 g/mol)?
- Étape 1 : `m = n \times M`
  - EN : We want a mass: m = n × M.
  - FR : On cherche une masse : m = n × M.
  - ES : Buscamos una masa: m = n × M.
- Étape 2 : `m = 0.250\text{ mol} \times 58.44\,\frac{\text{g}}{\text{mol}}`
  - EN : Replace the values: the moles cancel.
  - FR : Remplace par les valeurs : les moles se simplifient.
  - ES : Sustituye los valores: los moles se simplifican.
- Étape 3 : `m = 14.61\text{ g} \approx 14.6\text{ g}`
  - EN : m = 14.61 g, which is 14.6 g with 3 significant figures.
  - FR : m = 14,61 g, soit 14,6 g avec 3 chiffres significatifs.
  - ES : m = 14,61 g, es decir, 14,6 g con 3 cifras significativas.
- Piège : ~~`0.250 \div 58.44 \approx 0.00428`~~
  - EN : Dividing by the molar mass when looking for a mass.
  - FR : Diviser par la masse molaire quand on cherche une masse.
  - ES : Dividir entre la masa molar cuando se busca una masa.
- Correction : `0.250 \times 58.44 \approx 14.6\text{ g}`
  - EN : Check the units: mol × g/mol gives g.
  - FR : Vérifie les unités : mol × g/mol donne des g.
  - ES : Comprueba las unidades: mol × g/mol da g.
- [ ] Leçon approuvée

### `mole_mass_place` · PLACEMENT · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 3.00 mol of NaCl (M = 58.44 g/mol)?
- FR : Quelle est la masse de 3,00 mol de NaCl (M = 58,44 g/mol) ?
- ES : ¿Cuál es la masa de 3,00 mol de NaCl (M = 58,44 g/mol)?
- Réponse attendue : **175 g NaCl**
- Démarche : 3.00 mol NaCl × (58.44 g NaCl / 1 mol NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `mole_mass_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 1.00 mol of NaCl (M = 58.44 g/mol)?
- FR : Quelle est la masse de 1,00 mol de NaCl (M = 58,44 g/mol) ?
- ES : ¿Cuál es la masa de 1,00 mol de NaCl (M = 58,44 g/mol)?
- Réponse attendue : **58.4 g NaCl**
- Démarche : 1.00 mol NaCl × (58.44 g NaCl / 1 mol NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `mole_mass_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 2.50 mol of sodium chloride (NaCl, M = 58.44 g/mol)?
- FR : Quelle est la masse de 2,50 mol de chlorure de sodium (NaCl, M = 58,44 g/mol) ?
- ES : ¿Cuál es la masa de 2,50 mol de cloruro de sodio (NaCl, M = 58,44 g/mol)?
- Réponse attendue : **146 g NaCl**
- Démarche : 2.50 mol NaCl × (58.44 g NaCl / 1 mol NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `mole_mass_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles are in 29.22 g of NaCl (M = 58.44 g/mol)?
- FR : Combien de moles y a-t-il dans 29,22 g de NaCl (M = 58,44 g/mol) ?
- ES : ¿Cuántos moles hay en 29,22 g de NaCl (M = 58,44 g/mol)?
- Réponse attendue : **0.5000 mol NaCl**
- Démarche : 29.22 g NaCl × (1 mol NaCl / 58.44 g NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `mole_mass_003` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A bag holds 0.117 kg of NaCl. How many moles of NaCl is that (M = 58.44 g/mol)?
- FR : Un sachet contient 0,117 kg de NaCl. Combien de moles de NaCl cela représente-t-il (M = 58,44 g/mol) ?
- ES : Una bolsa contiene 0,117 kg de NaCl. ¿Cuántos moles de NaCl son (M = 58,44 g/mol)?
- Réponse attendue : **2.00 mol NaCl**
- Démarche : 0.117 kg NaCl × (1000 g NaCl / 1 kg NaCl) × (1 mol NaCl / 58.44 g NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `mole_mass_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles are in 87.66 g of NaCl (M = 58.44 g/mol)?
- FR : Combien de moles y a-t-il dans 87,66 g de NaCl (M = 58,44 g/mol) ?
- ES : ¿Cuántos moles hay en 87,66 g de NaCl (M = 58,44 g/mol)?
- Réponse attendue : **1.500 mol NaCl**
- Démarche : 87.66 g NaCl × (1 mol NaCl / 58.44 g NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `mole_mass_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 0.250 mol of NaCl (M = 58.44 g/mol)?
- FR : Quelle est la masse de 0,250 mol de NaCl (M = 58,44 g/mol) ?
- ES : ¿Cuál es la masa de 0,250 mol de NaCl (M = 58,44 g/mol)?
- Réponse attendue : **14.6 g NaCl**
- Démarche : 0.250 mol NaCl × (58.44 g NaCl / 1 mol NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 82 · `molar_mass_other` — Masse molaire d'autres composés (H₂O, CO₂)

- EN : Molar mass of other compounds (H₂O, CO₂) · ES : Masa molar de otros compuestos (H₂O, CO₂)
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

### Micro-leçon · brouillon

- Idée clé
  - EN : The molar mass of a compound is the sum of the molar masses of all its atoms: for H₂O, 2 × 1.008 + 16.00 = 18.02 g/mol.
  - FR : La masse molaire d'un composé est la somme des masses molaires de tous ses atomes : pour H₂O, 2 × 1,008 + 16,00 = 18,02 g/mol.
  - ES : La masa molar de un compuesto es la suma de las masas molares de todos sus átomos: para H₂O, 2 × 1,008 + 16,00 = 18,02 g/mol.
- Analogie
  - EN : The price of a basket is the sum of the prices of everything inside it.
  - FR : Le prix d'un panier, c'est la somme des prix de tout ce qu'il contient.
  - ES : El precio de una cesta es la suma de los precios de todo lo que contiene.
- Exemple
  - EN : How many moles are there in 88.02 g of CO₂? (C = 12.01 g/mol, O = 16.00 g/mol)
  - FR : Combien de moles y a-t-il dans 88,02 g de CO₂ ? (C = 12,01 g/mol, O = 16,00 g/mol)
  - ES : ¿Cuántos moles hay en 88,02 g de CO₂? (C = 12,01 g/mol, O = 16,00 g/mol)
- Étape 1 : `M = 12.01 + 2 \times 16.00 = 44.01\,\text{g/mol}`
  - EN : Molar mass of CO₂: one carbon and two oxygens, 12.01 + 2 × 16.00 = 44.01 g/mol.
  - FR : Masse molaire de CO₂ : un carbone et deux oxygènes, 12,01 + 2 × 16,00 = 44,01 g/mol.
  - ES : Masa molar del CO₂: un carbono y dos oxígenos, 12,01 + 2 × 16,00 = 44,01 g/mol.
- Étape 2 : `n = \frac{88.02\text{ g}}{44.01\text{ g/mol}}`
  - EN : n = m / M.
  - FR : n = m / M.
  - ES : n = m / M.
- Étape 3 : `n = 2.000\text{ mol}`
  - EN : n = 2.000 mol.
  - FR : n = 2,000 mol.
  - ES : n = 2,000 mol.
- Piège : ~~`M = 12.01 + 16.00 = 28.01`~~
  - EN : Forgetting the subscript and counting only one oxygen in CO₂.
  - FR : Oublier l'indice et ne compter qu'un oxygène dans CO₂.
  - ES : Olvidar el subíndice y contar solo un oxígeno en el CO₂.
- Correction : `M = 12.01 + 2 \times 16.00 = 44.01`
  - EN : Multiply each atom's molar mass by its subscript.
  - FR : Multiplie la masse molaire de chaque atome par son indice.
  - ES : Multiplica la masa molar de cada átomo por su subíndice.
- [ ] Leçon approuvée

### `molar_mass_other_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 2.00 mol of H₂O (M = 18.02 g/mol)?
- FR : Quelle est la masse de 2,00 mol de H₂O (M = 18,02 g/mol) ?
- ES : ¿Cuál es la masa de 2,00 mol de H₂O (M = 18,02 g/mol)?
- Réponse attendue : **36.0 g H₂O**
- Démarche : 2.00 mol H₂O × (18.02 g H₂O / 1 mol H₂O)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `molar_mass_other_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles of water are in 36.04 g of H₂O (M = 18.02 g/mol)?
- FR : Combien de moles d'eau y a-t-il dans 36,04 g de H₂O (M = 18,02 g/mol) ?
- ES : ¿Cuántos moles de agua hay en 36,04 g de H₂O (M = 18,02 g/mol)?
- Réponse attendue : **2.000 mol H₂O**
- Démarche : 36.04 g H₂O × (1 mol H₂O / 18.02 g H₂O)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `molar_mass_other_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 0.500 mol of CO₂ (M = 44.01 g/mol)?
- FR : Quelle est la masse de 0,500 mol de CO₂ (M = 44,01 g/mol) ?
- ES : ¿Cuál es la masa de 0,500 mol de CO₂ (M = 44,01 g/mol)?
- Réponse attendue : **22.0 g CO₂**
- Démarche : 0.500 mol CO₂ × (44.01 g CO₂ / 1 mol CO₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `molar_mass_other_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles are in 11.0 g of CO₂ (M = 44.01 g/mol)?
- FR : Combien de moles y a-t-il dans 11,0 g de CO₂ (M = 44,01 g/mol) ?
- ES : ¿Cuántos moles hay en 11,0 g de CO₂ (M = 44,01 g/mol)?
- Réponse attendue : **0.250 mol CO₂**
- Démarche : 11.0 g CO₂ × (1 mol CO₂ / 44.01 g CO₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `molar_mass_other_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles are in 9.01 g of H₂O (M = 18.02 g/mol)?
- FR : Combien de moles y a-t-il dans 9,01 g de H₂O (M = 18,02 g/mol) ?
- ES : ¿Cuántos moles hay en 9,01 g de H₂O (M = 18,02 g/mol)?
- Réponse attendue : **0.500 mol H₂O**
- Démarche : 9.01 g H₂O × (1 mol H₂O / 18.02 g H₂O)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 83 · `formula_rearrange` — Construire et transformer une formule

- EN : Building and rearranging formulas · ES : Construir y despejar fórmulas
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

### Micro-leçon · brouillon

- Idée clé
  - EN : To isolate a variable in a formula, use the same balance moves as in an equation: multiply or divide both sides by the same quantity.
  - FR : Pour isoler une grandeur dans une formule, utilise les mêmes gestes que pour une équation : multiplie ou divise les deux membres par la même grandeur.
  - ES : Para despejar una magnitud de una fórmula, usa los mismos pasos que en una ecuación: multiplica o divide los dos miembros por la misma magnitud.
- Analogie
  - EN : A formula is a recipe you can read in any direction.
  - FR : Une formule est une recette qu'on peut lire dans tous les sens.
  - ES : Una fórmula es una receta que se puede leer en cualquier sentido.
- Exemple
  - EN : Isolate the volume V in ρ = m / V.
  - FR : Isole le volume V dans ρ = m / V.
  - ES : Despeja el volumen V en ρ = m / V.
- Étape 1 : `\rho \times V = m`
  - EN : Multiply both sides by V.
  - FR : Multiplie les deux membres par V.
  - ES : Multiplica los dos miembros por V.
- Étape 2 : `V = \frac{m}{\rho}`
  - EN : Divide both sides by the density ρ.
  - FR : Divise les deux membres par la masse volumique ρ.
  - ES : Divide los dos miembros entre la densidad ρ.
- Étape 3 : `\frac{\text{g}}{\text{g/mL}} = \text{mL}`
  - EN : Check with the units: grams divided by grams per millilitre gives millilitres, a volume.
  - FR : Vérifie avec les unités : des grammes divisés par des grammes par millilitre donnent des millilitres, un volume.
  - ES : Comprueba con las unidades: gramos entre gramos por mililitro dan mililitros, un volumen.
- Piège : ~~`V = \frac{\rho}{m}`~~
  - EN : Turning the formula upside down: V = ρ / m.
  - FR : Renverser la formule : V = ρ / m.
  - ES : Dar la vuelta a la fórmula: V = ρ / m.
- Correction : `V = \frac{m}{\rho}`
  - EN : Check with simple numbers: 10 g at 2 g/mL fills 5 mL, so V = m / ρ.
  - FR : Vérifie avec des nombres simples : 10 g à 2 g/mL occupent 5 mL, donc V = m / ρ.
  - ES : Comprueba con números sencillos: 10 g a 2 g/mL ocupan 5 mL, así que V = m / ρ.
- [ ] Leçon approuvée

### `formula_pre` · PRE_TEST · FORMULA_REBUILDER · brouillon

- EN : Moles from a mass: build the formula for n.
- FR : Moles à partir d'une masse : construis la formule de n.
- ES : Moles a partir de una masa: construye la fórmula de n.
- Réponse attendue : **n = m / M**
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `formula_001` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : A solution's concentration: build the formula for C.
- FR : Concentration d'une solution : construis la formule de C.
- ES : Concentración de una disolución: construye la fórmula de C.
- Réponse attendue : **C = n / V**
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `formula_002` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : You know n and M. Isolate m in n = m / M.
- FR : Tu connais n et M. Isole m dans n = m / M.
- ES : Conoces n y M. Despeja m en n = m / M.
- Réponse attendue : **m = n × M**
- Démarche : n = m / M → m = n × M
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `formula_003` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : You know the mass and the density. Isolate V in ρ = m / V.
- FR : Tu connais la masse et la masse volumique. Isole V dans ρ = m / V.
- ES : Conoces la masa y la densidad. Despeja V en ρ = m / V.
- Réponse attendue : **V = m / ρ**
- Démarche : ρ = m / V → V = m / ρ
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `formula_post` · POST_TEST · FORMULA_REBUILDER · brouillon

- EN : Isolate n in C = n / V.
- FR : Isole n dans C = n / V.
- ES : Despeja n en C = n / V.
- Réponse attendue : **n = C × V**
- Démarche : C = n / V → n = C × V
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `formula_j7` · J_PLUS_7 · FORMULA_REBUILDER · brouillon

- EN : Isolate t in v = d / t.
- FR : Isole t dans v = d / t.
- ES : Despeja t en v = d / t.
- Réponse attendue : **t = d / v**
- Démarche : v = d / t → t = d / v
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 84 · `molarity` — Concentration molaire

- EN : Molar concentration · ES : Concentración molar
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

### Micro-leçon · brouillon

- Idée clé
  - EN : Molar concentration C = n / V, in mol/L: the moles of solute per litre of solution. So n = C × V.
  - FR : La concentration molaire C = n / V, en mol/L : les moles de soluté par litre de solution. Donc n = C × V.
  - ES : La concentración molar C = n / V, en mol/L: los moles de soluto por litro de disolución. Así, n = C × V.
- Analogie
  - EN : Sugar in lemonade: the same spoons of sugar in less water make it sweeter.
  - FR : Le sucre dans une limonade : les mêmes cuillères de sucre dans moins d'eau la rendent plus sucrée.
  - ES : El azúcar en una limonada: las mismas cucharadas de azúcar en menos agua la hacen más dulce.
- Exemple
  - EN : How many moles of sugar are in 400 mL of a 0.250 mol/L solution?
  - FR : Combien de moles de sucre y a-t-il dans 400 mL d'une solution à 0,250 mol/L ?
  - ES : ¿Cuántos moles de azúcar hay en 400 mL de una disolución de 0,250 mol/L?
- Étape 1 : `400\text{ mL} = 0.400\text{ L}`
  - EN : Convert the volume into litres: 400 mL = 0.400 L.
  - FR : Convertis le volume en litres : 400 mL = 0,400 L.
  - ES : Convierte el volumen a litros: 400 mL = 0,400 L.
- Étape 2 : `n = 0.250\,\frac{\text{mol}}{\text{L}} \times 0.400\text{ L}`
  - EN : n = C × V: the litres cancel.
  - FR : n = C × V : les litres se simplifient.
  - ES : n = C × V: los litros se simplifican.
- Étape 3 : `n = 0.100\text{ mol}`
  - EN : n = 0.100 mol.
  - FR : n = 0,100 mol.
  - ES : n = 0,100 mol.
- Piège : ~~`0.250 \times 400 = 100\text{ mol}`~~
  - EN : Using millilitres directly with a concentration in mol/L.
  - FR : Utiliser directement des millilitres avec une concentration en mol/L.
  - ES : Usar directamente mililitros con una concentración en mol/L.
- Correction : `0.250 \times 0.400 = 0.100\text{ mol}`
  - EN : Convert mL into L before multiplying.
  - FR : Convertis les mL en L avant de multiplier.
  - ES : Convierte los mL a L antes de multiplicar.
- [ ] Leçon approuvée

### `molarity_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles of NaCl are in 2.00 L of a 0.150 mol/L solution?
- FR : Combien de moles de NaCl y a-t-il dans 2,00 L d'une solution à 0,150 mol/L ?
- ES : ¿Cuántos moles de NaCl hay en 2,00 L de una disolución de 0,150 mol/L?
- Réponse attendue : **0.300 mol NaCl**
- Démarche : 2.00 L × (0.150 mol NaCl / 1 L)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `molarity_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles of NaCl are in 250 mL of a 0.100 mol/L solution? Give 3 significant figures.
- FR : Combien de moles de NaCl y a-t-il dans 250 mL d'une solution à 0,100 mol/L ? Donne 3 chiffres significatifs.
- ES : ¿Cuántos moles de NaCl hay en 250 mL de una disolución de 0,100 mol/L? Da 3 cifras significativas.
- Réponse attendue : **0.0250 mol NaCl**
- Démarche : 250 mL × (1 L / 1000 mL) × (0.100 mol NaCl / 1 L)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `molarity_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles of NaCl are in 0.500 L of a 2.00 mol/L solution?
- FR : Combien de moles de NaCl y a-t-il dans 0,500 L d'une solution à 2,00 mol/L ?
- ES : ¿Cuántos moles de NaCl hay en 0,500 L de una disolución de 2,00 mol/L?
- Réponse attendue : **1.00 mol NaCl**
- Démarche : 0.500 L × (2.00 mol NaCl / 1 L)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `molarity_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles of NaCl are in 400 mL of a 0.250 mol/L solution?
- FR : Combien de moles de NaCl y a-t-il dans 400 mL d'une solution à 0,250 mol/L ?
- ES : ¿Cuántos moles de NaCl hay en 400 mL de una disolución de 0,250 mol/L?
- Réponse attendue : **0.100 mol NaCl**
- Démarche : 400 mL × (1 L / 1000 mL) × (0.250 mol NaCl / 1 L)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `molarity_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles of NaCl are in 0.750 L of a 0.200 mol/L solution?
- FR : Combien de moles de NaCl y a-t-il dans 0,750 L d'une solution à 0,200 mol/L ?
- ES : ¿Cuántos moles de NaCl hay en 0,750 L de una disolución de 0,200 mol/L?
- Réponse attendue : **0.150 mol NaCl**
- Démarche : 0.750 L × (0.200 mol NaCl / 1 L)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 85 · `equation_balancing` — Équilibrer une équation chimique

- EN : Balancing chemical equations · ES : Ajustar ecuaciones químicas
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

### Micro-leçon · brouillon

- Idée clé
  - EN : Atoms are neither created nor destroyed: each kind of atom must appear the same number of times on both sides. Change only the coefficients, the big numbers in front.
  - FR : Les atomes ne sont ni créés ni détruits : chaque sorte d'atome doit apparaître le même nombre de fois des deux côtés. On change seulement les coefficients, les grands nombres devant.
  - ES : Los átomos no se crean ni se destruyen: cada tipo de átomo debe aparecer el mismo número de veces en los dos lados. Solo se cambian los coeficientes, los números grandes de delante.
- Analogie
  - EN : Building bricks: you can take a model apart and build another one, but you finish with the same bricks.
  - FR : Des briques de construction : on peut démonter un modèle et en construire un autre, mais on finit avec les mêmes briques.
  - ES : Piezas de construcción: puedes desmontar un modelo y construir otro, pero terminas con las mismas piezas.
- Exemple
  - EN : Balance Mg + O₂ → MgO.
  - FR : Équilibre Mg + O₂ → MgO.
  - ES : Ajusta Mg + O₂ → MgO.
- Étape 1 : `\text{Mg} + \text{O}_2 \rightarrow \text{MgO}`
  - EN : Count: on the left 1 Mg and 2 O; on the right 1 Mg and 1 O.
  - FR : Compte : à gauche 1 Mg et 2 O ; à droite 1 Mg et 1 O.
  - ES : Cuenta: a la izquierda 1 Mg y 2 O; a la derecha 1 Mg y 1 O.
- Étape 2 : `\text{Mg} + \text{O}_2 \rightarrow 2\,\text{MgO}`
  - EN : Balance oxygen: put 2 in front of MgO.
  - FR : Équilibre l'oxygène : mets 2 devant MgO.
  - ES : Ajusta el oxígeno: pon 2 delante de MgO.
- Étape 3 : `2\,\text{Mg} + \text{O}_2 \rightarrow 2\,\text{MgO}`
  - EN : Now there are 2 Mg on the right: put 2 in front of Mg.
  - FR : Il y a maintenant 2 Mg à droite : mets 2 devant Mg.
  - ES : Ahora hay 2 Mg a la derecha: pon 2 delante de Mg.
- Étape 4
  - EN : Check: 2 Mg and 2 O on each side.
  - FR : Vérifie : 2 Mg et 2 O de chaque côté.
  - ES : Comprueba: 2 Mg y 2 O en cada lado.
- Piège : ~~`\text{Mg} + \text{O}_2 \rightarrow \text{MgO}_2`~~
  - EN : Changing a subscript: writing MgO₂ changes the substance.
  - FR : Modifier un indice : écrire MgO₂ change la substance.
  - ES : Cambiar un subíndice: escribir MgO₂ cambia la sustancia.
- Correction : `2\,\text{Mg} + \text{O}_2 \rightarrow 2\,\text{MgO}`
  - EN : Never touch the small numbers; adjust only the coefficients.
  - FR : Ne touche jamais aux petits chiffres ; ajuste seulement les coefficients.
  - ES : No toques nunca los números pequeños; ajusta solo los coeficientes.
- [ ] Leçon approuvée

### `balance_pre` · PRE_TEST · DYNAMIC_BALANCER · brouillon

- EN : Balance: H2 + O2 → H2O
- FR : Équilibre : H2 + O2 → H2O
- ES : Ajusta: H2 + O2 → H2O
- Réponse attendue : **2 H2 + O2 → 2 H2O**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `balance_001` · PRACTICE · DYNAMIC_BALANCER · brouillon

- EN : Balance: N2 + H2 → NH3
- FR : Équilibre : N2 + H2 → NH3
- ES : Ajusta: N2 + H2 → NH3
- Réponse attendue : **N2 + 3 H2 → 2 NH3**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `balance_002` · PRACTICE · DYNAMIC_BALANCER · brouillon

- EN : Balance: CH4 + O2 → CO2 + H2O
- FR : Équilibre : CH4 + O2 → CO2 + H2O
- ES : Ajusta: CH4 + O2 → CO2 + H2O
- Réponse attendue : **CH4 + 2 O2 → CO2 + 2 H2O**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `balance_003` · PRACTICE · DYNAMIC_BALANCER · brouillon

- EN : Balance: Ca(OH)2 + HCl → CaCl2 + H2O
- FR : Équilibre : Ca(OH)2 + HCl → CaCl2 + H2O
- ES : Ajusta: Ca(OH)2 + HCl → CaCl2 + H2O
- Réponse attendue : **Ca(OH)2 + 2 HCl → CaCl2 + 2 H2O**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `balance_post` · POST_TEST · DYNAMIC_BALANCER · brouillon

- EN : Balance: Fe + O2 → Fe2O3
- FR : Équilibre : Fe + O2 → Fe2O3
- ES : Ajusta: Fe + O2 → Fe2O3
- Réponse attendue : **4 Fe + 3 O2 → 2 Fe2O3**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `balance_j7` · J_PLUS_7 · DYNAMIC_BALANCER · brouillon

- EN : Balance: C3H8 + O2 → CO2 + H2O
- FR : Équilibre : C3H8 + O2 → CO2 + H2O
- ES : Ajusta: C3H8 + O2 → CO2 + H2O
- Réponse attendue : **C3H8 + 5 O2 → 3 CO2 + 4 H2O**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 86 · `stoichiometry` — Stœchiométrie simple (2 H₂ + O₂ → 2 H₂O)

- EN : Simple stoichiometry (2 H₂ + O₂ → 2 H₂O) · ES : Estequiometría simple (2 H₂ + O₂ → 2 H₂O)
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

### Micro-leçon · brouillon

- Idée clé
  - EN : The coefficients of a balanced equation give the mole ratio: 2 H₂ + O₂ → 2 H₂O means 2 mol of H₂ react with 1 mol of O₂ to give 2 mol of H₂O.
  - FR : Les coefficients d'une équation équilibrée donnent le rapport des moles : 2 H₂ + O₂ → 2 H₂O signifie que 2 mol de H₂ réagissent avec 1 mol de O₂ pour donner 2 mol de H₂O.
  - ES : Los coeficientes de una ecuación ajustada dan la proporción de moles: 2 H₂ + O₂ → 2 H₂O significa que 2 mol de H₂ reaccionan con 1 mol de O₂ para dar 2 mol de H₂O.
- Analogie
  - EN : A sandwich recipe: 2 slices of bread + 1 slice of cheese give 1 sandwich.
  - FR : Une recette de sandwich : 2 tranches de pain + 1 tranche de fromage donnent 1 sandwich.
  - ES : Una receta de sándwich: 2 rebanadas de pan + 1 loncha de queso dan 1 sándwich.
- Exemple
  - EN : N₂ + 3 H₂ → 2 NH₃. How many moles of NH₃ form from 6.00 mol of H₂?
  - FR : N₂ + 3 H₂ → 2 NH₃. Combien de moles de NH₃ se forment à partir de 6,00 mol de H₂ ?
  - ES : N₂ + 3 H₂ → 2 NH₃. ¿Cuántos moles de NH₃ se forman a partir de 6,00 mol de H₂?
- Étape 1 : `\frac{2\text{ mol NH}_3}{3\text{ mol H}_2}`
  - EN : Ratio from the coefficients: 2 mol of NH₃ for 3 mol of H₂.
  - FR : Rapport donné par les coefficients : 2 mol de NH₃ pour 3 mol de H₂.
  - ES : Proporción según los coeficientes: 2 mol de NH₃ por cada 3 mol de H₂.
- Étape 2 : `6.00\text{ mol H}_2 \times \frac{2\text{ mol NH}_3}{3\text{ mol H}_2}`
  - EN : Multiply: the moles of H₂ cancel.
  - FR : Multiplie : les moles de H₂ se simplifient.
  - ES : Multiplica: los moles de H₂ se simplifican.
- Étape 3 : `= 4.00\text{ mol NH}_3`
  - EN : 4.00 mol of NH₃ form.
  - FR : Il se forme 4,00 mol de NH₃.
  - ES : Se forman 4,00 mol de NH₃.
- Piège : ~~`6.00\text{ mol H}_2 \rightarrow 6.00\text{ mol NH}_3`~~
  - EN : Using a 1 to 1 ratio and forgetting the coefficients.
  - FR : Utiliser un rapport 1 pour 1 en oubliant les coefficients.
  - ES : Usar una proporción 1 a 1 y olvidar los coeficientes.
- Correction : `6.00 \times \frac{2}{3} = 4.00\text{ mol NH}_3`
  - EN : Always read the ratio from the balanced equation.
  - FR : Lis toujours le rapport dans l'équation équilibrée.
  - ES : Lee siempre la proporción en la ecuación ajustada.
- [ ] Leçon approuvée

### `stoichiometry_place` · PLACEMENT · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. How many moles of water form from 2.00 mol of O₂?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. Combien de moles d'eau se forment à partir de 2,00 mol de O₂ ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. ¿Cuántos moles de agua se forman a partir de 2,00 mol de O₂?
- Réponse attendue : **4.00 mol H₂O**
- Démarche : 2.00 mol O₂ × (2 mol H₂O / 1 mol O₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `stoichiometry_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. How many moles of water form from 1.50 mol of O₂?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. Combien de moles d'eau se forment à partir de 1,50 mol de O₂ ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. ¿Cuántos moles de agua se forman a partir de 1,50 mol de O₂?
- Réponse attendue : **3.00 mol H₂O**
- Démarche : 1.50 mol O₂ × (2 mol H₂O / 1 mol O₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `stoichiometry_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. How many moles of water form from 3.00 mol of O₂?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. Combien de moles d'eau se forment à partir de 3,00 mol de O₂ ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. ¿Cuántos moles de agua se forman a partir de 3,00 mol de O₂?
- Réponse attendue : **6.00 mol H₂O**
- Démarche : 3.00 mol O₂ × (2 mol H₂O / 1 mol O₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `stoichiometry_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. How many moles of O₂ react with 4.00 mol of H₂?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. Combien de moles de O₂ réagissent avec 4,00 mol de H₂ ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. ¿Cuántos moles de O₂ reaccionan con 4,00 mol de H₂?
- Réponse attendue : **2.00 mol O₂**
- Démarche : 4.00 mol H₂ × (1 mol O₂ / 2 mol H₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `stoichiometry_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. What mass of water forms from 4.032 g of H₂ (H₂: 2.016 g/mol, H₂O: 18.02 g/mol)?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. Quelle masse d'eau se forme à partir de 4,032 g de H₂ (H₂ : 2,016 g/mol, H₂O : 18,02 g/mol) ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. ¿Qué masa de agua se forma a partir de 4,032 g de H₂ (H₂: 2,016 g/mol, H₂O: 18,02 g/mol)?
- Réponse attendue : **36.04 g H₂O**
- Démarche : 4.032 g H₂ × (1 mol H₂ / 2.016 g H₂) × (2 mol H₂O / 2 mol H₂) × (18.02 g H₂O / 1 mol H₂O)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `stoichiometry_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. How many moles of water form from 5.00 mol of H₂?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. Combien de moles d'eau se forment à partir de 5,00 mol de H₂ ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. ¿Cuántos moles de agua se forman a partir de 5,00 mol de H₂?
- Réponse attendue : **5.00 mol H₂O**
- Démarche : 5.00 mol H₂ × (2 mol H₂O / 2 mol H₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 87 · `limiting_reagent` — Réactif limitant

- EN : Limiting reagent · ES : Reactivo limitante
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

### Micro-leçon · brouillon

- Idée clé
  - EN : The limiting reagent runs out first and decides how much product forms. Compare what each reactant needs with what is available.
  - FR : Le réactif limitant s'épuise en premier et fixe la quantité de produit formé. Compare ce dont chaque réactif a besoin avec ce qui est disponible.
  - ES : El reactivo limitante se agota primero y fija cuánto producto se forma. Compara lo que necesita cada reactivo con lo que hay disponible.
- Analogie
  - EN : With 10 slices of bread and 3 slices of cheese, you make only 3 sandwiches: the cheese is limiting.
  - FR : Avec 10 tranches de pain et 3 tranches de fromage, on ne fait que 3 sandwichs : le fromage est limitant.
  - ES : Con 10 rebanadas de pan y 3 lonchas de queso solo haces 3 sándwiches: el queso es el limitante.
- Exemple
  - EN : 2 H₂ + O₂ → 2 H₂O with 4.00 mol of H₂ and 3.00 mol of O₂. How much water forms?
  - FR : 2 H₂ + O₂ → 2 H₂O avec 4,00 mol de H₂ et 3,00 mol de O₂. Quelle quantité d'eau se forme ?
  - ES : 2 H₂ + O₂ → 2 H₂O con 4,00 mol de H₂ y 3,00 mol de O₂. ¿Cuánta agua se forma?
- Étape 1 : `4.00\text{ mol H}_2 \times \frac{1\text{ mol O}_2}{2\text{ mol H}_2} = 2.00\text{ mol O}_2`
  - EN : 4.00 mol of H₂ need 2.00 mol of O₂ (ratio 2 to 1).
  - FR : 4,00 mol de H₂ demandent 2,00 mol de O₂ (rapport 2 pour 1).
  - ES : 4,00 mol de H₂ necesitan 2,00 mol de O₂ (proporción 2 a 1).
- Étape 2 : `2.00 < 3.00`
  - EN : There are 3.00 mol of O₂, more than needed: H₂ runs out first, it is the limiting reagent.
  - FR : On dispose de 3,00 mol de O₂, plus que nécessaire : H₂ s'épuise en premier, c'est le réactif limitant.
  - ES : Hay 3,00 mol de O₂, más de lo necesario: el H₂ se agota primero, es el reactivo limitante.
- Étape 3 : `4.00\text{ mol H}_2 \times \frac{2\text{ mol H}_2\text{O}}{2\text{ mol H}_2} = 4.00\text{ mol H}_2\text{O}`
  - EN : Calculate from H₂: 2 mol of H₂O for 2 mol of H₂, so 4.00 mol of water.
  - FR : Calcule à partir de H₂ : 2 mol de H₂O pour 2 mol de H₂, donc 4,00 mol d'eau.
  - ES : Calcula a partir del H₂: 2 mol de H₂O por cada 2 mol de H₂, así que 4,00 mol de agua.
- Piège : ~~`3.00 < 4.00 \;\Rightarrow\; \text{O}_2`~~
  - EN : Choosing the reactant with the smaller number of moles as the limiting reagent.
  - FR : Choisir comme réactif limitant celui qui a le moins de moles.
  - ES : Elegir como limitante el reactivo con menos moles.
- Correction : `2.00 < 3.00 \;\Rightarrow\; \text{H}_2`
  - EN : Compare with the needs given by the coefficients, not the raw numbers.
  - FR : Compare avec les besoins donnés par les coefficients, pas avec les nombres bruts.
  - ES : Compara con lo que piden los coeficientes, no con los números sin más.
- [ ] Leçon approuvée

### `limiting_reagent_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. 4.00 mol H₂ and 3.00 mol O₂ react. 4.00 mol H₂ only needs 2.00 mol O₂, so H₂ is limiting. Starting from H₂, how many mol of H₂O form?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. 4,00 mol de H₂ et 3,00 mol de O₂ réagissent. 4,00 mol de H₂ n'ont besoin que de 2,00 mol de O₂ : H₂ est limitant. En partant de H₂, combien de mol de H₂O se forment ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. Reaccionan 4,00 mol de H₂ y 3,00 mol de O₂. 4,00 mol de H₂ solo necesitan 2,00 mol de O₂: H₂ es limitante. Partiendo de H₂, ¿cuántos mol de H₂O se forman?
- Réponse attendue : **4.00 mol H₂O**
- Démarche : 4.00 mol H₂ × (2 mol H₂O / 2 mol H₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `limiting_reagent_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. 5.00 mol H₂ and 1.50 mol O₂ react. 1.50 mol O₂ needs 3.00 mol H₂: O₂ runs out first. Starting from O₂, how many mol of H₂O form?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. 5,00 mol de H₂ et 1,50 mol de O₂ réagissent. 1,50 mol de O₂ demande 3,00 mol de H₂ : O₂ s'épuise d'abord. En partant de O₂, combien de mol de H₂O se forment ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. Reaccionan 5,00 mol de H₂ y 1,50 mol de O₂. 1,50 mol de O₂ necesita 3,00 mol de H₂: el O₂ se agota primero. Partiendo de O₂, ¿cuántos mol de H₂O se forman?
- Réponse attendue : **3.00 mol H₂O**
- Démarche : 1.50 mol O₂ × (2 mol H₂O / 1 mol O₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `limiting_reagent_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. 1.00 mol H₂ reacts with 1.00 mol O₂; H₂ is limiting. What mass of water forms (3 significant figures)?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. 1,00 mol de H₂ réagit avec 1,00 mol de O₂ ; H₂ est limitant. Quelle masse d'eau se forme (3 chiffres significatifs) ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. 1,00 mol de H₂ reacciona con 1,00 mol de O₂; el H₂ es limitante. ¿Qué masa de agua se forma (3 cifras significativas)?
- Réponse attendue : **18.0 g H₂O**
- Démarche : 1.00 mol H₂ × (2 mol H₂O / 2 mol H₂) × (18.02 g H₂O / 1 mol H₂O)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `limiting_reagent_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. 6.00 mol H₂ and 2.50 mol O₂ react; O₂ is limiting. Starting from O₂, how many mol of H₂O form?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. 6,00 mol de H₂ et 2,50 mol de O₂ réagissent ; O₂ est limitant. En partant de O₂, combien de mol de H₂O se forment ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. Reaccionan 6,00 mol de H₂ y 2,50 mol de O₂; el O₂ es limitante. Partiendo de O₂, ¿cuántos mol de H₂O se forman?
- Réponse attendue : **5.00 mol H₂O**
- Démarche : 2.50 mol O₂ × (2 mol H₂O / 1 mol O₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `limiting_reagent_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. 3.00 mol H₂ and 2.00 mol O₂ react; H₂ is limiting. Starting from H₂, how many mol of H₂O form?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. 3,00 mol de H₂ et 2,00 mol de O₂ réagissent ; H₂ est limitant. En partant de H₂, combien de mol de H₂O se forment ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. Reaccionan 3,00 mol de H₂ y 2,00 mol de O₂; el H₂ es limitante. Partiendo de H₂, ¿cuántos mol de H₂O se forman?
- Réponse attendue : **3.00 mol H₂O**
- Démarche : 3.00 mol H₂ × (2 mol H₂O / 2 mol H₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 88 · `percent_yield` — Rendement d'une réaction

- EN : Percent yield · ES : Rendimiento de una reacción
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

### Micro-leçon · brouillon

- Idée clé
  - EN : Percent yield = actual mass ÷ theoretical mass × 100 %. The actual mass is never larger than the theoretical mass.
  - FR : Rendement = masse obtenue ÷ masse théorique × 100 %. La masse obtenue n'est jamais plus grande que la masse théorique.
  - ES : Rendimiento = masa obtenida ÷ masa teórica × 100 %. La masa obtenida nunca es mayor que la teórica.
- Analogie
  - EN : Baking 20 cookies from a recipe meant for 25: the yield is 80 %.
  - FR : Cuire 20 biscuits avec une recette prévue pour 25 : le rendement est de 80 %.
  - ES : Hornear 20 galletas con una receta para 25: el rendimiento es del 80 %.
- Exemple
  - EN : A reaction gives 42 g of product with an 84 % yield. Find the theoretical mass m. Solve 0.84m = 42.
  - FR : Une réaction donne 42 g de produit avec un rendement de 84 %. Trouve la masse théorique m. Résous 0,84m = 42.
  - ES : Una reacción da 42 g de producto con un rendimiento del 84 %. Halla la masa teórica m. Resuelve 0,84m = 42.
- Étape 1 : `0.84m = 42`
  - EN : 84 % of the theoretical mass gives 42 g.
  - FR : 84 % de la masse théorique donnent 42 g.
  - ES : El 84 % de la masa teórica da 42 g.
- Étape 2 : `m = \frac{42}{0.84}`
  - EN : Divide both sides by 0.84.
  - FR : Divise les deux membres par 0,84.
  - ES : Divide los dos miembros entre 0,84.
- Étape 3 : `m = 50\text{ g}`
  - EN : m = 50 g. Check: 84 % of 50 g is 42 g.
  - FR : m = 50 g. Vérifie : 84 % de 50 g font 42 g.
  - ES : m = 50 g. Comprueba: el 84 % de 50 g es 42 g.
- Piège : ~~`m = 42 \times 0.84 \approx 35.3\text{ g}`~~
  - EN : Multiplying by the yield instead of dividing: the theoretical mass would be smaller than the mass obtained.
  - FR : Multiplier par le rendement au lieu de diviser : la masse théorique serait plus petite que la masse obtenue.
  - ES : Multiplicar por el rendimiento en lugar de dividir: la masa teórica sería menor que la obtenida.
- Correction : `m = 42 \div 0.84 = 50\text{ g}`
  - EN : The theoretical mass is always the larger one: divide by 0.84.
  - FR : La masse théorique est toujours la plus grande : divise par 0,84.
  - ES : La masa teórica es siempre la mayor: divide entre 0,84.
- [ ] Leçon approuvée

### `percent_yield_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : A reaction gives 36 g of product with a 80 % yield. With m the theoretical mass in grams: Solve 0.8m = 36.
- FR : Une réaction donne 36 g de produit avec un rendement de 80 %. Avec m la masse théorique en grammes : Résous 0,8m = 36.
- ES : Una reacción da 36 g de producto con un rendimiento del 80 %. Con m la masa teórica en gramos: Resuelve 0,8m = 36.
- Réponse attendue : **m = 45**
  - Étape s1 : ÷ 0.8 → 45
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `percent_yield_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : A reaction gives 30 g of product with a 75 % yield. With m the theoretical mass in grams: Solve 0.75m = 30.
- FR : Une réaction donne 30 g de produit avec un rendement de 75 %. Avec m la masse théorique en grammes : Résous 0,75m = 30.
- ES : Una reacción da 30 g de producto con un rendimiento del 75 %. Con m la masa teórica en gramos: Resuelve 0,75m = 30.
- Réponse attendue : **m = 40**
  - Étape s1 : ÷ 0.75 → 40
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `percent_yield_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : A reaction gives 27 g of product with a 90 % yield. With m the theoretical mass in grams: Solve 0.9m = 27.
- FR : Une réaction donne 27 g de produit avec un rendement de 90 %. Avec m la masse théorique en grammes : Résous 0,9m = 27.
- ES : Una reacción da 27 g de producto con un rendimiento del 90 %. Con m la masa teórica en gramos: Resuelve 0,9m = 27.
- Réponse attendue : **m = 30**
  - Étape s1 : ÷ 0.9 → 30
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `percent_yield_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A reaction gives 24 g of product with a 60 % yield. With m the theoretical mass in grams: Solve 0.6m = 24.
- FR : Une réaction donne 24 g de produit avec un rendement de 60 %. Avec m la masse théorique en grammes : Résous 0,6m = 24.
- ES : Una reacción da 24 g de producto con un rendimiento del 60 %. Con m la masa teórica en gramos: Resuelve 0,6m = 24.
- Réponse attendue : **m = 40**
  - Étape s1 : ÷ 0.6 → 40
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `percent_yield_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : A reaction gives 17 g of product with a 85 % yield. With m the theoretical mass in grams: Solve 0.85m = 17.
- FR : Une réaction donne 17 g de produit avec un rendement de 85 %. Avec m la masse théorique en grammes : Résous 0,85m = 17.
- ES : Una reacción da 17 g de producto con un rendimiento del 85 %. Con m la masa teórica en gramos: Resuelve 0,85m = 17.
- Réponse attendue : **m = 20**
  - Étape s1 : ÷ 0.85 → 20
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 89 · `dilution` — Dilution (C₁V₁ = C₂V₂)

- EN : Dilution (C₁V₁ = C₂V₂) · ES : Dilución (C₁V₁ = C₂V₂)
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

### Micro-leçon · brouillon

- Idée clé
  - EN : When you dilute, the amount of solute does not change: C₁V₁ = C₂V₂. Isolate the unknown.
  - FR : Quand on dilue, la quantité de soluté ne change pas : C₁V₁ = C₂V₂. On isole l'inconnue.
  - ES : Al diluir, la cantidad de soluto no cambia: C₁V₁ = C₂V₂. Se despeja la incógnita.
- Analogie
  - EN : Adding water to fruit syrup: the same syrup, more water, a paler drink.
  - FR : Ajouter de l'eau au sirop : le même sirop, plus d'eau, une boisson plus pâle.
  - ES : Añadir agua al jarabe: el mismo jarabe, más agua, una bebida más clara.
- Exemple
  - EN : 50 mL of a 2.0 mol/L solution is diluted to 250 mL. What is the new concentration C₂?
  - FR : On dilue 50 mL d'une solution à 2,0 mol/L jusqu'à 250 mL. Quelle est la nouvelle concentration C₂ ?
  - ES : Se diluyen 50 mL de una disolución de 2,0 mol/L hasta 250 mL. ¿Cuál es la nueva concentración C₂?
- Étape 1 : `C_2 = \frac{C_1 V_1}{V_2}`
  - EN : Isolate C₂: divide both sides by V₂.
  - FR : Isole C₂ : divise les deux membres par V₂.
  - ES : Despeja C₂: divide los dos miembros entre V₂.
- Étape 2 : `C_2 = \frac{2.0 \times 50}{250}`
  - EN : Replace the values: the millilitres cancel.
  - FR : Remplace par les valeurs : les millilitres se simplifient.
  - ES : Sustituye los valores: los mililitros se simplifican.
- Étape 3 : `C_2 = 0.40\,\text{mol/L}`
  - EN : C₂ = 0.40 mol/L: five times the volume, five times less concentrated.
  - FR : C₂ = 0,40 mol/L : cinq fois plus de volume, cinq fois moins concentrée.
  - ES : C₂ = 0,40 mol/L: cinco veces más volumen, cinco veces menos concentrada.
- Piège : ~~`C_2 = \frac{2.0 \times 250}{50} = 10`~~
  - EN : Thinking that the concentration increases when you add water.
  - FR : Croire que la concentration augmente quand on ajoute de l'eau.
  - ES : Creer que la concentración aumenta al añadir agua.
- Correction : `C_2 = \frac{2.0 \times 50}{250} = 0.40`
  - EN : A diluted solution is always less concentrated: check that C₂ is smaller than C₁.
  - FR : Une solution diluée est toujours moins concentrée : vérifie que C₂ est plus petite que C₁.
  - ES : Una disolución diluida siempre está menos concentrada: comprueba que C₂ es menor que C₁.
- [ ] Leçon approuvée

### `dilution_pre` · PRE_TEST · FORMULA_REBUILDER · brouillon

- EN : Isolate V₁ in C₁ = (C₂ × V₂) / V₁.
- FR : Isole V₁ dans C₁ = (C₂ × V₂) / V₁.
- ES : Despeja V₁ en C₁ = (C₂ × V₂) / V₁.
- Réponse attendue : **V₁ = C₂ × V₂ / C₁**
- Démarche : C₁ = C₂ × V₂ / V₁ → V₁ = C₂ × V₂ / C₁
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `dilution_001` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : Isolate C₂ in C₁ = (C₂ × V₂) / V₁.
- FR : Isole C₂ dans C₁ = (C₂ × V₂) / V₁.
- ES : Despeja C₂ en C₁ = (C₂ × V₂) / V₁.
- Réponse attendue : **C₂ = C₁ × V₁ / V₂**
- Démarche : C₁ = C₂ × V₂ / V₁ → C₂ = C₁ × V₁ / V₂
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `dilution_002` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : Isolate V₂ in C₁ = (C₂ × V₂) / V₁.
- FR : Isole V₂ dans C₁ = (C₂ × V₂) / V₁.
- ES : Despeja V₂ en C₁ = (C₂ × V₂) / V₁.
- Réponse attendue : **V₂ = C₁ × V₁ / C₂**
- Démarche : C₁ = C₂ × V₂ / V₁ → V₂ = C₁ × V₁ / C₂
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `dilution_post` · POST_TEST · FORMULA_REBUILDER · brouillon

- EN : Isolate C₂ in V₁ = (C₂ × V₂) / C₁.
- FR : Isole C₂ dans V₁ = (C₂ × V₂) / C₁.
- ES : Despeja C₂ en V₁ = (C₂ × V₂) / C₁.
- Réponse attendue : **C₂ = C₁ × V₁ / V₂**
- Démarche : V₁ = C₂ × V₂ / C₁ → C₂ = C₁ × V₁ / V₂
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `dilution_j7` · J_PLUS_7 · FORMULA_REBUILDER · brouillon

- EN : Isolate V₂ in C₂ = (C₁ × V₁) / V₂.
- FR : Isole V₂ dans C₂ = (C₁ × V₁) / V₂.
- ES : Despeja V₂ en C₂ = (C₁ × V₁) / V₂.
- Réponse attendue : **V₂ = C₁ × V₁ / C₂**
- Démarche : C₂ = C₁ × V₁ / V₂ → V₂ = C₁ × V₁ / C₂
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 90 · `sat_rates` — SAT : taux et proportions

- EN : SAT: rates and proportions · ES : SAT: tasas y proporciones
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Rate problems are proportions: write two equal ratios, with the same units in the same positions.
  - FR : Les problèmes de taux sont des proportions : écris deux rapports égaux, avec les mêmes unités aux mêmes places.
  - ES : Los problemas de tasas son proporciones: escribe dos razones iguales, con las mismas unidades en los mismos lugares.
- Analogie
  - EN : Walking at a steady pace: double the time, double the distance.
  - FR : Marcher à allure régulière : deux fois plus de temps, deux fois plus de distance.
  - ES : Caminar a ritmo constante: el doble de tiempo, el doble de distancia.
- Exemple
  - EN : A printer prints 45 pages in 3 minutes. How many pages p in 8 minutes? Solve p/8 = 45/3.
  - FR : Une imprimante imprime 45 pages en 3 minutes. Combien de pages p en 8 minutes ? Résous p/8 = 45/3.
  - ES : Una impresora imprime 45 páginas en 3 minutos. ¿Cuántas páginas p en 8 minutos? Resuelve p/8 = 45/3.
- Étape 1 : `\frac{p}{8} = \frac{45}{3}`
  - EN : Pages over minutes on both sides.
  - FR : Des pages sur des minutes des deux côtés.
  - ES : Páginas entre minutos en los dos lados.
- Étape 2 : `\frac{p}{8} = 15`
  - EN : 45 ÷ 3 = 15 pages per minute.
  - FR : 45 ÷ 3 = 15 pages par minute.
  - ES : 45 ÷ 3 = 15 páginas por minuto.
- Étape 3 : `p = 15 \times 8 = 120`
  - EN : Multiply by 8: p = 120 pages.
  - FR : Multiplie par 8 : p = 120 pages.
  - ES : Multiplica por 8: p = 120 páginas.
- Piège : ~~`\frac{p}{8} = \frac{3}{45}`~~
  - EN : Mixing up the positions: pages over minutes on one side, minutes over pages on the other.
  - FR : Mélanger les places : pages sur minutes d'un côté, minutes sur pages de l'autre.
  - ES : Mezclar los lugares: páginas entre minutos en un lado y minutos entre páginas en el otro.
- Correction : `\frac{p}{8} = \frac{45}{3}`
  - EN : Keep the same unit on top on both sides.
  - FR : Garde la même unité en haut des deux côtés.
  - ES : Mantén la misma unidad arriba en los dos lados.
- [ ] Leçon approuvée

### `sat_rates_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve w/12 = 5/4.
- FR : Résous w/12 = 5/4.
- ES : Resuelve w/12 = 5/4.
- Réponse attendue : **w = 15**
  - Étape s1 : × 12 → 15
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_rates_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : A car uses 3 gallons of fuel for 84 miles. How many gallons g for 140 miles? Solve g/140 = 1/28.
- FR : Une voiture consomme 3 gallons pour 84 miles. Combien de gallons g pour 140 miles ? Résous g/140 = 1/28.
- ES : Un coche gasta 3 galones en 84 millas. ¿Cuántos galones g para 140 millas? Resuelve g/140 = 1/28.
- Réponse attendue : **g = 5**
  - Étape s1 : × 140 → 5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_rates_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : A recipe needs 2.5 cups of flour for 10 cookies (2.5/10 = 1/4). How many cups f for 24 cookies? Solve f/24 = 1/4.
- FR : Une recette demande 2,5 tasses de farine pour 10 biscuits (2,5/10 = 1/4). Combien de tasses f pour 24 biscuits ? Résous f/24 = 1/4.
- ES : Una receta pide 2,5 tazas de harina para 10 galletas (2,5/10 = 1/4). ¿Cuántas tazas f para 24 galletas? Resuelve f/24 = 1/4.
- Réponse attendue : **f = 6**
  - Étape s1 : × 24 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_rates_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : Maya types 45 words per minute. How many minutes t to type 360 words? Solve 45t = 360.
- FR : Maya tape 45 mots par minute. Combien de minutes t pour taper 360 mots ? Résous 45t = 360.
- ES : Maya escribe 45 palabras por minuto. ¿Cuántos minutos t para escribir 360 palabras? Resuelve 45t = 360.
- Réponse attendue : **t = 8**
  - Étape s1 : ÷ 45 → 8
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_rates_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve x/7 = 6/7.
- FR : Résous x/7 = 6/7.
- ES : Resuelve x/7 = 6/7.
- Réponse attendue : **x = 6**
  - Étape s1 : × 7 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_b_ar_14` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Two trucks leave the same depot in opposite directions at 55 mph and 65 mph. How far apart are they after 3 hours?
- FR : Deux camions quittent le même dépôt en sens opposés, à 55 mph et 65 mph. À quelle distance l’un de l’autre sont-ils après 3 heures ?
- ES : — (repli anglais)
- Réponse attendue : **360**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-07 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 91 · `ideal_gas` — Loi des gaz parfaits (PV = nRT)

- EN : Ideal gas law (PV = nRT) · ES : Ley de los gases ideales (PV = nRT)
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

### Micro-leçon · brouillon

- Idée clé
  - EN : PV = nRT links pressure, volume, amount of gas and temperature in kelvin. Isolate the unknown as in any equation.
  - FR : PV = nRT relie la pression, le volume, la quantité de gaz et la température en kelvins. On isole l'inconnue comme dans toute équation.
  - ES : PV = nRT relaciona presión, volumen, cantidad de gas y temperatura en kelvin. Se despeja la incógnita como en cualquier ecuación.
- Analogie
  - EN : A bicycle pump: squeeze the volume and the pressure goes up.
  - FR : Une pompe à vélo : on réduit le volume et la pression monte.
  - ES : Una bomba de bicicleta: reduces el volumen y la presión sube.
- Exemple
  - EN : Find T when P = 100 kPa, V = 24.9 L and n = 1.00 mol (R = 8.31 L·kPa/(mol·K)).
  - FR : Trouve T quand P = 100 kPa, V = 24,9 L et n = 1,00 mol (R = 8,31 L·kPa/(mol·K)).
  - ES : Halla T cuando P = 100 kPa, V = 24,9 L y n = 1,00 mol (R = 8,31 L·kPa/(mol·K)).
- Étape 1 : `T = \frac{PV}{nR}`
  - EN : Isolate T: divide both sides by n times R.
  - FR : Isole T : divise les deux membres par n fois R.
  - ES : Despeja T: divide los dos miembros entre n por R.
- Étape 2 : `T = \frac{100 \times 24.9}{1.00 \times 8.31}`
  - EN : Replace the values.
  - FR : Remplace par les valeurs.
  - ES : Sustituye los valores.
- Étape 3 : `T \approx 300\text{ K}`
  - EN : T is about 300 K, which is about 27 °C.
  - FR : T vaut environ 300 K, soit environ 27 °C.
  - ES : T vale unos 300 K, es decir, unos 27 °C.
- Piège : ~~`T = 27`~~
  - EN : Using degrees Celsius for the temperature.
  - FR : Utiliser des degrés Celsius pour la température.
  - ES : Usar grados Celsius para la temperatura.
- Correction : `T = 27 + 273 = 300\text{ K}`
  - EN : In PV = nRT the temperature is always in kelvin: add 273 to the Celsius value.
  - FR : Dans PV = nRT, la température est toujours en kelvins : ajoute 273 à la valeur en Celsius.
  - ES : En PV = nRT la temperatura siempre va en kelvin: suma 273 al valor en Celsius.
- [ ] Leçon approuvée

### `ideal_gas_pre` · PRE_TEST · FORMULA_REBUILDER · brouillon

- EN : Isolate n in P = (n × R × T) / V.
- FR : Isole n dans P = (n × R × T) / V.
- ES : Despeja n en P = (n × R × T) / V.
- Réponse attendue : **n = P × V / (R × T)**
- Démarche : P = n × R × T / V → n = P × V / (R × T)
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ideal_gas_001` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : Isolate T in P = (n × R × T) / V.
- FR : Isole T dans P = (n × R × T) / V.
- ES : Despeja T en P = (n × R × T) / V.
- Réponse attendue : **T = P × V / (n × R)**
- Démarche : P = n × R × T / V → T = P × V / (n × R)
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ideal_gas_002` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : Isolate V in P = (n × R × T) / V.
- FR : Isole V dans P = (n × R × T) / V.
- ES : Despeja V en P = (n × R × T) / V.
- Réponse attendue : **V = n × R × T / P**
- Démarche : P = n × R × T / V → V = n × R × T / P
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ideal_gas_post` · POST_TEST · FORMULA_REBUILDER · brouillon

- EN : Isolate n in V = (n × R × T) / P.
- FR : Isole n dans V = (n × R × T) / P.
- ES : Despeja n en V = (n × R × T) / P.
- Réponse attendue : **n = P × V / (R × T)**
- Démarche : V = n × R × T / P → n = P × V / (R × T)
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `ideal_gas_j7` · J_PLUS_7 · FORMULA_REBUILDER · brouillon

- EN : Build the ideal gas law for the pressure P.
- FR : Construis la loi des gaz parfaits pour la pression P.
- ES : Construye la ley de los gases ideales para la presión P.
- Réponse attendue : **P = n × R × T / V**
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 92 · `sat_linear` — SAT : équations linéaires en contexte

- EN : SAT: linear equations in context · ES : SAT: ecuaciones lineales en contexto
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : In context, a linear equation often reads 'starting amount + rate × quantity = total'. Find each part in the text.
  - FR : En contexte, une équation linéaire se lit souvent « montant de départ + taux × quantité = total ». Repère chaque partie dans le texte.
  - ES : En contexto, una ecuación lineal suele leerse «cantidad inicial + tasa × cantidad = total». Busca cada parte en el texto.
- Analogie
  - EN : A phone plan: a fixed monthly fee plus a price for each gigabyte.
  - FR : Un forfait téléphonique : un prix fixe par mois plus un prix pour chaque gigaoctet.
  - ES : Una tarifa de móvil: una cuota fija al mes más un precio por cada gigabyte.
- Exemple
  - EN : A plumber charges 40 $ for the visit plus 35 $ per hour. The bill is 180 $. How many hours h did the plumber work?
  - FR : Un plombier facture 40 $ le déplacement plus 35 $ de l'heure. La facture est de 180 $. Combien d'heures h a-t-il travaillé ?
  - ES : Un fontanero cobra 40 $ por la visita más 35 $ por hora. La factura es de 180 $. ¿Cuántas horas h trabajó?
- Étape 1 : `35h + 40 = 180`
  - EN : Fixed part 40, rate 35 per hour, total 180.
  - FR : Partie fixe 40, taux 35 par heure, total 180.
  - ES : Parte fija 40, tasa 35 por hora, total 180.
- Étape 2 : `35h = 140`
  - EN : Subtract 40 from both sides.
  - FR : Soustrais 40 des deux côtés.
  - ES : Resta 40 en los dos lados.
- Étape 3 : `h = 4`
  - EN : Divide by 35: h = 4 hours.
  - FR : Divise par 35 : h = 4 heures.
  - ES : Divide entre 35: h = 4 horas.
- Piège : ~~`h = 180 \div 35 \approx 5.1`~~
  - EN : Dividing the total by the rate without removing the fixed fee.
  - FR : Diviser le total par le taux sans retirer la partie fixe.
  - ES : Dividir el total entre la tasa sin quitar la parte fija.
- Correction : `h = (180 - 40) \div 35 = 4`
  - EN : Remove the one-off amount first, then divide by the rate.
  - FR : Retire d'abord le montant fixe, puis divise par le taux.
  - ES : Quita primero la cantidad fija y luego divide entre la tasa.
- [ ] Leçon approuvée

### `sat_linear_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve 7x + 4 = 46.
- FR : Résous 7x + 4 = 46.
- ES : Resuelve 7x + 4 = 46.
- Réponse attendue : **x = 6**
  - Étape s1 : − 4 → 42
  - Étape s2 : ÷ 7 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_linear_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : A gym charges a 25 $ fee plus 15 $ per month. Sam paid 160 $ in total. Find the number of months m. Solve 15m + 25 = 160.
- FR : Une salle de sport facture 25 $ d'inscription plus 15 $ par mois. Sam a payé 160 $ au total. Trouve le nombre de mois m. Résous 15m + 25 = 160.
- ES : Un gimnasio cobra 25 $ de inscripción más 15 $ al mes. Sam pagó 160 $ en total. Halla el número de meses m. Resuelve 15m + 25 = 160.
- Réponse attendue : **m = 9**
  - Étape s1 : − 25 → 135
  - Étape s2 : ÷ 15 → 9
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_linear_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve 0.5x − 3 = 4.
- FR : Résous 0,5x − 3 = 4.
- ES : Resuelve 0,5x − 3 = 4.
- Réponse attendue : **x = 14**
  - Étape s1 : + 3 → 7
  - Étape s2 : ÷ 0.5 → 14
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_linear_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A plumber charges 12 $ plus 3.50 $ per hour of travel; the bill is 47 $. Find h. Solve 3.5h + 12 = 47.
- FR : Un plombier facture 12 $ plus 3,50 $ par heure de trajet ; la facture est de 47 $. Trouve h. Résous 3,5h + 12 = 47.
- ES : Un fontanero cobra 12 $ más 3,50 $ por hora de viaje; la factura es de 47 $. Halla h. Resuelve 3,5h + 12 = 47.
- Réponse attendue : **h = 10**
  - Étape s1 : − 12 → 35
  - Étape s2 : ÷ 3.5 → 10
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_linear_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve 9x − 15 = 30.
- FR : Résous 9x − 15 = 30.
- ES : Resuelve 9x − 15 = 30.
- Réponse attendue : **x = 5**
  - Étape s1 : + 15 → 45
  - Étape s2 : ÷ 9 → 5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 93 · `balancing_more` — Équilibrer combustions et décompositions

- EN : Balancing combustions and decompositions · ES : Ajustar combustiones y descomposiciones
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

### Micro-leçon · brouillon

- Idée clé
  - EN : For a combustion, balance carbon first, then hydrogen, and oxygen last because O₂ stands alone. If you get a half, multiply everything by 2.
  - FR : Pour une combustion, équilibre d'abord le carbone, puis l'hydrogène, et l'oxygène en dernier car O₂ est seul. Si tu obtiens une moitié, multiplie tout par 2.
  - ES : En una combustión, ajusta primero el carbono, luego el hidrógeno y el oxígeno al final, porque el O₂ va solo. Si sale una mitad, multiplica todo por 2.
- Analogie
  - EN : Like a puzzle: start with the pieces that fit in only one place.
  - FR : Comme un puzzle : commence par les pièces qui ne vont qu'à un seul endroit.
  - ES : Como un rompecabezas: empieza por las piezas que solo encajan en un sitio.
- Exemple
  - EN : Balance C₂H₆ + O₂ → CO₂ + H₂O.
  - FR : Équilibre C₂H₆ + O₂ → CO₂ + H₂O.
  - ES : Ajusta C₂H₆ + O₂ → CO₂ + H₂O.
- Étape 1 : `\text{C}_2\text{H}_6 + \text{O}_2 \rightarrow 2\,\text{CO}_2 + \text{H}_2\text{O}`
  - EN : Carbon: 2 on the left, so 2 CO₂.
  - FR : Carbone : 2 à gauche, donc 2 CO₂.
  - ES : Carbono: 2 a la izquierda, así que 2 CO₂.
- Étape 2 : `\text{C}_2\text{H}_6 + \text{O}_2 \rightarrow 2\,\text{CO}_2 + 3\,\text{H}_2\text{O}`
  - EN : Hydrogen: 6 on the left, so 3 H₂O.
  - FR : Hydrogène : 6 à gauche, donc 3 H₂O.
  - ES : Hidrógeno: 6 a la izquierda, así que 3 H₂O.
- Étape 3 : `\text{C}_2\text{H}_6 + \frac{7}{2}\,\text{O}_2 \rightarrow 2\,\text{CO}_2 + 3\,\text{H}_2\text{O}`
  - EN : Oxygen on the right: 4 + 3 = 7 atoms, so 7/2 O₂. A half!
  - FR : Oxygène à droite : 4 + 3 = 7 atomes, donc 7/2 O₂. Une moitié !
  - ES : Oxígeno a la derecha: 4 + 3 = 7 átomos, así que 7/2 O₂. ¡Una mitad!
- Étape 4 : `2\,\text{C}_2\text{H}_6 + 7\,\text{O}_2 \rightarrow 4\,\text{CO}_2 + 6\,\text{H}_2\text{O}`
  - EN : Multiply everything by 2 to get whole numbers.
  - FR : Multiplie tout par 2 pour obtenir des nombres entiers.
  - ES : Multiplica todo por 2 para obtener números enteros.
- Piège : ~~`\text{C}_2\text{H}_6 + \frac{7}{2}\,\text{O}_2 \rightarrow 2\,\text{CO}_2 + 3\,\text{H}_2\text{O}`~~
  - EN : Leaving a fraction as a coefficient.
  - FR : Laisser une fraction comme coefficient.
  - ES : Dejar una fracción como coeficiente.
- Correction : `2\,\text{C}_2\text{H}_6 + 7\,\text{O}_2 \rightarrow 4\,\text{CO}_2 + 6\,\text{H}_2\text{O}`
  - EN : Coefficients must be the smallest whole numbers: multiply everything to remove the half.
  - FR : Les coefficients doivent être les plus petits nombres entiers : multiplie tout pour faire disparaître la moitié.
  - ES : Los coeficientes deben ser los enteros más pequeños: multiplica todo para quitar la mitad.
- [ ] Leçon approuvée

### `balancing_more_pre` · PRE_TEST · DYNAMIC_BALANCER · brouillon

- EN : Balance: C2H6 + O2 → CO2 + H2O
- FR : Équilibre : C2H6 + O2 → CO2 + H2O
- ES : Ajusta: C2H6 + O2 → CO2 + H2O
- Réponse attendue : **2 C2H6 + 7 O2 → 4 CO2 + 6 H2O**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `balancing_more_001` · PRACTICE · DYNAMIC_BALANCER · brouillon

- EN : Balance: Al + O2 → Al2O3
- FR : Équilibre : Al + O2 → Al2O3
- ES : Ajusta: Al + O2 → Al2O3
- Réponse attendue : **4 Al + 3 O2 → 2 Al2O3**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `balancing_more_002` · PRACTICE · DYNAMIC_BALANCER · brouillon

- EN : Balance: Na + Cl2 → NaCl
- FR : Équilibre : Na + Cl2 → NaCl
- ES : Ajusta: Na + Cl2 → NaCl
- Réponse attendue : **2 Na + Cl2 → 2 NaCl**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `balancing_more_post` · POST_TEST · DYNAMIC_BALANCER · brouillon

- EN : Balance: C2H6O + O2 → CO2 + H2O
- FR : Équilibre : C2H6O + O2 → CO2 + H2O
- ES : Ajusta: C2H6O + O2 → CO2 + H2O
- Réponse attendue : **C2H6O + 3 O2 → 2 CO2 + 3 H2O**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `balancing_more_j7` · J_PLUS_7 · DYNAMIC_BALANCER · brouillon

- EN : Balance: KClO3 → KCl + O2
- FR : Équilibre : KClO3 → KCl + O2
- ES : Ajusta: KClO3 → KCl + O2
- Réponse attendue : **2 KClO3 → 2 KCl + 3 O2**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 94 · `sat_percent` — SAT : pourcentages

- EN : SAT: percentages · ES : SAT: porcentajes
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Percent change: new value = original × (1 ± rate). To find the original value, divide the new value by that multiplier.
  - FR : Évolution en pourcentage : nouvelle valeur = valeur initiale × (1 ± taux). Pour retrouver la valeur initiale, divise la nouvelle valeur par ce coefficient.
  - ES : Variación porcentual: valor nuevo = valor inicial × (1 ± tasa). Para hallar el valor inicial, divide el valor nuevo entre ese multiplicador.
- Analogie
  - EN : A price after tax is a stretched copy of the original price.
  - FR : Un prix taxes comprises est une copie agrandie du prix de départ.
  - ES : Un precio con impuestos es una copia ampliada del precio inicial.
- Exemple
  - EN : With a 6 % sales tax, a bike costs 318 $. What is the price p before tax? Solve 1.06p = 318.
  - FR : Avec une taxe de 6 %, un vélo coûte 318 $. Quel est le prix p hors taxe ? Résous 1,06p = 318.
  - ES : Con un impuesto del 6 %, una bici cuesta 318 $. ¿Cuál es el precio p sin impuesto? Resuelve 1,06p = 318.
- Étape 1 : `1.06p = 318`
  - EN : Adding 6 % means multiplying by 1.06.
  - FR : Ajouter 6 %, c'est multiplier par 1,06.
  - ES : Sumar un 6 % es multiplicar por 1,06.
- Étape 2 : `p = \frac{318}{1.06}`
  - EN : Divide both sides by 1.06.
  - FR : Divise les deux membres par 1,06.
  - ES : Divide los dos miembros entre 1,06.
- Étape 3 : `p = 300`
  - EN : p = 300 $.
  - FR : p = 300 $.
  - ES : p = 300 $.
- Piège : ~~`318 \times 0.94 \approx 298.92`~~
  - EN : Taking 6 % off the final price.
  - FR : Retirer 6 % au prix final.
  - ES : Quitar un 6 % al precio final.
- Correction : `318 \div 1.06 = 300`
  - EN : The tax was calculated on the original price: divide by 1.06.
  - FR : La taxe a été calculée sur le prix de départ : divise par 1,06.
  - ES : El impuesto se calculó sobre el precio inicial: divide entre 1,06.
- [ ] Leçon approuvée

### `sat_percent_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : A store marks up an item by 40 % and sells it for 84 $. With p the cost: Solve 1.4p = 84.
- FR : Un magasin augmente un article de 40 % et le vend 84 $. Avec p le prix d'achat : Résous 1,4p = 84.
- ES : Una tienda sube un artículo un 40 % y lo vende a 84 $. Con p el costo: Resuelve 1,4p = 84.
- Réponse attendue : **p = 60**
  - Étape s1 : ÷ 1.4 → 60
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_percent_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : After a 15 % discount, a game costs 102 $. With p the original price: Solve 0.85p = 102.
- FR : Après une remise de 15 %, un jeu coûte 102 $. Avec p le prix initial : Résous 0,85p = 102.
- ES : Tras un descuento del 15 %, un juego cuesta 102 $. Con p el precio inicial: Resuelve 0,85p = 102.
- Réponse attendue : **p = 120**
  - Étape s1 : ÷ 0.85 → 120
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_percent_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : With an 8 % sales tax, a meal costs 54 $. With p the price before tax: Solve 1.08p = 54.
- FR : Avec une taxe de 8 %, un repas coûte 54 $. Avec p le prix hors taxe : Résous 1,08p = 54.
- ES : Con un impuesto del 8 %, una comida cuesta 54 $. Con p el precio sin impuesto: Resuelve 1,08p = 54.
- Réponse attendue : **p = 50**
  - Étape s1 : ÷ 1.08 → 50
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_percent_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A coat is 35 % off and costs 52 $. With p the original price: Solve 0.65p = 52.
- FR : Un manteau est soldé à −35 % et coûte 52 $. Avec p le prix initial : Résous 0,65p = 52.
- ES : Un abrigo tiene un 35 % de descuento y cuesta 52 $. Con p el precio inicial: Resuelve 0,65p = 52.
- Réponse attendue : **p = 80**
  - Étape s1 : ÷ 0.65 → 80
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_percent_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : A club grew by 25 % to 75 members. With n the members before: Solve 1.25n = 75.
- FR : Un club a augmenté de 25 % et compte 75 membres. Avec n le nombre de membres d'avant : Résous 1,25n = 75.
- ES : Un club creció un 25 % hasta 75 miembros. Con n los miembros anteriores: Resuelve 1,25n = 75.
- Réponse attendue : **n = 60**
  - Étape s1 : ÷ 1.25 → 60
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 95 · `sat_systems` — SAT : systèmes d'équations

- EN : SAT: systems of equations · ES : SAT: sistemas de ecuaciones
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : In a system, use one equation to express one variable, then substitute it into the other equation.
  - FR : Dans un système, utilise une équation pour exprimer une inconnue, puis remplace-la dans l'autre équation.
  - ES : En un sistema, usa una ecuación para expresar una incógnita y sustitúyela en la otra ecuación.
- Analogie
  - EN : Two clues in a riddle: each one alone is not enough, together they give the answer.
  - FR : Deux indices dans une énigme : chacun seul ne suffit pas, ensemble ils donnent la réponse.
  - ES : Dos pistas en un acertijo: cada una sola no basta, juntas dan la respuesta.
- Exemple
  - EN : There are a adult tickets and c child tickets, with a = c + 5 and a + c = 25. Find c.
  - FR : Il y a a billets adultes et c billets enfants, avec a = c + 5 et a + c = 25. Trouve c.
  - ES : Hay a entradas de adulto y c de niño, con a = c + 5 y a + c = 25. Halla c.
- Étape 1 : `(c + 5) + c = 25`
  - EN : Replace a by c + 5 in the second equation.
  - FR : Remplace a par c + 5 dans la deuxième équation.
  - ES : Sustituye a por c + 5 en la segunda ecuación.
- Étape 2 : `2c = 20`
  - EN : 2c + 5 = 25, so 2c = 20.
  - FR : 2c + 5 = 25, donc 2c = 20.
  - ES : 2c + 5 = 25, así que 2c = 20.
- Étape 3 : `c = 10, \quad a = 15`
  - EN : c = 10, and then a = 15.
  - FR : c = 10, puis a = 15.
  - ES : c = 10, y entonces a = 15.
- Étape 4
  - EN : Check: 15 + 10 = 25 and 15 = 10 + 5.
  - FR : Vérifie : 15 + 10 = 25 et 15 = 10 + 5.
  - ES : Comprueba: 15 + 10 = 25 y 15 = 10 + 5.
- Piège
  - EN : Answering with the wrong variable: the question asks for c, not a.
  - FR : Répondre avec la mauvaise inconnue : la question demande c, pas a.
  - ES : Responder con la incógnita equivocada: la pregunta pide c, no a.
- Correction
  - EN : Re-read the question before giving the answer.
  - FR : Relis la question avant de donner la réponse.
  - ES : Vuelve a leer la pregunta antes de responder.
- [ ] Leçon approuvée

### `sat_systems_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Adult tickets cost 10 $ more than child tickets (a = c + 10). One of each costs 50 $ (a + c = 50). Substitute: Solve 2c + 10 = 50.
- FR : Une place adulte coûte 10 $ de plus qu'une place enfant (a = c + 10). Une de chaque coûte 50 $ (a + c = 50). Substitue : Résous 2c + 10 = 50.
- ES : La entrada de adulto cuesta 10 $ más que la de niño (a = c + 10). Una de cada cuesta 50 $ (a + c = 50). Sustituye: Resuelve 2c + 10 = 50.
- Réponse attendue : **c = 20**
  - Étape s1 : − 10 → 40
  - Étape s2 : ÷ 2 → 20
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_systems_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : There are twice as many red marbles as blue ones (r = 2b) and 36 marbles in all (r + b = 36). Substitute: Solve 3b = 36.
- FR : Il y a deux fois plus de billes rouges que de bleues (r = 2b) et 36 billes en tout (r + b = 36). Substitue : Résous 3b = 36.
- ES : Hay el doble de canicas rojas que azules (r = 2b) y 36 canicas en total (r + b = 36). Sustituye: Resuelve 3b = 36.
- Réponse attendue : **b = 12**
  - Étape s1 : ÷ 3 → 12
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_systems_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : Two numbers differ by 4 (x = y − 4) and add up to 40 (x + y = 40). Substitute x: Solve 2y − 4 = 40.
- FR : Deux nombres diffèrent de 4 (x = y − 4) et leur somme vaut 40 (x + y = 40). Remplace x : Résous 2y − 4 = 40.
- ES : Dos números se diferencian en 4 (x = y − 4) y suman 40 (x + y = 40). Sustituye x: Resuelve 2y − 4 = 40.
- Réponse attendue : **y = 22**
  - Étape s1 : + 4 → 44
  - Étape s2 : ÷ 2 → 22
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_systems_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A rectangle is 3 times as long as it is wide (L = 3w); L + w = 48. Substitute: Solve 4w = 48.
- FR : Un rectangle est 3 fois plus long que large (L = 3w) ; L + w = 48. Substitue : Résous 4w = 48.
- ES : Un rectángulo es 3 veces más largo que ancho (L = 3w); L + w = 48. Sustituye: Resuelve 4w = 48.
- Réponse attendue : **w = 12**
  - Étape s1 : ÷ 4 → 12
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_systems_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Sara has 8 $ more than Leo (s = l + 8); together they have 30 $. Substitute: Solve 2l + 8 = 30.
- FR : Sara a 8 $ de plus que Léo (s = l + 8) ; ensemble ils ont 30 $. Substitue : Résous 2l + 8 = 30.
- ES : Sara tiene 8 $ más que Leo (s = l + 8); juntos tienen 30 $. Sustituye: Resuelve 2l + 8 = 30.
- Réponse attendue : **l = 11**
  - Étape s1 : − 8 → 22
  - Étape s2 : ÷ 2 → 11
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `asvab_mock_b_mk_08` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : 2x + y = 11 and x − y = 1. What is x?
- FR : 2x + y = 11 et x − y = 1. Que vaut x ?
- ES : — (repli anglais)
- Réponse attendue : **4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 96 · `sat_units` — SAT : unités et taux

- EN : SAT: units and rates · ES : SAT: unidades y tasas
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Chain the rates so that the units cancel: (words per minute) × minutes = words.
  - FR : Enchaîne les taux pour que les unités se simplifient : (mots par minute) × minutes = mots.
  - ES : Encadena las tasas para que las unidades se simplifiquen: (palabras por minuto) × minutos = palabras.
- Analogie
  - EN : Like a row of dominoes: each fraction knocks down one unit.
  - FR : Comme une rangée de dominos : chaque fraction fait tomber une unité.
  - ES : Como una fila de fichas de dominó: cada fracción tumba una unidad.
- Exemple
  - EN : A tap drips 4 mL per minute. How many litres drip in 1 day?
  - FR : Un robinet goutte à 4 mL par minute. Combien de litres s'écoulent en 1 jour ?
  - ES : Un grifo gotea 4 mL por minuto. ¿Cuántos litros caen en 1 día?
- Étape 1 : `24 \times 60 = 1440\text{ min}`
  - EN : 1 day = 24 hours = 24 × 60 = 1440 minutes.
  - FR : 1 jour = 24 heures = 24 × 60 = 1440 minutes.
  - ES : 1 día = 24 horas = 24 × 60 = 1440 minutos.
- Étape 2 : `4\,\frac{\text{mL}}{\text{min}} \times 1440\text{ min} = 5760\text{ mL}`
  - EN : Multiply the rate by the time: the minutes cancel.
  - FR : Multiplie le taux par la durée : les minutes se simplifient.
  - ES : Multiplica la tasa por el tiempo: los minutos se simplifican.
- Étape 3 : `5760\text{ mL} \times \frac{1\text{ L}}{1000\text{ mL}} = 5.76\text{ L}`
  - EN : Convert into litres: 5.76 L.
  - FR : Convertis en litres : 5,76 L.
  - ES : Convierte a litros: 5,76 L.
- Piège : ~~`4 \times 24 = 96\text{ mL}`~~
  - EN : Forgetting a conversion: one day is not 24 minutes.
  - FR : Oublier une conversion : un jour, ce n'est pas 24 minutes.
  - ES : Olvidar una conversión: un día no son 24 minutos.
- Correction : `4 \times 1440 = 5760\text{ mL}`
  - EN : Write every unit and check that they cancel.
  - FR : Écris toutes les unités et vérifie qu'elles se simplifient.
  - ES : Escribe todas las unidades y comprueba que se simplifican.
- [ ] Leçon approuvée

### `sat_units_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A car uses 6 L of fuel per 100 km. How many litres does it use for 250 km?
- FR : Une voiture consomme 6 L aux 100 km. Combien de litres consomme-t-elle pour 250 km ?
- ES : Un coche gasta 6 L cada 100 km. ¿Cuántos litros gasta en 250 km?
- Réponse attendue : **15 L**
- Démarche : 250 km × (6 L / 100 km)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_units_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Ana types 60 words per minute. How many words does she type in 45 min?
- FR : Ana tape 60 mots par minute. Combien de mots tape-t-elle en 45 min ?
- ES : Ana escribe 60 palabras por minuto. ¿Cuántas palabras escribe en 45 min?
- Réponse attendue : **2700 words**
- Démarche : 45 min × (60 words / 1 min)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_units_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A train moves at 15 m/s for 3 h. How many kilometres does it travel?
- FR : Un train roule à 15 m/s pendant 3 h. Combien de kilomètres parcourt-il ?
- ES : Un tren va a 15 m/s durante 3 h. ¿Cuántos kilómetros recorre?
- Réponse attendue : **162 km**
- Démarche : 3 h × (60 min / 1 h) × (60 s / 1 min) × (15 m / 1 s) × (1 km / 1000 m)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_units_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A pump moves 12 L per minute. How many litres does it move in 2.5 h?
- FR : Une pompe débite 12 L par minute. Combien de litres débite-t-elle en 2,5 h ?
- ES : Una bomba mueve 12 L por minuto. ¿Cuántos litros mueve en 2,5 h?
- Réponse attendue : **1800 L**
- Démarche : 2.5 h × (60 min / 1 h) × (12 L / 1 min)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

### `sat_units_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A scooter uses 5 L per 100 km. How much fuel for 400 km?
- FR : Un scooter consomme 5 L aux 100 km. Combien de carburant pour 400 km ?
- ES : Una moto gasta 5 L cada 100 km. ¿Cuánto combustible para 400 km?
- Réponse attendue : **20 L**
- Démarche : 400 km × (5 L / 100 km)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

## 100 · `ar_multistep` — Problèmes à plusieurs étapes

- EN : Multi-step word problems · ES : Problemas de varios pasos
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Break a word problem into steps: decide what each step needs, compute it, and carry the result to the next step. When you divide, decide what the remainder means in the story.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Like a recipe: each step uses what the previous step made.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A school orders 7 boxes of 24 pencils and hands out 150 pencils. How many pencils are left?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `7 \times 24 = 168`
  - EN : Find the total number of pencils.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `168 - 150 = 18`
  - EN : Subtract the pencils handed out.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `18`
  - EN : 18 pencils are left.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`50 \div 12 \approx 4 \text{ vans}`~~
  - EN : 50 people ride in vans that hold 12 each: 50 ÷ 12 ≈ 4, so 4 vans.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `50 \div 12 = 4 \text{ R } 2 \Rightarrow 5 \text{ vans}`
  - EN : 4 vans leave 2 people behind: you must round up to 5 vans.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `ar_multistep_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : A bus holds 40 riders. How many buses are needed to carry 130 riders?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `ar_multistep_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A store has 480 cans. It sells 135 cans on Monday and 158 cans on Tuesday. How many cans are left?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **187**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `ar_multistep_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Ribbon comes in 75-inch rolls. Each bow needs 8 inches. How many complete bows can you make from one roll?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **9**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `ar_multistep_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A teacher buys 6 packs of 18 markers, then gives each of 25 students 4 markers. How many markers are left?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `ar_multistep_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : Tickets cost $9 each. A club has $250. How many tickets can it buy?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **27**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_ar_01` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A warehouse has 1,250 boxes. A truck carries 48 boxes. How many trucks are needed to move all the boxes?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **27**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_ar_15` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Pat earns $15 an hour for 40 hours and $22.50 an hour for 6 extra hours. What is Pat’s total pay?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **735**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_01` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A hall must seat 275 guests at tables of 8. How many tables are needed?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **35**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_15` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Pens cost $0.85 each. Jamie buys 12 pens and pays with a $20 bill. How much change does Jamie get?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **49/5**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 102 · `ar_money` — Argent et prix unitaires

- EN : Money and unit prices · ES : Dinero y precios unitarios
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : To compare offers, find the price of one unit: divide the price by the quantity. Line up the decimal points when you add or subtract money.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : The price per ounce is the "speed" of spending.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A 12-ounce bag costs $3.60 and a 20-ounce bag costs $5.40. Which bag is cheaper per ounce?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `3.60 \div 12 = 0.30`
  - EN : Small bag: divide the price by 12.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `5.40 \div 20 = 0.27`
  - EN : Large bag: divide the price by 20.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `0.27 < 0.30`
  - EN : 0.27 is less than 0.30: the large bag is cheaper per ounce.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`3.60 < 5.40`~~
  - EN : Choosing the bag with the lower total price.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `0.30 > 0.27`
  - EN : Compare the price of one ounce, not the price of the whole bag.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `ar_money_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : Notebooks cost $2.35 each. What do 6 notebooks cost?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **141/10**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `ar_money_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : You pay for a $13.65 lunch with a $20 bill. How much change do you get?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **127/20**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `ar_money_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Brand A sells 3 pounds of rice for $4.50. Brand B sells 5 pounds for $6.50. What is the lower price per pound?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **13/10**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `ar_money_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A pack of 8 pens costs $6.00. What is the price of one pen?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `ar_money_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : Gas costs $3.40 a gallon. How much do 12 gallons cost?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **204/5**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_ar_11` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Apples cost $1.20 a pound. How much do 3.5 pounds cost?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **21/5**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_11` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A 6-pack of water costs $4.14. What is the price per bottle?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **69/100**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-03 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 104 · `simple_interest` — Intérêts simples

- EN : Simple interest · ES : Interés simple
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Simple interest: I = P × r × t, with the rate r written as a decimal and the time t in years. Turn months into years first.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Interest is the rent you earn for lending your money.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : $2,000 is saved at 3% simple interest per year for 4 years. How much interest does it earn?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `r = 0.03`
  - EN : Write the rate as a decimal: 3% = 0.03.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `I = 2000 \times 0.03 \times 4`
  - EN : Multiply principal, rate and time.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `I = 240`
  - EN : The interest is $240.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`1000 \times 0.04 \times 6 = 240`~~
  - EN : For 6 months, using t = 6.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `1000 \times 0.04 \times 0.5 = 20`
  - EN : 6 months is half a year: t = 6 ÷ 12 = 0.5.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `simple_interest_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : $1,500 earns 4% simple interest per year. How much interest does it earn in 2 years?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **120**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `simple_interest_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : $800 is borrowed at 5% simple interest per year for 3 years. How much interest is owed?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **120**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `simple_interest_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : $1,200 is saved at 6% simple interest per year for 9 months. How much interest does it earn?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **54**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `simple_interest_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : $3,000 earns 2.5% simple interest per year for 4 years. How much interest does it earn?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **300**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `simple_interest_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : $600 earns $54 of simple interest in 3 years. What is the yearly interest rate, in percent?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_ar_04` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : $2,400 earns 5% simple interest per year. How much interest does it earn in 18 months?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **180**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_04` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : $5,000 is saved at 3.5% simple interest per year for 2 years. How much interest does it earn?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **350**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 106 · `work_rate` — Travail combiné

- EN : Working together · ES : Trabajo conjunto
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Add rates, not times. If one worker needs a hours, they do 1/a of the job each hour. Together they do 1/a + 1/b of the job per hour; the time is 1 divided by that sum.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Two hoses filling one pool: their flows add up.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Ana paints a fence in 6 hours and Ben in 3 hours. How long do they take together?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `\frac{1}{6} + \frac{1}{3} = \frac{1}{2}`
  - EN : Add their rates (part of the fence per hour).
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `\text{rate} = \frac{1}{2}`
  - EN : Together they paint half the fence each hour.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `t = 2`
  - EN : Time = 1 ÷ rate = 2 hours.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`\frac{6 + 3}{2} = 4.5`~~
  - EN : Averaging the times: (6 + 3) ÷ 2 = 4.5 hours.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `\frac{1}{\frac{1}{6} + \frac{1}{3}} = 2`
  - EN : Working together must be faster than the faster worker alone: add the rates.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `work_rate_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : One pump empties a tank in 4 hours, another in 12 hours. Working together, how many hours do they take?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `work_rate_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Maria can mow a lawn in 3 hours and her brother in 6 hours. How many hours do they take together?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **2**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `work_rate_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Printer A prints a job in 10 minutes and printer B in 15 minutes. How many minutes do they take together?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **6**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `work_rate_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : One crew builds a wall in 8 days, another crew in 24 days. How many days do they take together?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **6**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `work_rate_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : A faucet fills a tub in 12 minutes and a second faucet in 6 minutes. How many minutes do both faucets take together?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_ar_07` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : One crew loads a ship in 6 hours and a second crew in 12 hours. How many hours do they take together?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_07` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Pipe A fills a tank in 3 hours and pipe B in 6 hours. How many hours do they take together?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **2**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 108 · `mean_average` — Moyenne

- EN : Mean (average) · ES : Media (promedio)
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Mean = sum of the values ÷ number of values. To reach a target mean, the total must be target × number of values; the missing value is that total minus the known values.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Leveling piles of sand so that every pile has the same height.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Test scores are 82, 90 and 75. What score on the 4th test gives a mean of 85?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `85 \times 4 = 340`
  - EN : Total needed for a mean of 85 over 4 tests.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `82 + 90 + 75 = 247`
  - EN : Total of the known scores.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `340 - 247 = 93`
  - EN : The missing score is the difference.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`\frac{340}{3}`~~
  - EN : Dividing by 3 when there are 4 tests.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `85 \times 4 = 340`
  - EN : Count every value, including the one you are looking for.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `mean_average_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : Find the mean of 12, 15, 20 and 13.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **15**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `mean_average_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A runner’s times are 9, 11, 10, 12 and 8 minutes. What is the mean time?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **10**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `mean_average_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Test scores are 70, 85 and 91. What must the 4th score be for a mean of 80?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **74**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `mean_average_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : The mean of 5 numbers is 18. Four of them are 15, 20, 17 and 22. What is the fifth number?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **16**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `mean_average_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : Daily sales were $120, $95, $140 and $105. What was the mean daily sale?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **115**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_ar_08` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Test scores are 88, 76 and 91. What score on the next test makes the mean 86?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **89**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_08` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : The mean of 6 numbers is 14. What is their sum?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **84**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 110 · `customary_units` — Unités de mesure américaines

- EN : US customary units · ES : Unidades de medida estadounidenses
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Customary units are not base 10: 12 inches = 1 foot, 3 feet = 1 yard, 16 ounces = 1 pound, 4 quarts = 1 gallon, 60 minutes = 1 hour. Multiply to go to a smaller unit, divide to go to a bigger one.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Like making change: one foot is a "coin" worth 12 inches.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : How many inches are in 5 ft 7 in?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `5 \times 12 = 60`
  - EN : 5 feet is 5 groups of 12 inches.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `60 + 7 = 67`
  - EN : Add the 7 extra inches.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `67 \text{ in}`
  - EN : 5 ft 7 in = 67 in.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`5\text{ ft } 7\text{ in} = 5.7\text{ ft}`~~
  - EN : Treating 5 ft 7 in as 5.7 ft.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `5 + \frac{7}{12} \approx 5.58\text{ ft}`
  - EN : 7 inches is 7/12 of a foot, not 0.7 foot.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `customary_units_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : How many ounces are in 3 pounds?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **48**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `customary_units_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A board is 9 feet long. How long is it in inches?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **108**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `customary_units_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A recipe needs 10 quarts of water. How many gallons is that?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **5/2**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `customary_units_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A trip takes 2 hours 45 minutes. How many minutes is that?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **165**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `customary_units_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : A rope is 4 yards long. How long is it in feet?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_ar_09` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A board 8 ft 6 in long is cut into 3 equal pieces. How long is each piece, in inches?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **34**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_09` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A jug holds 3 gallons. How many quarts is that?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-10 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 112 · `number_theory` — Diviseurs, multiples et nombres premiers

- EN : Factors, multiples and primes · ES : Divisores, múltiplos y números primos
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : The greatest common factor (GCF) is the largest number that divides both numbers; the least common multiple (LCM) is the smallest number that both divide. Prime factorizations give both.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : GCF: the biggest tile that fits two lengths exactly. LCM: the first time two blinking lights blink together.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Find the GCF and the LCM of 12 and 18.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `12 = 2^2 \times 3,\ 18 = 2 \times 3^2`
  - EN : Write the prime factorizations.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `2 \times 3 = 6`
  - EN : GCF: shared primes with their lowest powers.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `2^2 \times 3^2 = 36`
  - EN : LCM: all primes with their highest powers.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`\gcd(12, 18) = 36`~~
  - EN : Swapping them: GCF(12, 18) = 36.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `\gcd(12, 18) = 6`
  - EN : The GCF can’t be larger than the smaller number; the LCM can’t be smaller than the larger one.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `number_theory_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the greatest common factor of 24 and 36?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `number_theory_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : What is the least common multiple of 6 and 8?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **24**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `number_theory_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Buses leave every 15 minutes and trains every 20 minutes. Both just left. In how many minutes will they leave together again?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **60**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `number_theory_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the greatest common factor of 42 and 56?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **14**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `number_theory_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : How many prime numbers are there between 10 and 30?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **6**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_mk_06` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the least common multiple of 9 and 12?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **36**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_06` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the greatest common factor of 48 and 60?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 114 · `integers_order_ops` — Entiers relatifs et priorités des opérations

- EN : Integers and order of operations · ES : Enteros y orden de las operaciones
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Order of operations: parentheses, exponents, multiplication and division (left to right), then addition and subtraction (left to right). In −3², the exponent comes first: −3² = −9, but (−3)² = 9.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Grammar for math: the expression can mean only one thing.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Evaluate 8 − 2 × (5 − 9).
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `8 - 2 \times (-4)`
  - EN : Parentheses first: 5 − 9 = −4.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `8 - (-8)`
  - EN : Multiply: 2 × (−4) = −8.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `8 + 8 = 16`
  - EN : Subtracting −8 means adding 8.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`-3^2 = 9`~~
  - EN : Reading −3² as (−3)².
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `-3^2 = -(3^2) = -9`
  - EN : The exponent applies to 3 only; the minus sign comes after.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `integers_order_ops_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : Evaluate 6 + 4 × 3.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **18**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `integers_order_ops_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Evaluate −4² + 10.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **−6**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `integers_order_ops_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Evaluate 20 − 3 × (2 − 7).
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **35**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `integers_order_ops_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : Evaluate (−5) × (−4) − 3 × 6.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **2**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `integers_order_ops_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : Evaluate (−2)³ + 3².
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **1**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_mk_01` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Evaluate 18 − 4 × 3 + 2².
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **10**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_01` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Evaluate (−6) − (−9) + 3 × (−2).
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **−3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 116 · `exponent_rules` — Règles des puissances

- EN : Exponent rules · ES : Reglas de los exponentes
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : With the same base: multiplying adds the exponents, dividing subtracts them, and a power of a power multiplies them. a⁰ = 1 and a⁻ⁿ = 1/aⁿ.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : An exponent counts how many times the base appears in a product.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Simplify 2³ × 2⁴ and find its value.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `2^3 \times 2^4 = 2^{3+4}`
  - EN : Same base: add the exponents.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `2^7`
  - EN : 3 + 4 = 7.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `2^7 = 128`
  - EN : Find the value.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`2^3 \times 2^4 = 2^{12}`~~
  - EN : Multiplying the exponents: 2³ × 2⁴ = 2¹².
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `2^3 \times 2^4 = 2^{7}`
  - EN : Count the factors: three 2s times four 2s is seven 2s.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `exponent_rules_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : x³ · x⁵ = xⁿ. What is n?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `exponent_rules_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : What is the value of 3² × 3³?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **243**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `exponent_rules_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : What is the value of 5⁶ ÷ 5⁴?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **25**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `exponent_rules_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the value of (2³)²?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **64**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `exponent_rules_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : What is the value of 4⁻²?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **1/16**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_mk_02` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : a⁴ · a⁵ = aⁿ. What is n?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **9**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_02` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the value of 2⁵ ÷ 2²?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 118 · `square_roots` — Racines carrées

- EN : Square roots · ES : Raíces cuadradas
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : √n is the number that, multiplied by itself, gives n: √49 = 7 because 7 × 7 = 49. To simplify, take out perfect squares: √(a²b) = a√b.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : The side of a square whose area is n.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Simplify √72.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `\sqrt{72} = \sqrt{36 \times 2}`
  - EN : Find the largest perfect-square factor: 72 = 36 × 2.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `\sqrt{36}\sqrt{2} = 6\sqrt{2}`
  - EN : Take the square root of 36.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `(6\sqrt{2})^2 = 36 \times 2 = 72`
  - EN : Check by squaring.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`\sqrt{64} = 32`~~
  - EN : Halving: √64 = 32.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `\sqrt{64} = 8`
  - EN : Check by squaring: 8 × 8 = 64, so √64 = 8.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `square_roots_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is √144?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `square_roots_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Simplify √50.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **5*sqrt(2)**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `square_roots_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : √70 lies between two consecutive whole numbers. What is the smaller one?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `square_roots_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : Simplify √48.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **4*sqrt(3)**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `square_roots_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : What is √81 + √16?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **13**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_mk_03` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is √196?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **14**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_03` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Simplify √75.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **5*sqrt(3)**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 120 · `algebraic_expressions` — Expressions algébriques

- EN : Algebraic expressions · ES : Expresiones algebraicas
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Evaluate by replacing the letter with its value, then follow the order of operations. Distribute to every term inside the parentheses: a(b + c) = ab + ac.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Each term inside the parentheses gets its own handshake.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Evaluate 3(x + 4) − 2x for x = 5.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `3(x + 4) - 2x = 3x + 12 - 2x`
  - EN : Distribute the 3 to both terms.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `x + 12`
  - EN : Combine like terms.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `5 + 12 = 17`
  - EN : Replace x with 5.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`3(x + 4) = 3x + 4`~~
  - EN : Distributing to the first term only: 3(x + 4) = 3x + 4.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `3(x + 4) = 3x + 12`
  - EN : Multiply every term in the parentheses.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `algebraic_expressions_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : Evaluate 2a² − 3a for a = 4.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **20**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `algebraic_expressions_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : 5(x + 3) = 5x + c. What is c?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **15**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `algebraic_expressions_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : 4(2x − 1) + 3x = ax + b. What is b?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **−4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `algebraic_expressions_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : Evaluate 7 − 2(y − 3) for y = 10.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **−7**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `algebraic_expressions_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : 6x + 15 = c(2x + 5). What is c?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_mk_07` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Evaluate 3x² − 2x + 1 for x = −2.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **17**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_07` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : −2(3x − 4) = ax + b. What is b?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 122 · `linear_inequalities` — Inéquations du premier degré

- EN : Linear inequalities · ES : Desigualdades lineales
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Solve an inequality like an equation, with one extra rule: multiplying or dividing both sides by a negative number reverses the inequality sign.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : On a number line, multiplying by −1 is a mirror: the order flips.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Solve −3x + 4 > 19.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `-3x > 15`
  - EN : Subtract 4 from both sides.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `x < -5`
  - EN : Divide by −3 and reverse the sign.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `22 > 19`
  - EN : Check with x = −6: −3(−6) + 4 = 22, and 22 > 19.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`-2x < 6 \Rightarrow x < -3`~~
  - EN : Dividing by a negative number without reversing the sign.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `-2x < 6 \Rightarrow x > -3`
  - EN : Reverse the sign each time you multiply or divide by a negative.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `linear_inequalities_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve 2x + 3 < 11.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **x < 4**
  - Étape s1 : − 3 → 8
  - Étape s2 : ÷ 2 → 4
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `linear_inequalities_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve −2x + 5 ≥ 13.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **x ≤ −4**
  - Étape s1 : − 5 → 8
  - Étape s2 : ÷ (−2) → −4
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_INEQUALITY_NO_FLIP` : Multiplies or divides an inequality by a negative number without reversing the sign.
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `linear_inequalities_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve 4x − 7 > 9.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **x > 4**
  - Étape s1 : + 7 → 16
  - Étape s2 : ÷ 4 → 4
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `linear_inequalities_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : Solve −5x − 2 ≤ 18.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **x ≥ −4**
  - Étape s1 : + 2 → 20
  - Étape s2 : ÷ (−5) → −4
- Erreur type `MC_INEQUALITY_NO_FLIP` : Multiplies or divides an inequality by a negative number without reversing the sign.
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `linear_inequalities_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve −x + 6 < 2.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **x > 4**
  - Étape s1 : − 6 → −4
  - Étape s2 : ÷ (−1) → 4
- Erreur type `MC_INEQUALITY_NO_FLIP` : Multiplies or divides an inequality by a negative number without reversing the sign.
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_mk_05` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : −3x + 2 > 11. What is the greatest integer x that makes this true?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **−4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_05` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : 2x − 5 ≤ 9. What is the greatest value of x?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **7**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 124 · `quadratics_basic` — Équations du second degré simples

- EN : Simple quadratic equations · ES : Ecuaciones cuadráticas sencillas
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Zero product: if (x − a)(x − b) = 0, then x = a or x = b. To factor x² + bx + c, find two numbers whose product is c and whose sum is b. For x² = k, x = √k or x = −√k.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : If a product is zero, one factor must be zero, like a lamp that is off because one switch is off.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Solve x² − 5x + 6 = 0.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `x^2 - 5x + 6 = (x - 2)(x - 3)`
  - EN : Two numbers with product 6 and sum −5: −2 and −3.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `x - 2 = 0 \text{ or } x - 3 = 0`
  - EN : Set each factor equal to zero.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `x = 2 \text{ or } x = 3`
  - EN : Solve each one.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`(x + 4)(x - 1) = 0 \Rightarrow x = 4`~~
  - EN : Taking the numbers in the factors with their signs: (x + 4)(x − 1) = 0 → x = 4 or x = −1.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `(x + 4)(x - 1) = 0 \Rightarrow x = -4 \text{ or } x = 1`
  - EN : Each factor is zero when x is the opposite of its number.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `quadratics_basic_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : x² = 49 and x is positive. What is x?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **7**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `quadratics_basic_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Solve (x − 6)(x + 2) = 0. What is the positive solution?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **6**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `quadratics_basic_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : x² + 7x + 10 = 0. What is the sum of its two solutions?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **−7**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `quadratics_basic_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : x² − x − 12 = 0. What is the positive solution?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `quadratics_basic_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : Evaluate x² − 3x + 2 for x = −2.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_mk_10` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : x² − 9x + 20 = 0. What is the greater solution?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **5**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_10` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : x² = 64 and x is negative. What is x?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **−8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 126 · `angles` — Angles

- EN : Angles · ES : Ángulos
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Complementary angles add up to 90°, supplementary angles add up to 180°, vertical angles are equal, and the three angles of a triangle add up to 180°.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : A straight line is a half turn: 180°.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Two angles of a triangle measure 48° and 77°. Find the third angle.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `48 + 77 + x = 180`
  - EN : The angles of a triangle add up to 180°.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `125 + x = 180`
  - EN : Add the known angles.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `x = 55^\circ`
  - EN : Subtract.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`90 - 35 = 55^\circ`~~
  - EN : Using 90° for a supplement.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `180 - 35 = 145^\circ`
  - EN : Supplementary: 180°. Complementary: 90°.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `angles_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the supplement of a 65° angle?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **115**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-12 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `angles_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A triangle has angles of 40° and 85°. What is the third angle?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **55**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-12 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `angles_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : What is the complement of a 28° angle?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **62**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-12 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `angles_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : Two angles form a straight line. One measures 132°. What is the other?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **48**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-12 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `angles_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : Two vertical angles measure (3x)° and 75°. What is x?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **25**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-12 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_mk_11` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Two angles are supplementary. One is 4 times the other. What is the smaller angle?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **36**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-12 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_11` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : The angles of a triangle measure 2x°, 3x° and 4x°. What is the smallest angle?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **40**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-12 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 128 · `perimeter_area` — Périmètre et aire

- EN : Perimeter and area · ES : Perímetro y área
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Perimeter is the distance around a shape (add the sides). Area is the space inside: rectangle = length × width, triangle = ½ × base × height, trapezoid = ½ × (b₁ + b₂) × height.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Perimeter is the fence; area is the grass.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A rectangular yard is 30 ft by 18 ft. How much fencing goes around it, and how much sod covers it?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `P = 2(30 + 18) = 96 \text{ ft}`
  - EN : Perimeter: add all four sides.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `A = 30 \times 18 = 540 \text{ ft}^2`
  - EN : Area: length × width.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `96 \text{ ft},\ 540 \text{ ft}^2`
  - EN : Fencing is a perimeter; sod is an area.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`\text{fence} = 30 \times 18`~~
  - EN : Multiplying the sides to find the length of a fence.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `\text{fence} = 2(30 + 18)`
  - EN : A fence goes around: add the sides.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `perimeter_area_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : A rectangle is 12 ft long and 7 ft wide. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **84**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-14 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `perimeter_area_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A garden is 25 ft by 16 ft. How many feet of fence go around it?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **82**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-14 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `perimeter_area_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A triangle has a base of 10 in and a height of 7 in. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **35**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-14 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `perimeter_area_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A floor is 15 ft by 12 ft. Tiles are 1 ft by 1 ft, and a box holds 20 tiles. How many boxes are needed?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **9**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-14 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `perimeter_area_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : A trapezoid has bases of 8 m and 12 m and a height of 5 m. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **50**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-14 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_ar_12` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A room is 14 ft by 11 ft. Carpet costs $3 per square foot. What does it cost to carpet the room?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **462**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-12 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_ar_12` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A square has a perimeter of 36 ft. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **81**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-12 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 130 · `pythagorean` — Théorème de Pythagore

- EN : The Pythagorean theorem · ES : Teorema de Pitágoras
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : In a right triangle with legs a and b and hypotenuse c: a² + b² = c². The hypotenuse is the longest side, opposite the right angle.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : The squares built on the two legs together fill the square built on the hypotenuse.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A ladder reaches 12 ft up a wall; its foot is 5 ft from the wall. How long is the ladder?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `5^2 + 12^2 = c^2`
  - EN : Write a² + b² = c².
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `25 + 144 = 169`
  - EN : Square and add.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `c = \sqrt{169} = 13`
  - EN : Take the square root.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`5 + 12 = 17`~~
  - EN : Adding the legs: 5 + 12 = 17.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `\sqrt{5^2 + 12^2} = 13`
  - EN : Square the legs, add, then take the square root.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `pythagorean_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : A right triangle has legs of 6 ft and 8 ft. How long is the hypotenuse?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **10**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `pythagorean_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A right triangle has a hypotenuse of 13 m and a leg of 5 m. How long is the other leg?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `pythagorean_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A right triangle has legs of 2 and 3. How long is the hypotenuse?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **sqrt(13)**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `pythagorean_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A TV screen is 24 in wide and 18 in tall. How long is its diagonal?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **30**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `pythagorean_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : A right triangle has two legs of 4 cm. How long is the hypotenuse?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **4*sqrt(2)**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_mk_12` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A right triangle has legs of 9 and 12. How long is the hypotenuse?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **15**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_12` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A 10-ft ladder leans against a wall with its foot 6 ft from the wall. How high up the wall does it reach?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 132 · `circles` — Cercle

- EN : Circles · ES : Círculos
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Diameter = 2 × radius. Circumference C = 2πr = πd; area A = πr². Read carefully whether the problem gives the radius or the diameter.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : The radius is one spoke of a wheel; the diameter is two spokes in a line.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A circle has a diameter of 10 cm. Find its area.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `r = 10 \div 2 = 5`
  - EN : Find the radius: half the diameter.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `A = \pi \times 5^2`
  - EN : Use A = πr².
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `A = 25\pi \approx 78.5 \text{ cm}^2`
  - EN : Leave the answer in terms of π.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`A = \pi \times 10^2 = 100\pi`~~
  - EN : Using the diameter in A = πr².
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `A = \pi \times 5^2 = 25\pi`
  - EN : Halve the diameter first.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `circles_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : A circle has a radius of 4 in. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **16*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `circles_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A circle has a diameter of 14 ft. What is its circumference?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **14*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `circles_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A circle has a diameter of 12 m. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **36*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `circles_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A circle has a radius of 9 cm. What is its circumference?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **18*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `circles_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : A circular rug has a circumference of 20π ft. What is its radius?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **10**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_mk_13` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A circle has a diameter of 20 in. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **100*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_13` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A circle has a radius of 5 m. What is its circumference?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **10*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 134 · `volume_solids` — Volume des solides

- EN : Volume of solids · ES : Volumen de sólidos
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Box: V = length × width × height. Cube: V = s³. Cylinder: V = πr²h. If every length is multiplied by k, the volume is multiplied by k³.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Volume counts the unit cubes that fill the solid.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A cylinder has a radius of 3 in and a height of 10 in. Find its volume.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `V = \pi \times 3^2 \times 10`
  - EN : Use V = πr²h.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `V = 90\pi`
  - EN : 3² × 10 = 90.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `90\pi \approx 282.7 \text{ in}^3`
  - EN : Approximate if needed.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`\text{edges} \times 2 \Rightarrow V \times 2`~~
  - EN : Doubling every edge doubles the volume.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `\text{edges} \times 2 \Rightarrow V \times 2^3 = V \times 8`
  - EN : Each of the three dimensions doubles: 2 × 2 × 2 = 8.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `volume_solids_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : A box is 6 in long, 4 in wide and 5 in high. What is its volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **120**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `volume_solids_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A cube has edges of 7 cm. What is its volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **343**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `volume_solids_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A cylinder has a radius of 2 m and a height of 5 m. What is its volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **20*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `volume_solids_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A box has a volume of 40 ft³. Each of its edges is doubled. What is the new volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **320**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `volume_solids_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : A fish tank is 30 in long, 12 in wide and 15 in high. What is its volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **5400**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_mk_14` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A cylinder has a radius of 3 ft and a height of 7 ft. What is its volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **63*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_14` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A cube has a volume of 27 in³. Each edge is doubled. What is the new volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **216**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

## 136 · `probability_basic` — Probabilités et statistiques

- EN : Probability and statistics · ES : Probabilidad y estadística
- Tranche : HIGH_15_18

### Micro-leçon · brouillon

- Idée clé
  - EN : Probability = favorable outcomes ÷ all possible outcomes. Median: the middle value of the sorted list. Mode: the most frequent value. Range: largest − smallest.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Probability is the share of the bag that you want to draw.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A bag has 3 red, 5 blue and 2 green marbles. What is the probability of drawing a blue marble?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `5`
  - EN : Favorable outcomes: the blue marbles.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `3 + 5 + 2 = 10`
  - EN : All possible outcomes: every marble.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `\frac{5}{10} = \frac{1}{2}`
  - EN : Divide and simplify.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`\frac{5}{3 + 2} = 1`~~
  - EN : Dividing by the other outcomes only: 5 ÷ (3 + 2).
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `\frac{5}{10} = \frac{1}{2}`
  - EN : Divide by all the outcomes, including the favorable ones.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

### `probability_basic_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : A die is rolled. What is the probability of getting a number greater than 4?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **1/3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `probability_basic_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A drawer has 4 black, 6 white and 2 gray socks. What is the probability of picking a gray sock?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **1/6**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `probability_basic_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : What is the median of 7, 3, 9, 4 and 12?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **7**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `probability_basic_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A card is drawn from a standard 52-card deck. What is the probability that it is a heart?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **1/4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `probability_basic_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : What is the range of 15, 22, 8, 30 and 19?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **22**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_a_mk_15` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A bag has 5 red chips and 7 blue chips. What is the probability of drawing a red chip?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **5/12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

### `asvab_mock_b_mk_15` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the median of 12, 5, 8, 15, 10 and 7?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **9**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

