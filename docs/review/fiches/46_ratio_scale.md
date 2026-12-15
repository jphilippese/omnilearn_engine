# Fiche de relecture — 46 · `ratio_scale` — Échelles de cartes et de plans

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 6 (brouillons : 6, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- Servi en release dès l'étape 1.

## Étape 1 — Relecture par Philippe (`founder_checked`)

- [ ] Consignes relues en EN et en FR (ES si présent)
- [ ] Réponses attendues recalculées à la main
- [ ] Erreurs types plausibles et bien rattachées
- [ ] Micro-leçon : idée clé, exemple résolu, piège
- [ ] Niveau adapté à la tranche MIDDLE_11_14
- Corrections à faire : 
- Relu par : ____________ le : ____________

Puis, par Philippe uniquement :

```sh
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept ratio_scale
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept ratio_scale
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept ratio_scale --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept ratio_scale --consent
```

## Contenu à relire

### 46 · `ratio_scale` — Échelles de cartes et de plans

- EN : Scales on maps and plans · ES : Escalas de mapas y planos
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : A scale links a length on the map to the real length: multiply the map length by the scale ratio, and keep track of the units.
  - FR : Une échelle relie une longueur sur la carte à la longueur réelle : multiplie la longueur sur la carte par le rapport de l'échelle, en suivant les unités.
  - ES : Una escala relaciona una longitud del mapa con la longitud real: multiplica la longitud del mapa por la razón de la escala, vigilando las unidades.
- Analogie
  - EN : A toy car at scale 1 to 43 is 43 times smaller than the real car.
  - FR : Une petite voiture à l'échelle 1/43 est 43 fois plus petite que la vraie.
  - ES : Un coche de juguete a escala 1:43 es 43 veces más pequeño que el coche real.
- Exemple
  - EN : On a map, 1 cm represents 5 km. A river is 3.2 cm long on the map. How long is it really?
  - FR : Sur une carte, 1 cm représente 5 km. Une rivière mesure 3,2 cm sur la carte. Quelle est sa vraie longueur ?
  - ES : En un mapa, 1 cm representa 5 km. Un río mide 3,2 cm en el mapa. ¿Cuánto mide en realidad?
- Étape 1 : `\frac{5\text{ km}}{1\text{ cm}}`
  - EN : The scale as a ratio: 5 km for 1 cm.
  - FR : L'échelle en rapport : 5 km pour 1 cm.
  - ES : La escala como razón: 5 km por cada 1 cm.
- Étape 2 : `3.2\text{ cm} \times \frac{5\text{ km}}{1\text{ cm}}`
  - EN : Multiply the map length by this ratio: the centimetres cancel.
  - FR : Multiplie la longueur sur la carte par ce rapport : les centimètres se simplifient.
  - ES : Multiplica la longitud del mapa por esta razón: los centímetros se simplifican.
- Étape 3 : `= 16\text{ km}`
  - EN : 3.2 × 5 = 16: the river is 16 km long.
  - FR : 3,2 × 5 = 16 : la rivière mesure 16 km.
  - ES : 3,2 × 5 = 16: el río mide 16 km.
- Piège : ~~`3.2 \div 5 = 0.64\text{ km}`~~
  - EN : Dividing by the scale instead of multiplying.
  - FR : Diviser par l'échelle au lieu de multiplier.
  - ES : Dividir entre la escala en lugar de multiplicar.
- Correction : `3.2 \times 5 = 16\text{ km}`
  - EN : Real lengths are bigger than on the map: the result must be bigger.
  - FR : Les longueurs réelles sont plus grandes que sur la carte : le résultat doit être plus grand.
  - ES : Las longitudes reales son mayores que en el mapa: el resultado debe ser mayor.
- [ ] Leçon approuvée

#### `ratio_scale_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : On a map, 1 cm stands for 5 km. Two towns are 7 cm apart on the map. What is the real distance in km?
- FR : Sur une carte, 1 cm représente 5 km. Deux villes sont à 7 cm sur la carte. Quelle est la distance réelle en km ?
- ES : En un mapa, 1 cm representa 5 km. Dos pueblos están a 7 cm en el mapa. ¿Cuál es la distancia real en km?
- Réponse attendue : **35 km**
- Démarche : 7 cm × (5 km / 1 cm)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ratio_scale_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : On a hiking map, 1 cm stands for 2 km. The trail measures 4.5 cm. How long is it in km?
- FR : Sur une carte de randonnée, 1 cm représente 2 km. Le sentier mesure 4,5 cm. Quelle est sa longueur en km ?
- ES : En un mapa de senderismo, 1 cm representa 2 km. El sendero mide 4,5 cm. ¿Cuánto mide en km?
- Réponse attendue : **9 km**
- Démarche : 4.5 cm × (2 km / 1 cm)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ratio_scale_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : On a house plan, 1 cm stands for 0.5 m. A wall measures 12 cm on the plan. How long is it in metres?
- FR : Sur un plan de maison, 1 cm représente 0,5 m. Un mur mesure 12 cm sur le plan. Quelle est sa longueur en mètres ?
- ES : En un plano de casa, 1 cm representa 0,5 m. Una pared mide 12 cm en el plano. ¿Cuánto mide en metros?
- Réponse attendue : **6 m**
- Démarche : 12 cm × (0.5 m / 1 cm)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ratio_scale_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : On a road map, 1 cm stands for 25 km. A road measures 6 cm. What is the real length in km?
- FR : Sur une carte routière, 1 cm représente 25 km. Une route mesure 6 cm. Quelle est sa longueur réelle en km ?
- ES : En un mapa de carreteras, 1 cm representa 25 km. Una carretera mide 6 cm. ¿Cuál es su longitud real en km?
- Réponse attendue : **150 km**
- Démarche : 6 cm × (25 km / 1 cm)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `ratio_scale_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : On a map, 1 cm stands for 4 km. A lake is 3.5 cm long on the map. How long is it in km?
- FR : Sur une carte, 1 cm représente 4 km. Un lac mesure 3,5 cm sur la carte. Quelle est sa longueur en km ?
- ES : En un mapa, 1 cm representa 4 km. Un lago mide 3,5 cm en el mapa. ¿Cuánto mide en km?
- Réponse attendue : **14 km**
- Démarche : 3.5 cm × (4 km / 1 cm)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `asvab_mock_a_ar_14` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : On a map, 1 inch stands for 25 miles. Two towns are 3.5 inches apart on the map. What is the real distance?
- FR : Sur une carte, 1 pouce représente 25 miles. Deux villes sont à 3,5 pouces l’une de l’autre sur la carte. Quelle est la distance réelle ?
- ES : — (repli anglais)
- Réponse attendue : **175/2**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-06 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

