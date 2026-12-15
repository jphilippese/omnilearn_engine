# Fiche de relecture — 132 · `circles` — Cercle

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept circles
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept circles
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept circles --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept circles --consent
```

## Contenu à relire

### 132 · `circles` — Cercle

- EN : Circles · ES : Círculos
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : Diameter = 2 × radius. Circumference C = 2πr = πd; area A = πr². Read carefully whether the problem gives the radius or the diameter.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : The radius is one spoke of a wheel; the diameter is two spokes in a line.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A circle has a diameter of 10 cm. Find its area.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `r = 10 \div 2 = 5`
  - EN : Find the radius: half the diameter.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `A = \pi \times 5^2`
  - EN : Use A = πr².
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `A = 25\pi \approx 78.5 \text{ cm}^2`
  - EN : Leave the answer in terms of π.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`A = \pi \times 10^2 = 100\pi`~~
  - EN : Using the diameter in A = πr².
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `A = \pi \times 5^2 = 25\pi`
  - EN : Halve the diameter first.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

#### `circles_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : A circle has a radius of 4 in. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **16*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `circles_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A circle has a diameter of 14 ft. What is its circumference?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **14*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `circles_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A circle has a diameter of 12 m. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **36*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `circles_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A circle has a radius of 9 cm. What is its circumference?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **18*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `circles_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : A circular rug has a circumference of 20π ft. What is its radius?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **10**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_mk_13` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A circle has a diameter of 20 in. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **100*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_mk_13` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A circle has a radius of 5 m. What is its circumference?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **10*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-15 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

