# Fiche de relecture — 90 · `sat_rates` — SAT : taux et proportions

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 6 (brouillons : 6, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept sat_rates
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept sat_rates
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept sat_rates --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept sat_rates --consent
```

## Contenu à relire

### 90 · `sat_rates` — SAT : taux et proportions

- EN : SAT: rates and proportions · ES : SAT: tasas y proporciones
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : Rate problems are proportions: write two equal ratios, with the same units in the same positions.
  - FR : Les problèmes de taux sont des proportions : écris deux rapports égaux, avec les mêmes unités aux mêmes places.
  - ES : Los problemas de tasas son proporciones: escribe dos razones iguales, con las mismas unidades en los mismos lugares.
- Analogie
  - EN : Walking at a steady pace: double the time, double the distance.
  - FR : Marcher à allure régulière : deux fois plus de temps, deux fois plus de distance.
  - ES : Caminar a ritmo constante: el doble de tiempo, el doble de distancia.
- Exemple
  - EN : A printer prints 45 pages in 3 minutes. How many pages p in 8 minutes? Solve p/8 = 45/3.
  - FR : Une imprimante imprime 45 pages en 3 minutes. Combien de pages p en 8 minutes ? Résous p/8 = 45/3.
  - ES : Una impresora imprime 45 páginas en 3 minutos. ¿Cuántas páginas p en 8 minutos? Resuelve p/8 = 45/3.
- Étape 1 : `\frac{p}{8} = \frac{45}{3}`
  - EN : Pages over minutes on both sides.
  - FR : Des pages sur des minutes des deux côtés.
  - ES : Páginas entre minutos en los dos lados.
- Étape 2 : `\frac{p}{8} = 15`
  - EN : 45 ÷ 3 = 15 pages per minute.
  - FR : 45 ÷ 3 = 15 pages par minute.
  - ES : 45 ÷ 3 = 15 páginas por minuto.
- Étape 3 : `p = 15 \times 8 = 120`
  - EN : Multiply by 8: p = 120 pages.
  - FR : Multiplie par 8 : p = 120 pages.
  - ES : Multiplica por 8: p = 120 páginas.
- Piège : ~~`\frac{p}{8} = \frac{3}{45}`~~
  - EN : Mixing up the positions: pages over minutes on one side, minutes over pages on the other.
  - FR : Mélanger les places : pages sur minutes d'un côté, minutes sur pages de l'autre.
  - ES : Mezclar los lugares: páginas entre minutos en un lado y minutos entre páginas en el otro.
- Correction : `\frac{p}{8} = \frac{45}{3}`
  - EN : Keep the same unit on top on both sides.
  - FR : Garde la même unité en haut des deux côtés.
  - ES : Mantén la misma unidad arriba en los dos lados.
- [ ] Leçon approuvée

#### `sat_rates_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve w/12 = 5/4.
- FR : Résous w/12 = 5/4.
- ES : Resuelve w/12 = 5/4.
- Réponse attendue : **w = 15**
  - Étape s1 : × 12 → 15
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_rates_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : A car uses 3 gallons of fuel for 84 miles. How many gallons g for 140 miles? Solve g/140 = 1/28.
- FR : Une voiture consomme 3 gallons pour 84 miles. Combien de gallons g pour 140 miles ? Résous g/140 = 1/28.
- ES : Un coche gasta 3 galones en 84 millas. ¿Cuántos galones g para 140 millas? Resuelve g/140 = 1/28.
- Réponse attendue : **g = 5**
  - Étape s1 : × 140 → 5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_rates_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : A recipe needs 2.5 cups of flour for 10 cookies (2.5/10 = 1/4). How many cups f for 24 cookies? Solve f/24 = 1/4.
- FR : Une recette demande 2,5 tasses de farine pour 10 biscuits (2,5/10 = 1/4). Combien de tasses f pour 24 biscuits ? Résous f/24 = 1/4.
- ES : Una receta pide 2,5 tazas de harina para 10 galletas (2,5/10 = 1/4). ¿Cuántas tazas f para 24 galletas? Resuelve f/24 = 1/4.
- Réponse attendue : **f = 6**
  - Étape s1 : × 24 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_rates_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : Maya types 45 words per minute. How many minutes t to type 360 words? Solve 45t = 360.
- FR : Maya tape 45 mots par minute. Combien de minutes t pour taper 360 mots ? Résous 45t = 360.
- ES : Maya escribe 45 palabras por minuto. ¿Cuántos minutos t para escribir 360 palabras? Resuelve 45t = 360.
- Réponse attendue : **t = 8**
  - Étape s1 : ÷ 45 → 8
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_rates_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve x/7 = 6/7.
- FR : Résous x/7 = 6/7.
- ES : Resuelve x/7 = 6/7.
- Réponse attendue : **x = 6**
  - Étape s1 : × 7 → 6
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `asvab_mock_b_ar_14` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : Two trucks leave the same depot in opposite directions at 55 mph and 65 mph. How far apart are they after 3 hours?
- FR : Deux camions quittent le même dépôt en sens opposés, à 55 mph et 65 mph. À quelle distance l’un de l’autre sont-ils après 3 heures ?
- ES : — (repli anglais)
- Réponse attendue : **360**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-07 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

