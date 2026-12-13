# Fiche de relecture — 77 · `volume_conversion` — Conversions de volumes et de contenances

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept volume_conversion
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept volume_conversion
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept volume_conversion --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept volume_conversion --consent
```

## Contenu à relire

### 77 · `volume_conversion` — Conversions de volumes et de contenances

- EN : Converting volumes and capacities · ES : Conversión de volúmenes y capacidades
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : Volumes have cubed units: 1 dm = 10 cm, so 1 dm³ = 1000 cm³. And 1 L = 1 dm³ = 1000 cm³, so 1 mL = 1 cm³.
  - FR : Les volumes ont des unités au cube : 1 dm = 10 cm, donc 1 dm³ = 1000 cm³. Et 1 L = 1 dm³ = 1000 cm³, donc 1 mL = 1 cm³.
  - ES : Los volúmenes tienen unidades al cubo: 1 dm = 10 cm, así que 1 dm³ = 1000 cm³. Y 1 L = 1 dm³ = 1000 cm³, así que 1 mL = 1 cm³.
- Analogie
  - EN : A one-litre carton is a cube of 10 cm by 10 cm by 10 cm.
  - FR : Une brique d'un litre, c'est un cube de 10 cm sur 10 cm sur 10 cm.
  - ES : Un envase de un litro es un cubo de 10 cm por 10 cm por 10 cm.
- Exemple
  - EN : An aquarium holds 45 000 cm³. How many litres is that?
  - FR : Un aquarium contient 45 000 cm³. Combien de litres cela fait-il ?
  - ES : Un acuario contiene 45 000 cm³. ¿Cuántos litros son?
- Étape 1 : `1\text{ L} = 1000\text{ cm}^3`
  - EN : 1 L = 1000 cm³.
  - FR : 1 L = 1000 cm³.
  - ES : 1 L = 1000 cm³.
- Étape 2 : `45\,000\text{ cm}^3 \times \frac{1\text{ L}}{1000\text{ cm}^3}`
  - EN : Multiply by 1 L / 1000 cm³.
  - FR : Multiplie par 1 L / 1000 cm³.
  - ES : Multiplica por 1 L / 1000 cm³.
- Étape 3 : `= 45\text{ L}`
  - EN : The aquarium holds 45 L.
  - FR : L'aquarium contient 45 L.
  - ES : El acuario contiene 45 L.
- Piège : ~~`45\,000\text{ cm}^3 = 450\text{ L}`~~
  - EN : Using 100 instead of 1000 for volumes.
  - FR : Utiliser 100 au lieu de 1000 pour les volumes.
  - ES : Usar 100 en lugar de 1000 para los volúmenes.
- Correction : `45\,000\text{ cm}^3 = 45\text{ L}`
  - EN : For volumes, cube the factor: 10 × 10 × 10 = 1000.
  - FR : Pour les volumes, on élève le facteur au cube : 10 × 10 × 10 = 1000.
  - ES : Para volúmenes, eleva el factor al cubo: 10 × 10 × 10 = 1000.
- [ ] Leçon approuvée

#### `volume_conversion_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A water tank holds 2.5 m³. How many litres is that?
- FR : Une cuve contient 2,5 m³. Combien de litres cela fait-il ?
- ES : Un depósito contiene 2,5 m³. ¿Cuántos litros son?
- Réponse attendue : **2500 L**
- Démarche : 2.5 m³ × (1000 L / 1 m³)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `volume_conversion_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A bottle has a volume of 750 cm³. How many litres is that?
- FR : Une bouteille a un volume de 750 cm³. Combien de litres cela fait-il ?
- ES : Una botella tiene un volumen de 750 cm³. ¿Cuántos litros son?
- Réponse attendue : **0.75 L**
- Démarche : 750 cm³ × (1 mL / 1 cm³) × (1 L / 1000 mL)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `volume_conversion_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A jug holds 3 L. What is that in cm³?
- FR : Une carafe contient 3 L. Combien cela fait-il en cm³ ?
- ES : Una jarra contiene 3 L. ¿Cuánto es en cm³?
- Réponse attendue : **3000 cm³**
- Démarche : 3 L × (1000 mL / 1 L) × (1 cm³ / 1 mL)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `volume_conversion_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : An aquarium holds 0.4 m³. How many litres is that?
- FR : Un aquarium contient 0,4 m³. Combien de litres cela fait-il ?
- ES : Un acuario contiene 0,4 m³. ¿Cuántos litros son?
- Réponse attendue : **400 L**
- Démarche : 0.4 m³ × (1000 L / 1 m³)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `volume_conversion_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A box has a volume of 4 dm³. How many mL is that?
- FR : Une boîte a un volume de 4 dm³. Combien de mL cela fait-il ?
- ES : Una caja tiene un volumen de 4 dm³. ¿Cuántos mL son?
- Réponse attendue : **4000 mL**
- Démarche : 4 dm³ × (1 L / 1 dm³) × (1000 mL / 1 L)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

