# Fiche de relecture — 124 · `quadratics_basic` — Équations du second degré simples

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept quadratics_basic
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept quadratics_basic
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept quadratics_basic --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept quadratics_basic --consent
```

## Contenu à relire

### 124 · `quadratics_basic` — Équations du second degré simples

- EN : Simple quadratic equations · ES : Ecuaciones cuadráticas sencillas
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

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

#### `quadratics_basic_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : x² = 49 and x is positive. What is x?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **7**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `quadratics_basic_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Solve (x − 6)(x + 2) = 0. What is the positive solution?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **6**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `quadratics_basic_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : x² + 7x + 10 = 0. What is the sum of its two solutions?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **−7**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `quadratics_basic_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : x² − x − 12 = 0. What is the positive solution?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `quadratics_basic_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : Evaluate x² − 3x + 2 for x = −2.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_mk_10` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : x² − 9x + 20 = 0. What is the greater solution?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **5**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_mk_10` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : x² = 64 and x is negative. What is x?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **−8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-11 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

