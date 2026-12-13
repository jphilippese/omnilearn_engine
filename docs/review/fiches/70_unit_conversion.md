# Fiche de relecture — 70 · `unit_conversion` — Conversions d'unités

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept unit_conversion
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept unit_conversion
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept unit_conversion --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept unit_conversion --consent
```

## Contenu à relire

### 70 · `unit_conversion` — Conversions d'unités

- EN : Unit conversions · ES : Conversiones de unidades
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : To convert, multiply by a conversion factor equal to 1, such as 1000 m / 1 km: the old unit cancels, the new one remains.
  - FR : Pour convertir, multiplie par un facteur de conversion égal à 1, comme 1000 m / 1 km : l'ancienne unité se simplifie, la nouvelle reste.
  - ES : Para convertir, multiplica por un factor de conversión igual a 1, como 1000 m / 1 km: la unidad antigua se simplifica y queda la nueva.
- Analogie
  - EN : Changing a note for coins: the amount is the same, only the coins differ.
  - FR : Faire la monnaie d'un billet : la somme est la même, seules les pièces changent.
  - ES : Cambiar un billete por monedas: la cantidad es la misma, solo cambian las monedas.
- Exemple
  - EN : Convert 72 km/h into m/s.
  - FR : Convertis 72 km/h en m/s.
  - ES : Convierte 72 km/h en m/s.
- Étape 1 : `72\,\frac{\text{km}}{\text{h}} \times \frac{1000\text{ m}}{1\text{ km}}`
  - EN : Kilometres to metres: multiply by 1000 m / 1 km.
  - FR : Des kilomètres aux mètres : multiplie par 1000 m / 1 km.
  - ES : De kilómetros a metros: multiplica por 1000 m / 1 km.
- Étape 2 : `\times \frac{1\text{ h}}{3600\text{ s}}`
  - EN : Hours to seconds: multiply by 1 h / 3600 s.
  - FR : Des heures aux secondes : multiplie par 1 h / 3600 s.
  - ES : De horas a segundos: multiplica por 1 h / 3600 s.
- Étape 3 : `= 20\,\frac{\text{m}}{\text{s}}`
  - EN : 72 × 1000 ÷ 3600 = 20: the speed is 20 m/s.
  - FR : 72 × 1000 ÷ 3600 = 20 : la vitesse est de 20 m/s.
  - ES : 72 × 1000 ÷ 3600 = 20: la velocidad es 20 m/s.
- Piège : ~~`72\text{ km} \times \frac{1\text{ km}}{1000\text{ m}}`~~
  - EN : Writing the factor upside down: the unit does not cancel.
  - FR : Écrire le facteur à l'envers : l'unité ne se simplifie pas.
  - ES : Escribir el factor al revés: la unidad no se simplifica.
- Correction : `72\text{ km} \times \frac{1000\text{ m}}{1\text{ km}}`
  - EN : Put the unit you want to remove on the opposite side of the fraction so that it cancels.
  - FR : Place l'unité à faire disparaître de l'autre côté de la fraction pour qu'elle se simplifie.
  - ES : Pon la unidad que quieres quitar en el lado opuesto de la fracción para que se simplifique.
- [ ] Leçon approuvée

#### `unit_conversion_place` · PLACEMENT · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A rope is 750 cm long. How many metres is that?
- FR : Une corde mesure 750 cm. Combien de mètres cela fait-il ?
- ES : Una cuerda mide 750 cm. ¿Cuántos metros son?
- Réponse attendue : **7.5 m**
- Démarche : 750 cm × (1 m / 100 cm)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_conversion_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A bag of flour weighs 3.2 kg. How many grams is that?
- FR : Un sac de farine pèse 3,2 kg. Combien de grammes cela fait-il ?
- ES : Una bolsa de harina pesa 3,2 kg. ¿Cuántos gramos son?
- Réponse attendue : **3200 g**
- Démarche : 3.2 kg × (1000 g / 1 kg)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_conversion_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A school run is 2.5 km long. How many metres is that?
- FR : Le parcours de l'école mesure 2,5 km. Combien de mètres cela fait-il ?
- ES : El recorrido escolar mide 2,5 km. ¿Cuántos metros son?
- Réponse attendue : **2500 m**
- Démarche : 2.5 km × (1000 m / 1 km)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_conversion_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A train travels at 90 km/h. What is its speed in m/s?
- FR : Un train roule à 90 km/h. Quelle est sa vitesse en m/s ?
- ES : Un tren va a 90 km/h. ¿Cuál es su velocidad en m/s?
- Réponse attendue : **25 m/s**
- Démarche : 90 km/h × (1000 m / 1 km) × (1 h / 60 min) × (1 min / 60 s)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_conversion_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A race is 4500 m long. How many kilometres is that?
- FR : Une course mesure 4500 m. Combien de kilomètres cela fait-il ?
- ES : Una carrera mide 4500 m. ¿Cuántos kilómetros son?
- Réponse attendue : **4.5 km**
- Démarche : 4500 m × (1 km / 1000 m)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_conversion_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A film lasts 2.5 h. How many minutes is that?
- FR : Un film dure 2,5 h. Combien de minutes cela fait-il ?
- ES : Una película dura 2,5 h. ¿Cuántos minutos son?
- Réponse attendue : **150 min**
- Démarche : 2.5 h × (60 min / 1 h)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

