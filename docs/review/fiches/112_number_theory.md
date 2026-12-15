# Fiche de relecture — 112 · `number_theory` — Diviseurs, multiples et nombres premiers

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept number_theory
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept number_theory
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept number_theory --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept number_theory --consent
```

## Contenu à relire

### 112 · `number_theory` — Diviseurs, multiples et nombres premiers

- EN : Factors, multiples and primes · ES : Divisores, múltiplos y números primos
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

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

#### `number_theory_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the greatest common factor of 24 and 36?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `number_theory_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : What is the least common multiple of 6 and 8?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **24**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `number_theory_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Buses leave every 15 minutes and trains every 20 minutes. Both just left. In how many minutes will they leave together again?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **60**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `number_theory_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the greatest common factor of 42 and 56?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **14**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `number_theory_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : How many prime numbers are there between 10 and 30?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **6**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_mk_06` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the least common multiple of 9 and 12?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **36**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_mk_06` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the greatest common factor of 48 and 60?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

