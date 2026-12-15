# Fiche de relecture — 106 · `work_rate` — Travail combiné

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept work_rate
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept work_rate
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept work_rate --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept work_rate --consent
```

## Contenu à relire

### 106 · `work_rate` — Travail combiné

- EN : Working together · ES : Trabajo conjunto
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : Add rates, not times. If one worker needs a hours, they do 1/a of the job each hour. Together they do 1/a + 1/b of the job per hour; the time is 1 divided by that sum.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Two hoses filling one pool: their flows add up.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Ana paints a fence in 6 hours and Ben in 3 hours. How long do they take together?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `\frac{1}{6} + \frac{1}{3} = \frac{1}{2}`
  - EN : Add their rates (part of the fence per hour).
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `\text{rate} = \frac{1}{2}`
  - EN : Together they paint half the fence each hour.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `t = 2`
  - EN : Time = 1 ÷ rate = 2 hours.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`\frac{6 + 3}{2} = 4.5`~~
  - EN : Averaging the times: (6 + 3) ÷ 2 = 4.5 hours.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `\frac{1}{\frac{1}{6} + \frac{1}{3}} = 2`
  - EN : Working together must be faster than the faster worker alone: add the rates.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

#### `work_rate_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : One pump empties a tank in 4 hours, another in 12 hours. Working together, how many hours do they take?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `work_rate_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Maria can mow a lawn in 3 hours and her brother in 6 hours. How many hours do they take together?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **2**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `work_rate_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Printer A prints a job in 10 minutes and printer B in 15 minutes. How many minutes do they take together?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **6**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `work_rate_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : One crew builds a wall in 8 days, another crew in 24 days. How many days do they take together?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **6**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `work_rate_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : A faucet fills a tub in 12 minutes and a second faucet in 6 minutes. How many minutes do both faucets take together?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_ar_07` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : One crew loads a ship in 6 hours and a second crew in 12 hours. How many hours do they take together?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_07` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Pipe A fills a tank in 3 hours and pipe B in 6 hours. How many hours do they take together?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **2**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-08 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

