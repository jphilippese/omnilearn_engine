# Fiche de relecture — 114 · `integers_order_ops` — Entiers relatifs et priorités des opérations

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept integers_order_ops
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept integers_order_ops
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept integers_order_ops --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept integers_order_ops --consent
```

## Contenu à relire

### 114 · `integers_order_ops` — Entiers relatifs et priorités des opérations

- EN : Integers and order of operations · ES : Enteros y orden de las operaciones
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : Order of operations: parentheses, exponents, multiplication and division (left to right), then addition and subtraction (left to right). In −3², the exponent comes first: −3² = −9, but (−3)² = 9.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Grammar for math: the expression can mean only one thing.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Evaluate 8 − 2 × (5 − 9).
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `8 - 2 \times (-4)`
  - EN : Parentheses first: 5 − 9 = −4.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `8 - (-8)`
  - EN : Multiply: 2 × (−4) = −8.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `8 + 8 = 16`
  - EN : Subtracting −8 means adding 8.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`-3^2 = 9`~~
  - EN : Reading −3² as (−3)².
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `-3^2 = -(3^2) = -9`
  - EN : The exponent applies to 3 only; the minus sign comes after.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

#### `integers_order_ops_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : Evaluate 6 + 4 × 3.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **18**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `integers_order_ops_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Evaluate −4² + 10.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **−6**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `integers_order_ops_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : Evaluate 20 − 3 × (2 − 7).
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **35**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `integers_order_ops_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : Evaluate (−5) × (−4) − 3 × 6.
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **2**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `integers_order_ops_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : Evaluate (−2)³ + 3².
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **1**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_mk_01` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Evaluate 18 − 4 × 3 + 2².
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **10**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_mk_01` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Evaluate (−6) − (−9) + 3 × (−2).
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **−3**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-02 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

