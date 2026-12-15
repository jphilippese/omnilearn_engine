# Fiche de relecture — 134 · `volume_solids` — Volume des solides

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept volume_solids
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept volume_solids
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept volume_solids --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept volume_solids --consent
```

## Contenu à relire

### 134 · `volume_solids` — Volume des solides

- EN : Volume of solids · ES : Volumen de sólidos
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : Box: V = length × width × height. Cube: V = s³. Cylinder: V = πr²h. If every length is multiplied by k, the volume is multiplied by k³.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Analogie
  - EN : Volume counts the unit cubes that fill the solid.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Exemple
  - EN : A cylinder has a radius of 3 in and a height of 10 in. Find its volume.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 1 : `V = \pi \times 3^2 \times 10`
  - EN : Use V = πr²h.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 2 : `V = 90\pi`
  - EN : 3² × 10 = 90.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Étape 3 : `90\pi \approx 282.7 \text{ in}^3`
  - EN : Approximate if needed.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Piège : ~~`\text{edges} \times 2 \Rightarrow V \times 2`~~
  - EN : Doubling every edge doubles the volume.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- Correction : `\text{edges} \times 2 \Rightarrow V \times 2^3 = V \times 8`
  - EN : Each of the three dimensions doubles: 2 × 2 × 2 = 8.
  - FR : — (repli anglais)
  - ES : — (repli anglais)
- [ ] Leçon approuvée

#### `volume_solids_pre` · PRE_TEST · NUMERIC_RESPONSE · brouillon

- EN : A box is 6 in long, 4 in wide and 5 in high. What is its volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **120**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `volume_solids_001` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A cube has edges of 7 cm. What is its volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **343**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `volume_solids_002` · PRACTICE · NUMERIC_RESPONSE · brouillon

- EN : A cylinder has a radius of 2 m and a height of 5 m. What is its volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **20*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `volume_solids_post` · POST_TEST · NUMERIC_RESPONSE · brouillon

- EN : A box has a volume of 40 ft³. Each of its edges is doubled. What is the new volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **320**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `volume_solids_j7` · J_PLUS_7 · NUMERIC_RESPONSE · brouillon

- EN : A fish tank is 30 in long, 12 in wide and 15 in high. What is its volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **5400**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_a_mk_14` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A cylinder has a radius of 3 ft and a height of 7 ft. What is its volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **63*pi**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_mk_14` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A cube has a volume of 27 in³. Each edge is doubled. What is the new volume?
- FR : — (repli anglais)
- ES : — (repli anglais)
- Réponse attendue : **216**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-16 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

