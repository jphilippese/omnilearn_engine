# Fiche de relecture — 104 · `simple_interest` — Intérêts simples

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept simple_interest
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept simple_interest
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept simple_interest --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept simple_interest --consent
```

## Contenu à relire

### 104 · `simple_interest` — Intérêts simples

- EN : Simple interest · ES : Interés simple
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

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

#### `simple_interest_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : $1,500 earns 4% simple interest per year. How much interest does it earn in 2 years?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **120**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `simple_interest_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : $800 is borrowed at 5% simple interest per year for 3 years. How much interest is owed?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **120**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `simple_interest_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : $1,200 is saved at 6% simple interest per year for 9 months. How much interest does it earn?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **54**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `simple_interest_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : $3,000 earns 2.5% simple interest per year for 4 years. How much interest does it earn?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **300**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `simple_interest_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : $600 earns $54 of simple interest in 3 years. What is the yearly interest rate, in percent?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_ar_04` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : $2,400 earns 5% simple interest per year. How much interest does it earn in 18 months?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **180**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_04` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : $5,000 is saved at 3.5% simple interest per year for 2 years. How much interest does it earn?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **350**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

