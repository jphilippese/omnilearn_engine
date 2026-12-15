# Fiche de relecture — 130 · `pythagorean` — Théorème de Pythagore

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept pythagorean
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept pythagorean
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept pythagorean --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept pythagorean --consent
```

## Contenu à relire

### 130 · `pythagorean` — Théorème de Pythagore

- EN : The Pythagorean theorem · ES : Teorema de Pitágoras
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : In a right triangle with legs a and b and hypotenuse c: a² + b² = c². The hypotenuse is the longest side, opposite the right angle.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : The squares built on the two legs together fill the square built on the hypotenuse.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A ladder reaches 12 ft up a wall; its foot is 5 ft from the wall. How long is the ladder?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `5^2 + 12^2 = c^2`
  - EN : Write a² + b² = c².
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `25 + 144 = 169`
  - EN : Square and add.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `c = \sqrt{169} = 13`
  - EN : Take the square root.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`5 + 12 = 17`~~
  - EN : Adding the legs: 5 + 12 = 17.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `\sqrt{5^2 + 12^2} = 13`
  - EN : Square the legs, add, then take the square root.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

#### `pythagorean_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : A right triangle has legs of 6 ft and 8 ft. How long is the hypotenuse?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **10**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `pythagorean_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A right triangle has a hypotenuse of 13 m and a leg of 5 m. How long is the other leg?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **12**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `pythagorean_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A right triangle has legs of 2 and 3. How long is the hypotenuse?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **sqrt(13)**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `pythagorean_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A TV screen is 24 in wide and 18 in tall. How long is its diagonal?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **30**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `pythagorean_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : A right triangle has two legs of 4 cm. How long is the hypotenuse?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **4*sqrt(2)**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_mk_12` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A right triangle has legs of 9 and 12. How long is the hypotenuse?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **15**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_mk_12` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A 10-ft ladder leans against a wall with its foot 6 ft from the wall. How high up the wall does it reach?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **8**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-13 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

