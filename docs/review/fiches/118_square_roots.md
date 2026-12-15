# Fiche de relecture — 118 · `square_roots` — Racines carrées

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept square_roots
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept square_roots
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept square_roots --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept square_roots --consent
```

## Contenu à relire

### 118 · `square_roots` — Racines carrées

- EN : Square roots · ES : Raíces cuadradas
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : √n is the number that, multiplied by itself, gives n: √49 = 7 because 7 × 7 = 49. To simplify, take out perfect squares: √(a²b) = a√b.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : The side of a square whose area is n.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Simplify √72.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `\sqrt{72} = \sqrt{36 \times 2}`
  - EN : Find the largest perfect-square factor: 72 = 36 × 2.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `\sqrt{36}\sqrt{2} = 6\sqrt{2}`
  - EN : Take the square root of 36.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `(6\sqrt{2})^2 = 36 \times 2 = 72`
  - EN : Check by squaring.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`\sqrt{64} = 32`~~
  - EN : Halving: √64 = 32.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `\sqrt{64} = 8`
  - EN : Check by squaring: 8 × 8 = 64, so √64 = 8.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

#### `square_roots_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is √144?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `square_roots_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Simplify √50.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **5*sqrt(2)**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `square_roots_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : √70 lies between two consecutive whole numbers. What is the smaller one?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `square_roots_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : Simplify √48.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **4*sqrt(3)**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `square_roots_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : What is √81 + √16?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **13**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_mk_03` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is √196?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **14**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_mk_03` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Simplify √75.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **5*sqrt(3)**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-05 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

