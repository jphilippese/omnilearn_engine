# Fiche de relecture — 128 · `perimeter_area` — Périmètre et aire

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept perimeter_area
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept perimeter_area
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept perimeter_area --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept perimeter_area --consent
```

## Contenu à relire

### 128 · `perimeter_area` — Périmètre et aire

- EN : Perimeter and area · ES : Perímetro y área
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : Perimeter is the distance around a shape (add the sides). Area is the space inside: rectangle = length × width, triangle = ½ × base × height, trapezoid = ½ × (b₁ + b₂) × height.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Perimeter is the fence; area is the grass.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A rectangular yard is 30 ft by 18 ft. How much fencing goes around it, and how much sod covers it?
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `P = 2(30 + 18) = 96 \text{ ft}`
  - EN : Perimeter: add all four sides.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `A = 30 \times 18 = 540 \text{ ft}^2`
  - EN : Area: length × width.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `96 \text{ ft},\ 540 \text{ ft}^2`
  - EN : Fencing is a perimeter; sod is an area.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`\text{fence} = 30 \times 18`~~
  - EN : Multiplying the sides to find the length of a fence.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `\text{fence} = 2(30 + 18)`
  - EN : A fence goes around: add the sides.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

#### `perimeter_area_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : A rectangle is 12 ft long and 7 ft wide. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **84**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-14 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `perimeter_area_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A garden is 25 ft by 16 ft. How many feet of fence go around it?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **82**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-14 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `perimeter_area_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A triangle has a base of 10 in and a height of 7 in. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **35**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-14 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `perimeter_area_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A floor is 15 ft by 12 ft. Tiles are 1 ft by 1 ft, and a box holds 20 tiles. How many boxes are needed?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **9**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-14 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `perimeter_area_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : A trapezoid has bases of 8 m and 12 m and a height of 5 m. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **50**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-14 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_ar_12` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A room is 14 ft by 11 ft. Carpet costs $3 per square foot. What does it cost to carpet the room?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **462**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-12 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_12` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A square has a perimeter of 36 ft. What is its area?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **81**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-12 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

