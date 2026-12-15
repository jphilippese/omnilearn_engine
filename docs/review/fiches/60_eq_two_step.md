# Fiche de relecture — 60 · `eq_two_step` — Équations à deux étapes

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 8 (brouillons : 8, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept eq_two_step
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept eq_two_step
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept eq_two_step --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept eq_two_step --consent
```

## Contenu à relire

### 60 · `eq_two_step` — Équations à deux étapes

- EN : Two-step equations · ES : Ecuaciones de dos pasos
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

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

#### `eq_two_step_place` · PLACEMENT · STEP_SOLVER · brouillon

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

#### `eq_two_step_pre` · PRE_TEST · STEP_SOLVER · brouillon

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

#### `eq_two_step_001` · PRACTICE · STEP_SOLVER · brouillon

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

#### `eq_two_step_002` · PRACTICE · STEP_SOLVER · brouillon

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

#### `eq_two_step_003` · PRACTICE · STEP_SOLVER · brouillon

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

#### `eq_two_step_post` · POST_TEST · STEP_SOLVER · brouillon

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

#### `eq_two_step_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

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

#### `asvab_mock_a_mk_04` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Solve 5x − 7 = 18. What is x?
- FR : Résous 5x − 7 = 18. Que vaut x ?
- ES : — (repli anglais)
- Réponse attendue : **5**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-07 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

