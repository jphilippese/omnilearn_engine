# Fiche de relecture — 116 · `exponent_rules` — Règles des puissances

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept exponent_rules
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept exponent_rules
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept exponent_rules --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept exponent_rules --consent
```

## Contenu à relire

### 116 · `exponent_rules` — Règles des puissances

- EN : Exponent rules · ES : Reglas de los exponentes
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : With the same base: multiplying adds the exponents, dividing subtracts them, and a power of a power multiplies them. a⁰ = 1 and a⁻ⁿ = 1/aⁿ.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : An exponent counts how many times the base appears in a product.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : Simplify 2³ × 2⁴ and find its value.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `2^3 \times 2^4 = 2^{3+4}`
  - EN : Same base: add the exponents.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `2^7`
  - EN : 3 + 4 = 7.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `2^7 = 128`
  - EN : Find the value.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`2^3 \times 2^4 = 2^{12}`~~
  - EN : Multiplying the exponents: 2³ × 2⁴ = 2¹².
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `2^3 \times 2^4 = 2^{7}`
  - EN : Count the factors: three 2s times four 2s is seven 2s.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

#### `exponent_rules_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : x³ · x⁵ = xⁿ. What is n?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `exponent_rules_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : What is the value of 3² × 3³?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **243**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `exponent_rules_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : What is the value of 5⁶ ÷ 5⁴?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **25**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `exponent_rules_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the value of (2³)²?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **64**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `exponent_rules_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : What is the value of 4⁻²?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **1/16**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_mk_02` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : a⁴ · a⁵ = aⁿ. What is n?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **9**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_mk_02` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : What is the value of 2⁵ ÷ 2²?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

