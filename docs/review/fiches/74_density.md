# Fiche de relecture — 74 · `density` — Masse volumique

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept density
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept density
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept density --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept density --consent
```

## Contenu à relire

### 74 · `density` — Masse volumique

- EN : Density · ES : Densidad
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : Density ρ = m / V is the mass of one unit of volume. So m = ρ × V and V = m / ρ.
  - FR : La masse volumique ρ = m / V est la masse d'une unité de volume. Donc m = ρ × V et V = m / ρ.
  - ES : La densidad ρ = m / V es la masa de una unidad de volumen. Así, m = ρ × V y V = m / ρ.
- Analogie
  - EN : A suitcase full of books is heavier than one full of clothes: same volume, more mass.
  - FR : Une valise pleine de livres est plus lourde qu'une valise pleine de vêtements : même volume, plus de masse.
  - ES : Una maleta llena de libros pesa más que una llena de ropa: mismo volumen, más masa.
- Exemple
  - EN : Olive oil has a density of 0.92 g/mL. What is the mass of 500 mL?
  - FR : L'huile d'olive a une masse volumique de 0,92 g/mL. Quelle est la masse de 500 mL ?
  - ES : El aceite de oliva tiene una densidad de 0,92 g/mL. ¿Cuál es la masa de 500 mL?
- Étape 1 : `m = \rho \times V`
  - EN : We want a mass: m = ρ × V.
  - FR : On cherche une masse : m = ρ × V.
  - ES : Buscamos una masa: m = ρ × V.
- Étape 2 : `m = 0.92\,\frac{\text{g}}{\text{mL}} \times 500\text{ mL}`
  - EN : Replace the values: the millilitres cancel.
  - FR : Remplace par les valeurs : les millilitres se simplifient.
  - ES : Sustituye los valores: los mililitros se simplifican.
- Étape 3 : `m = 460\text{ g}`
  - EN : m = 460 g.
  - FR : m = 460 g.
  - ES : m = 460 g.
- Piège : ~~`500 \div 0.92 \approx 543\text{ g}`~~
  - EN : Dividing the volume by the density to get a mass.
  - FR : Diviser le volume par la masse volumique pour obtenir une masse.
  - ES : Dividir el volumen entre la densidad para obtener una masa.
- Correction : `0.92 \times 500 = 460\text{ g}`
  - EN : Follow the units: g/mL × mL gives g.
  - FR : Suis les unités : g/mL × mL donne des g.
  - ES : Sigue las unidades: g/mL × mL da g.
- [ ] Leçon approuvée

#### `density_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A bottle holds 100 mL of oil (density 0.92 g/mL). What is the mass of the oil?
- FR : Une bouteille contient 100 mL d'huile (masse volumique 0,92 g/mL). Quelle est la masse de l'huile ?
- ES : Una botella contiene 100 mL de aceite (densidad 0,92 g/mL). ¿Cuál es la masa del aceite?
- Réponse attendue : **92 g oil**
- Démarche : 100 mL oil × (0.92 g oil / 1 mL oil)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `density_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A glass holds 250 mL of milk (density 1.03 g/mL). What is the mass of the milk, to 3 significant figures?
- FR : Un verre contient 250 mL de lait (masse volumique 1,03 g/mL). Quelle est la masse du lait, avec 3 chiffres significatifs ?
- ES : Un vaso contiene 250 mL de leche (densidad 1,03 g/mL). ¿Cuál es la masa de la leche, con 3 cifras significativas?
- Réponse attendue : **258 g milk**
- Démarche : 250 mL milk × (1.03 g milk / 1 mL milk)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `density_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : An aluminium block has a mass of 351 g (density 2.70 g/cm³). What is its volume?
- FR : Un bloc d'aluminium a une masse de 351 g (masse volumique 2,70 g/cm³). Quel est son volume ?
- ES : Un bloque de aluminio tiene una masa de 351 g (densidad 2,70 g/cm³). ¿Cuál es su volumen?
- Réponse attendue : **130 cm³ Al**
- Démarche : 351 g Al × (1 cm³ Al / 2.70 g Al)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `density_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 60.0 mL of ethanol (density 0.789 g/mL), to 3 significant figures?
- FR : Quelle est la masse de 60,0 mL d'éthanol (masse volumique 0,789 g/mL), avec 3 chiffres significatifs ?
- ES : ¿Cuál es la masa de 60,0 mL de etanol (densidad 0,789 g/mL), con 3 cifras significativas?
- Réponse attendue : **47.3 g ethanol**
- Démarche : 60.0 mL ethanol × (0.789 g ethanol / 1 mL ethanol)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `density_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A jar holds 300 g of honey (density 1.42 g/mL). What volume is that, to 3 significant figures?
- FR : Un pot contient 300 g de miel (masse volumique 1,42 g/mL). Quel volume cela représente-t-il, avec 3 chiffres significatifs ?
- ES : Un tarro contiene 300 g de miel (densidad 1,42 g/mL). ¿Qué volumen es, con 3 cifras significativas?
- Réponse attendue : **211 mL honey**
- Démarche : 300 g honey × (1 mL honey / 1.42 g honey)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

