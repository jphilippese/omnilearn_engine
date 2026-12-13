# Fiche de relecture — 25 · `frac_simplify` — Simplifier une fraction

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 6 (brouillons : 6, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- Servi en release dès l'étape 1.

## Étape 1 — Relecture par Philippe (`founder_checked`)

- [ ] Consignes relues en EN et en FR (ES si présent)
- [ ] Réponses attendues recalculées à la main
- [ ] Erreurs types plausibles et bien rattachées
- [ ] Micro-leçon : idée clé, exemple résolu, piège
- [ ] Niveau adapté à la tranche PRIMARY_6_10
- Corrections à faire : 
- Relu par : ____________ le : ____________

Puis, par Philippe uniquement :

```sh
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_simplify
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept frac_simplify
```

## Étape 2 — Relecture par un enseignant (`expert_reviewed`)

- Nom : ____________ · Matière : ____________
- [ ] Accepte que son nom apparaisse comme relecteur (obligatoire : `--consent`)
- [ ] Contenu exact et conforme au programme
- [ ] Vocabulaire et notations d'usage en classe
- [ ] Erreurs types réalistes
- Remarques : 
- Date : ____________

Puis, par Philippe uniquement, avec l'accord écrit de l'enseignant :

```sh
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_simplify --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept frac_simplify --consent
```

## Contenu à relire

### 25 · `frac_simplify` — Simplifier une fraction

- EN : Simplifying fractions · ES : Simplificar fracciones
- Tranche : PRIMARY_6_10

#### Micro-leçon · brouillon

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

#### `frac_simplify_pre` · PRE_TEST · FRACTION_MODEL · brouillon

- EN : Simplify 2/4: show the same amount with only 2 equal parts.
- FR : Simplifie 2/4 : montre la même quantité avec seulement 2 parts égales.
- ES : Simplifica 2/4: muestra la misma cantidad con solo 2 partes iguales.
- Réponse attendue : **1/2**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_simplify_001` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Simplify 4/8: show the same amount with only 2 equal parts.
- FR : Simplifie 4/8 : montre la même quantité avec seulement 2 parts égales.
- ES : Simplifica 4/8: muestra la misma cantidad con solo 2 partes iguales.
- Réponse attendue : **1/2**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_simplify_002` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Simplify 6/9: show the same amount with only 3 equal parts.
- FR : Simplifie 6/9 : montre la même quantité avec seulement 3 parts égales.
- ES : Simplifica 6/9: muestra la misma cantidad con solo 3 partes iguales.
- Réponse attendue : **2/3**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_simplify_003` · PRACTICE · FRACTION_MODEL · brouillon

- EN : Simplify 9/12: show the same amount with only 4 equal parts.
- FR : Simplifie 9/12 : montre la même quantité avec seulement 4 parts égales.
- ES : Simplifica 9/12: muestra la misma cantidad con solo 4 partes iguales.
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_simplify_post` · POST_TEST · FRACTION_MODEL · brouillon

- EN : Simplify 10/12: show the same amount with only 6 equal parts.
- FR : Simplifie 10/12 : montre la même quantité avec seulement 6 parts égales.
- ES : Simplifica 10/12: muestra la misma cantidad con solo 6 partes iguales.
- Réponse attendue : **5/6**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `frac_simplify_j7` · J_PLUS_7 · FRACTION_MODEL · brouillon

- EN : Simplify 6/8: show the same amount with only 4 equal parts.
- FR : Simplifie 6/8 : montre la même quantité avec seulement 4 parts égales.
- ES : Simplifica 6/8: muestra la misma cantidad con solo 4 partes iguales.
- Réponse attendue : **3/4**
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

