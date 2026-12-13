# Fiche de relecture — 76 · `area_conversion` — Conversions d'aires

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 5 (brouillons : 5, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept area_conversion
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept area_conversion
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept area_conversion --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept area_conversion --consent
```

## Contenu à relire

### 76 · `area_conversion` — Conversions d'aires

- EN : Converting areas · ES : Conversión de áreas
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : An area has squared units: 1 m = 100 cm, so 1 m² = 100 × 100 = 10 000 cm².
  - FR : Une aire a des unités au carré : 1 m = 100 cm, donc 1 m² = 100 × 100 = 10 000 cm².
  - ES : Un área tiene unidades al cuadrado: 1 m = 100 cm, así que 1 m² = 100 × 100 = 10 000 cm².
- Analogie
  - EN : A square tile of 1 m by 1 m holds 100 rows of 100 small squares of 1 cm.
  - FR : Un carreau de 1 m sur 1 m contient 100 rangées de 100 petits carrés de 1 cm.
  - ES : Una baldosa de 1 m por 1 m contiene 100 filas de 100 cuadraditos de 1 cm.
- Exemple
  - EN : A table top measures 1.5 m². What is that in cm²?
  - FR : Un plateau de table mesure 1,5 m². Combien cela fait-il en cm² ?
  - ES : Un tablero de mesa mide 1,5 m². ¿Cuánto es en cm²?
- Étape 1 : `1\text{ m}^2 = 100 \times 100 = 10\,000\text{ cm}^2`
  - EN : 1 m² = 100 × 100 = 10 000 cm².
  - FR : 1 m² = 100 × 100 = 10 000 cm².
  - ES : 1 m² = 100 × 100 = 10 000 cm².
- Étape 2 : `1.5\text{ m}^2 \times \frac{10\,000\text{ cm}^2}{1\text{ m}^2}`
  - EN : Multiply by 10 000 cm² / 1 m².
  - FR : Multiplie par 10 000 cm² / 1 m².
  - ES : Multiplica por 10 000 cm² / 1 m².
- Étape 3 : `= 15\,000\text{ cm}^2`
  - EN : The table top measures 15 000 cm².
  - FR : Le plateau mesure 15 000 cm².
  - ES : El tablero mide 15 000 cm².
- Piège : ~~`1.5\text{ m}^2 = 150\text{ cm}^2`~~
  - EN : Using the length factor 100 for an area.
  - FR : Utiliser le facteur 100 des longueurs pour une aire.
  - ES : Usar el factor 100 de las longitudes para un área.
- Correction : `1.5\text{ m}^2 = 15\,000\text{ cm}^2`
  - EN : For areas, square the factor: 100 × 100 = 10 000.
  - FR : Pour les aires, on élève le facteur au carré : 100 × 100 = 10 000.
  - ES : Para áreas, eleva el factor al cuadrado: 100 × 100 = 10 000.
- [ ] Leçon approuvée

#### `area_conversion_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A rug covers 3 m². What is its area in cm²?
- FR : Un tapis couvre 3 m². Quelle est son aire en cm² ?
- ES : Una alfombra cubre 3 m². ¿Cuál es su área en cm²?
- Réponse attendue : **30000 cm²**
- Démarche : 3 m² × (10000 cm² / 1 m²)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `area_conversion_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A poster has an area of 25000 cm². What is it in m²?
- FR : Une affiche a une aire de 25000 cm². Combien cela fait-il en m² ?
- ES : Un póster tiene un área de 25000 cm². ¿Cuánto es en m²?
- Réponse attendue : **2.5 m²**
- Démarche : 25000 cm² × (1 m² / 10000 cm²)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `area_conversion_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A field covers 2.5 ha. What is its area in m²?
- FR : Un champ couvre 2,5 ha. Quelle est son aire en m² ?
- ES : Un campo cubre 2,5 ha. ¿Cuál es su área en m²?
- Réponse attendue : **25000 m²**
- Démarche : 2.5 ha × (10000 m² / 1 ha)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `area_conversion_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A table top measures 4.2 m². What is its area in cm²?
- FR : Un plateau de table mesure 4,2 m². Quelle est son aire en cm² ?
- ES : Un tablero de mesa mide 4,2 m². ¿Cuál es su área en cm²?
- Réponse attendue : **42000 cm²**
- Démarche : 4.2 m² × (10000 cm² / 1 m²)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `area_conversion_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A park covers 0.8 km². What is its area in m²?
- FR : Un parc couvre 0,8 km². Quelle est son aire en m² ?
- ES : Un parque cubre 0,8 km². ¿Cuál es su área en m²?
- Réponse attendue : **800000 m²**
- Démarche : 0.8 km² × (1000000 m² / 1 km²)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

