# Fiche de relecture — 68 · `system_substitution` — Systèmes simples par substitution

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 6 (brouillons : 6, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept system_substitution
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept system_substitution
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept system_substitution --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept system_substitution --consent
```

## Contenu à relire

### 68 · `system_substitution` — Systèmes simples par substitution

- EN : Simple systems by substitution · ES : Sistemas sencillos por sustitución
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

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

#### `system_substitution_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : y = 3x and x + y = 24. Replace y in the second equation. Solve 4x = 24.
- FR : y = 3x et x + y = 24. Remplace y dans la deuxième équation. Résous 4x = 24.
- ES : y = 3x y x + y = 24. Sustituye y en la segunda ecuación. Resuelve 4x = 24.
- Réponse attendue : **x = 6**
  - Étape s1 : ÷ 4 → 6
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `system_substitution_001` · PRACTICE · STEP_SOLVER · brouillon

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

#### `system_substitution_002` · PRACTICE · STEP_SOLVER · brouillon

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

#### `system_substitution_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : y = 4x and x + y = 35. Replace y in the second equation. Solve 5x = 35.
- FR : y = 4x et x + y = 35. Remplace y dans la deuxième équation. Résous 5x = 35.
- ES : y = 4x y x + y = 35. Sustituye y en la segunda ecuación. Resuelve 5x = 35.
- Réponse attendue : **x = 7**
  - Étape s1 : ÷ 5 → 7
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `system_substitution_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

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

#### `asvab_mock_a_mk_08` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : x + y = 10 and y = 2x + 1. What is x?
- FR : x + y = 10 et y = 2x + 1. Que vaut x ?
- ES : — (repli anglais)
- Réponse attendue : **3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

