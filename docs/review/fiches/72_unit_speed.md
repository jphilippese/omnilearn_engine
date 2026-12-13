# Fiche de relecture — 72 · `unit_speed` — Convertir des débits et vitesses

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept unit_speed
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept unit_speed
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept unit_speed --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept unit_speed --consent
```

## Contenu à relire

### 72 · `unit_speed` — Convertir des débits et vitesses

- EN : Converting rates (km/h, m/s, L/min) · ES : Convertir velocidades y caudales
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : A rate has two units, like m/s or L/min. Convert the unit on top and the unit underneath, one at a time.
  - FR : Un débit ou une vitesse a deux unités, comme m/s ou L/min. Convertis l'unité du haut puis celle du bas, une à la fois.
  - ES : Un caudal o una velocidad tiene dos unidades, como m/s o L/min. Convierte la unidad de arriba y luego la de abajo, una cada vez.
- Analogie
  - EN : Two doors to open: the unit on top, then the unit underneath.
  - FR : Deux portes à ouvrir : l'unité du haut, puis celle du bas.
  - ES : Dos puertas que abrir: la unidad de arriba y luego la de abajo.
- Exemple
  - EN : A pump delivers 3 L/min. What is that in mL/s?
  - FR : Une pompe débite 3 L/min. Combien cela fait-il en mL/s ?
  - ES : Una bomba da 3 L/min. ¿Cuánto es en mL/s?
- Étape 1 : `3\,\frac{\text{L}}{\text{min}} \times \frac{1000\text{ mL}}{1\text{ L}}`
  - EN : Litres to millilitres on top: multiply by 1000 mL / 1 L.
  - FR : En haut, des litres aux millilitres : multiplie par 1000 mL / 1 L.
  - ES : Arriba, de litros a mililitros: multiplica por 1000 mL / 1 L.
- Étape 2 : `\times \frac{1\text{ min}}{60\text{ s}}`
  - EN : Minutes to seconds underneath: multiply by 1 min / 60 s.
  - FR : En bas, des minutes aux secondes : multiplie par 1 min / 60 s.
  - ES : Abajo, de minutos a segundos: multiplica por 1 min / 60 s.
- Étape 3 : `= 50\,\frac{\text{mL}}{\text{s}}`
  - EN : 3 × 1000 ÷ 60 = 50: the pump delivers 50 mL/s.
  - FR : 3 × 1000 ÷ 60 = 50 : la pompe débite 50 mL/s.
  - ES : 3 × 1000 ÷ 60 = 50: la bomba da 50 mL/s.
- Piège : ~~`3000 \times 60 = 180\,000`~~
  - EN : Multiplying by 60 instead of dividing.
  - FR : Multiplier par 60 au lieu de diviser.
  - ES : Multiplicar por 60 en lugar de dividir.
- Correction : `3000 \div 60 = 50`
  - EN : Ask yourself: in one second, is there more or less than in one minute? Less, so divide.
  - FR : Demande-toi : en une seconde, y en a-t-il plus ou moins qu'en une minute ? Moins, donc on divise.
  - ES : Pregúntate: en un segundo, ¿hay más o menos que en un minuto? Menos, así que se divide.
- [ ] Leçon approuvée

#### `unit_speed_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A cyclist rides at 36 km/h. What is the speed in m/s?
- FR : Une cycliste roule à 36 km/h. Quelle est sa vitesse en m/s ?
- ES : Una ciclista va a 36 km/h. ¿Cuál es su velocidad en m/s?
- Réponse attendue : **10 m/s**
- Démarche : 36 km/h × (1000 m / 1 km) × (1 h / 60 min) × (1 min / 60 s)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_speed_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A cheetah runs at 20 m/s. What is its speed in km/h?
- FR : Un guépard court à 20 m/s. Quelle est sa vitesse en km/h ?
- ES : Un guepardo corre a 20 m/s. ¿Cuál es su velocidad en km/h?
- Réponse attendue : **72 km/h**
- Démarche : 20 m/s × (1 km / 1000 m) × (60 s / 1 min) × (60 min / 1 h)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_speed_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A tap delivers 1.5 L/min. What is its flow in mL/s?
- FR : Un robinet débite 1,5 L/min. Quel est son débit en mL/s ?
- ES : Un grifo da 1,5 L/min. ¿Cuál es su caudal en mL/s?
- Réponse attendue : **25 mL/s**
- Démarche : 1.5 L/min × (1000 mL / 1 L) × (1 min / 60 s)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_speed_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A boat sails at 54 km/h. What is its speed in m/s?
- FR : Un bateau navigue à 54 km/h. Quelle est sa vitesse en m/s ?
- ES : Un barco navega a 54 km/h. ¿Cuál es su velocidad en m/s?
- Réponse attendue : **15 m/s**
- Démarche : 54 km/h × (1000 m / 1 km) × (1 h / 60 min) × (1 min / 60 s)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_speed_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A runner moves at 5 m/s. What is the speed in km/h?
- FR : Un coureur avance à 5 m/s. Quelle est sa vitesse en km/h ?
- ES : Un corredor va a 5 m/s. ¿Cuál es su velocidad en km/h?
- Réponse attendue : **18 km/h**
- Démarche : 5 m/s × (1 km / 1000 m) × (60 s / 1 min) × (60 min / 1 h)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

