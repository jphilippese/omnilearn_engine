# Fiche de relecture — 100 · `ar_multistep` — Problèmes à plusieurs étapes

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 9 (brouillons : 9, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept ar_multistep
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept ar_multistep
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept ar_multistep --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept ar_multistep --consent
```

## Contenu à relire

### 100 · `ar_multistep` — Problèmes à plusieurs étapes

- EN : Multi-step word problems · ES : Problemas de varios pasos
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : Break a word problem into steps: decide what each step needs, compute it, and carry the result to the next step. When you divide, decide what the remainder means in the story.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Like a recipe: each step uses what the previous step made.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A school orders 7 boxes of 24 pencils and hands out 150 pencils. How many pencils are left?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `7 \times 24 = 168`
  - EN : Find the total number of pencils.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `168 - 150 = 18`
  - EN : Subtract the pencils handed out.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `18`
  - EN : 18 pencils are left.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`50 \div 12 \approx 4 \text{ vans}`~~
  - EN : 50 people ride in vans that hold 12 each: 50 ÷ 12 ≈ 4, so 4 vans.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `50 \div 12 = 4 \text{ R } 2 \Rightarrow 5 \text{ vans}`
  - EN : 4 vans leave 2 people behind: you must round up to 5 vans.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

#### `ar_multistep_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : A bus holds 40 riders. How many buses are needed to carry 130 riders?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `ar_multistep_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A store has 480 cans. It sells 135 cans on Monday and 158 cans on Tuesday. How many cans are left?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **187**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `ar_multistep_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Ribbon comes in 75-inch rolls. Each bow needs 8 inches. How many complete bows can you make from one roll?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **9**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `ar_multistep_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A teacher buys 6 packs of 18 markers, then gives each of 25 students 4 markers. How many markers are left?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `ar_multistep_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : Tickets cost $9 each. A club has $250. How many tickets can it buy?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **27**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_ar_01` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A warehouse has 1,250 boxes. A truck carries 48 boxes. How many trucks are needed to move all the boxes?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **27**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_ar_15` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Pat earns $15 an hour for 40 hours and $22.50 an hour for 6 extra hours. What is Pat’s total pay?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **735**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_01` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A hall must seat 275 guests at tables of 8. How many tables are needed?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **35**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_15` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Pens cost $0.85 each. Jamie buys 12 pens and pays with a $20 bill. How much change does Jamie get?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **49/5**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-01 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

