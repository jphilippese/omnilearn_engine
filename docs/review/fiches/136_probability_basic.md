# Fiche de relecture — 136 · `probability_basic` — Probabilités et statistiques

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept probability_basic
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept probability_basic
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept probability_basic --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept probability_basic --consent
```

## Contenu à relire

### 136 · `probability_basic` — Probabilités et statistiques

- EN : Probability and statistics · ES : Probabilidad y estadística
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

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

#### `probability_basic_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : A die is rolled. What is the probability of getting a number greater than 4?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **1/3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `probability_basic_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A drawer has 4 black, 6 white and 2 gray socks. What is the probability of picking a gray sock?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **1/6**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `probability_basic_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : What is the median of 7, 3, 9, 4 and 12?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **7**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `probability_basic_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A card is drawn from a standard 52-card deck. What is the probability that it is a heart?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **1/4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `probability_basic_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : What is the range of 15, 22, 8, 30 and 19?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **22**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_mk_15` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A bag has 5 red chips and 7 blue chips. What is the probability of drawing a red chip?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **5/12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_mk_15` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the median of 12, 5, 8, 15, 10 and 7?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **9**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-17 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

