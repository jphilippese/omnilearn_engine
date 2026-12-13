# Fiche de relecture — 96 · `sat_units` — SAT : unités et taux

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 5 (brouillons : 5, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept sat_units
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept sat_units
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept sat_units --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept sat_units --consent
```

## Contenu à relire

### 96 · `sat_units` — SAT : unités et taux

- EN : SAT: units and rates · ES : SAT: unidades y tasas
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : Chain the rates so that the units cancel: (words per minute) × minutes = words.
  - FR : Enchaîne les taux pour que les unités se simplifient : (mots par minute) × minutes = mots.
  - ES : Encadena las tasas para que las unidades se simplifiquen: (palabras por minuto) × minutos = palabras.
- Analogie
  - EN : Like a row of dominoes: each fraction knocks down one unit.
  - FR : Comme une rangée de dominos : chaque fraction fait tomber une unité.
  - ES : Como una fila de fichas de dominó: cada fracción tumba una unidad.
- Exemple
  - EN : A tap drips 4 mL per minute. How many litres drip in 1 day?
  - FR : Un robinet goutte à 4 mL par minute. Combien de litres s'écoulent en 1 jour ?
  - ES : Un grifo gotea 4 mL por minuto. ¿Cuántos litros caen en 1 día?
- Étape 1 : `24 \times 60 = 1440\text{ min}`
  - EN : 1 day = 24 hours = 24 × 60 = 1440 minutes.
  - FR : 1 jour = 24 heures = 24 × 60 = 1440 minutes.
  - ES : 1 día = 24 horas = 24 × 60 = 1440 minutos.
- Étape 2 : `4\,\frac{\text{mL}}{\text{min}} \times 1440\text{ min} = 5760\text{ mL}`
  - EN : Multiply the rate by the time: the minutes cancel.
  - FR : Multiplie le taux par la durée : les minutes se simplifient.
  - ES : Multiplica la tasa por el tiempo: los minutos se simplifican.
- Étape 3 : `5760\text{ mL} \times \frac{1\text{ L}}{1000\text{ mL}} = 5.76\text{ L}`
  - EN : Convert into litres: 5.76 L.
  - FR : Convertis en litres : 5,76 L.
  - ES : Convierte a litros: 5,76 L.
- Piège : ~~`4 \times 24 = 96\text{ mL}`~~
  - EN : Forgetting a conversion: one day is not 24 minutes.
  - FR : Oublier une conversion : un jour, ce n'est pas 24 minutes.
  - ES : Olvidar una conversión: un día no son 24 minutos.
- Correction : `4 \times 1440 = 5760\text{ mL}`
  - EN : Write every unit and check that they cancel.
  - FR : Écris toutes les unités et vérifie qu'elles se simplifient.
  - ES : Escribe todas las unidades y comprueba que se simplifican.
- [ ] Leçon approuvée

#### `sat_units_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A car uses 6 L of fuel per 100 km. How many litres does it use for 250 km?
- FR : Une voiture consomme 6 L aux 100 km. Combien de litres consomme-t-elle pour 250 km ?
- ES : Un coche gasta 6 L cada 100 km. ¿Cuántos litros gasta en 250 km?
- Réponse attendue : **15 L**
- Démarche : 250 km × (6 L / 100 km)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_units_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Ana types 60 words per minute. How many words does she type in 45 min?
- FR : Ana tape 60 mots par minute. Combien de mots tape-t-elle en 45 min ?
- ES : Ana escribe 60 palabras por minuto. ¿Cuántas palabras escribe en 45 min?
- Réponse attendue : **2700 words**
- Démarche : 45 min × (60 words / 1 min)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_units_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A train moves at 15 m/s for 3 h. How many kilometres does it travel?
- FR : Un train roule à 15 m/s pendant 3 h. Combien de kilomètres parcourt-il ?
- ES : Un tren va a 15 m/s durante 3 h. ¿Cuántos kilómetros recorre?
- Réponse attendue : **162 km**
- Démarche : 3 h × (60 min / 1 h) × (60 s / 1 min) × (15 m / 1 s) × (1 km / 1000 m)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_units_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A pump moves 12 L per minute. How many litres does it move in 2.5 h?
- FR : Une pompe débite 12 L par minute. Combien de litres débite-t-elle en 2,5 h ?
- ES : Una bomba mueve 12 L por minuto. ¿Cuántos litros mueve en 2,5 h?
- Réponse attendue : **1800 L**
- Démarche : 2.5 h × (60 min / 1 h) × (12 L / 1 min)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_units_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A scooter uses 5 L per 100 km. How much fuel for 400 km?
- FR : Un scooter consomme 5 L aux 100 km. Combien de carburant pour 400 km ?
- ES : Una moto gasta 5 L cada 100 km. ¿Cuánto combustible para 400 km?
- Réponse attendue : **20 L**
- Démarche : 400 km × (5 L / 100 km)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

