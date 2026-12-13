# Fiche de relecture — 93 · `balancing_more` — Équilibrer combustions et décompositions

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 5 (brouillons : 5, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- **Chimie (TP.4)** : servie en release seulement après la relecture d'un enseignant de sciences (étape 2). L'étape 1 seule ne suffit pas.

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept balancing_more
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept balancing_more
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept balancing_more --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept balancing_more --consent
```

## Contenu à relire

### 93 · `balancing_more` — Équilibrer combustions et décompositions

- EN : Balancing combustions and decompositions · ES : Ajustar combustiones y descomposiciones
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

#### Micro-leçon · brouillon

- Idée clé
  - EN : For a combustion, balance carbon first, then hydrogen, and oxygen last because O₂ stands alone. If you get a half, multiply everything by 2.
  - FR : Pour une combustion, équilibre d'abord le carbone, puis l'hydrogène, et l'oxygène en dernier car O₂ est seul. Si tu obtiens une moitié, multiplie tout par 2.
  - ES : En una combustión, ajusta primero el carbono, luego el hidrógeno y el oxígeno al final, porque el O₂ va solo. Si sale una mitad, multiplica todo por 2.
- Analogie
  - EN : Like a puzzle: start with the pieces that fit in only one place.
  - FR : Comme un puzzle : commence par les pièces qui ne vont qu'à un seul endroit.
  - ES : Como un rompecabezas: empieza por las piezas que solo encajan en un sitio.
- Exemple
  - EN : Balance C₂H₆ + O₂ → CO₂ + H₂O.
  - FR : Équilibre C₂H₆ + O₂ → CO₂ + H₂O.
  - ES : Ajusta C₂H₆ + O₂ → CO₂ + H₂O.
- Étape 1 : `\text{C}_2\text{H}_6 + \text{O}_2 \rightarrow 2\,\text{CO}_2 + \text{H}_2\text{O}`
  - EN : Carbon: 2 on the left, so 2 CO₂.
  - FR : Carbone : 2 à gauche, donc 2 CO₂.
  - ES : Carbono: 2 a la izquierda, así que 2 CO₂.
- Étape 2 : `\text{C}_2\text{H}_6 + \text{O}_2 \rightarrow 2\,\text{CO}_2 + 3\,\text{H}_2\text{O}`
  - EN : Hydrogen: 6 on the left, so 3 H₂O.
  - FR : Hydrogène : 6 à gauche, donc 3 H₂O.
  - ES : Hidrógeno: 6 a la izquierda, así que 3 H₂O.
- Étape 3 : `\text{C}_2\text{H}_6 + \frac{7}{2}\,\text{O}_2 \rightarrow 2\,\text{CO}_2 + 3\,\text{H}_2\text{O}`
  - EN : Oxygen on the right: 4 + 3 = 7 atoms, so 7/2 O₂. A half!
  - FR : Oxygène à droite : 4 + 3 = 7 atomes, donc 7/2 O₂. Une moitié !
  - ES : Oxígeno a la derecha: 4 + 3 = 7 átomos, así que 7/2 O₂. ¡Una mitad!
- Étape 4 : `2\,\text{C}_2\text{H}_6 + 7\,\text{O}_2 \rightarrow 4\,\text{CO}_2 + 6\,\text{H}_2\text{O}`
  - EN : Multiply everything by 2 to get whole numbers.
  - FR : Multiplie tout par 2 pour obtenir des nombres entiers.
  - ES : Multiplica todo por 2 para obtener números enteros.
- Piège : ~~`\text{C}_2\text{H}_6 + \frac{7}{2}\,\text{O}_2 \rightarrow 2\,\text{CO}_2 + 3\,\text{H}_2\text{O}`~~
  - EN : Leaving a fraction as a coefficient.
  - FR : Laisser une fraction comme coefficient.
  - ES : Dejar una fracción como coeficiente.
- Correction : `2\,\text{C}_2\text{H}_6 + 7\,\text{O}_2 \rightarrow 4\,\text{CO}_2 + 6\,\text{H}_2\text{O}`
  - EN : Coefficients must be the smallest whole numbers: multiply everything to remove the half.
  - FR : Les coefficients doivent être les plus petits nombres entiers : multiplie tout pour faire disparaître la moitié.
  - ES : Los coeficientes deben ser los enteros más pequeños: multiplica todo para quitar la mitad.
- [ ] Leçon approuvée

#### `balancing_more_pre` · PRE_TEST · DYNAMIC_BALANCER · brouillon

- EN : Balance: C2H6 + O2 → CO2 + H2O
- FR : Équilibre : C2H6 + O2 → CO2 + H2O
- ES : Ajusta: C2H6 + O2 → CO2 + H2O
- Réponse attendue : **2 C2H6 + 7 O2 → 4 CO2 + 6 H2O**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `balancing_more_001` · PRACTICE · DYNAMIC_BALANCER · brouillon

- EN : Balance: Al + O2 → Al2O3
- FR : Équilibre : Al + O2 → Al2O3
- ES : Ajusta: Al + O2 → Al2O3
- Réponse attendue : **4 Al + 3 O2 → 2 Al2O3**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `balancing_more_002` · PRACTICE · DYNAMIC_BALANCER · brouillon

- EN : Balance: Na + Cl2 → NaCl
- FR : Équilibre : Na + Cl2 → NaCl
- ES : Ajusta: Na + Cl2 → NaCl
- Réponse attendue : **2 Na + Cl2 → 2 NaCl**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `balancing_more_post` · POST_TEST · DYNAMIC_BALANCER · brouillon

- EN : Balance: C2H6O + O2 → CO2 + H2O
- FR : Équilibre : C2H6O + O2 → CO2 + H2O
- ES : Ajusta: C2H6O + O2 → CO2 + H2O
- Réponse attendue : **C2H6O + 3 O2 → 2 CO2 + 3 H2O**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `balancing_more_j7` · J_PLUS_7 · DYNAMIC_BALANCER · brouillon

- EN : Balance: KClO3 → KCl + O2
- FR : Équilibre : KClO3 → KCl + O2
- ES : Ajusta: KClO3 → KCl + O2
- Réponse attendue : **2 KClO3 → 2 KCl + 3 O2**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

