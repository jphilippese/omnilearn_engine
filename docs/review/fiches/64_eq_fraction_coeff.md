# Fiche de relecture — 64 · `eq_fraction_coeff` — Équations à coefficients fractionnaires

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 5 (brouillons : 5, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- Servi en release dès l'étape 1.

## Étape 1 — Relecture par Philippe (`founder_checked`)

- [ ] Consignes relues en EN et en FR (ES si présent)
- [ ] Réponses attendues recalculées à la main
- [ ] Erreurs types plausibles et bien rattachées
- [ ] Micro-leçon : idée clé, exemple résolu, piège
- [ ] Niveau adapté à la tranche MIDDLE_11_14
- Corrections à faire : 
- Relu par : ____________ le : ____________

Puis, par Philippe uniquement :

```sh
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept eq_fraction_coeff
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept eq_fraction_coeff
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept eq_fraction_coeff --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept eq_fraction_coeff --consent
```

## Contenu à relire

### 64 · `eq_fraction_coeff` — Équations à coefficients fractionnaires

- EN : Equations with fractional coefficients · ES : Ecuaciones con coeficientes fraccionarios
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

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

#### `eq_fraction_coeff_pre` · PRE_TEST · STEP_SOLVER · brouillon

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

#### `eq_fraction_coeff_001` · PRACTICE · STEP_SOLVER · brouillon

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

#### `eq_fraction_coeff_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : 3/4 of a class, that is 9 students, walk to school. How many students n in the class? Solve (3/4)n = 9.
- FR : Les 3/4 d'une classe, soit 9 élèves, viennent à pied. Combien d'élèves n dans la classe ? Résous (3/4)n = 9.
- ES : Los 3/4 de una clase, es decir 9 alumnos, van a pie. ¿Cuántos alumnos n hay en la clase? Resuelve (3/4)n = 9.
- Réponse attendue : **n = 12**
  - Étape s1 : × 4/3 → 12
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_fraction_coeff_post` · POST_TEST · STEP_SOLVER · brouillon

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

#### `eq_fraction_coeff_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve (2/5)x = 6.
- FR : Résous (2/5)x = 6.
- ES : Resuelve (2/5)x = 6.
- Réponse attendue : **x = 15**
  - Étape s1 : × 5/2 → 15
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

