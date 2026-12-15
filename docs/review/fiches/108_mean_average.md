# Fiche de relecture — 108 · `mean_average` — Moyenne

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept mean_average
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept mean_average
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept mean_average --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept mean_average --consent
```

## Contenu à relire

### 108 · `mean_average` — Moyenne

- EN : Mean (average) · ES : Media (promedio)
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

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

#### `mean_average_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : Find the mean of 12, 15, 20 and 13.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **15**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `mean_average_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A runner’s times are 9, 11, 10, 12 and 8 minutes. What is the mean time?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **10**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `mean_average_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Test scores are 70, 85 and 91. What must the 4th score be for a mean of 80?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **74**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `mean_average_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : The mean of 5 numbers is 18. Four of them are 15, 20, 17 and 22. What is the fifth number?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **16**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `mean_average_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : Daily sales were $120, $95, $140 and $105. What was the mean daily sale?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **115**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_ar_08` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Test scores are 88, 76 and 91. What score on the next test makes the mean 86?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **89**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_08` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : The mean of 6 numbers is 14. What is their sum?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **84**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

