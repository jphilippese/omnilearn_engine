# Fiche de relecture — 122 · `linear_inequalities` — Inéquations du premier degré

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 7 (brouillons : 7, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- Servi en release dès l'étape 1.

## Étape 1 — Relecture par Philippe (`founder_checked`)

- [ ] Consignes relues en EN et en FR (ES si présent)
- [ ] Réponses attendues recalculées à la main
- [ ] Erreurs types plausibles et bien rattachées
- [ ] Micro-leçon : idée clé, exemple résolu, piège
- [ ] Niveau adapté à la tranche HIGH_15_18
- Corrections à faire : 
- Relu par : ____________ le : ____________

Puis, par Philippe uniquement :

```sh
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept linear_inequalities
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept linear_inequalities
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept linear_inequalities --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept linear_inequalities --consent
```

## Contenu à relire

### 122 · `linear_inequalities` — Inéquations du premier degré

- EN : Linear inequalities · ES : Desigualdades lineales
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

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

#### `linear_inequalities_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve 2x + 3 < 11.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **x < 4**
  - Étape s1 : − 3 → 8
  - Étape s2 : ÷ 2 → 4
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `linear_inequalities_001` · PRACTICE · STEP_SOLVER · brouillon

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

#### `linear_inequalities_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve 4x − 7 > 9.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **x > 4**
  - Étape s1 : + 7 → 16
  - Étape s2 : ÷ 4 → 4
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `linear_inequalities_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : Solve −5x − 2 ≤ 18.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **x ≥ −4**
  - Étape s1 : + 2 → 20
  - Étape s2 : ÷ (−5) → −4
- Erreur type `MC_INEQUALITY_NO_FLIP` : Multiplies or divides an inequality by a negative number without reversing the sign.
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `linear_inequalities_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve −x + 6 < 2.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **x > 4**
  - Étape s1 : − 6 → −4
  - Étape s2 : ÷ (−1) → 4
- Erreur type `MC_INEQUALITY_NO_FLIP` : Multiplies or divides an inequality by a negative number without reversing the sign.
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_mk_05` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : −3x + 2 > 11. What is the greatest integer x that makes this true?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **−4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_mk_05` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : 2x − 5 ≤ 9. What is the greatest value of x?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **7**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

