# Fiche de relecture — 42 · `unit_rate` — Taux unitaires

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 7 (brouillons : 7, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept unit_rate
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept unit_rate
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept unit_rate --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept unit_rate --consent
```

## Contenu à relire

### 42 · `unit_rate` — Taux unitaires

- EN : Unit rates · ES : Tasas unitarias
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : A unit rate is the amount for ONE unit: the price of 1 item, the distance in 1 hour. Divide the total by the number of units.
  - FR : Un taux unitaire, c'est la quantité pour UNE unité : le prix d'un article, la distance en une heure. On divise le total par le nombre d'unités.
  - ES : Una tasa unitaria es la cantidad para UNA unidad: el precio de un artículo, la distancia en una hora. Se divide el total entre el número de unidades.
- Analogie
  - EN : If 4 tickets cost 20 €, one ticket costs 20 ÷ 4 = 5 €.
  - FR : Si 4 billets coûtent 20 €, un billet coûte 20 ÷ 4 = 5 €.
  - ES : Si 4 entradas cuestan 20 €, una entrada cuesta 20 ÷ 4 = 5 €.
- Exemple
  - EN : 6 bottles cost 9 €. Find the price p of one bottle. Solve 6p = 9.
  - FR : 6 bouteilles coûtent 9 €. Trouve le prix p d'une bouteille. Résous 6p = 9.
  - ES : 6 botellas cuestan 9 €. Halla el precio p de una botella. Resuelve 6p = 9.
- Étape 1 : `6p = 9`
  - EN : 6 times the price of one bottle equals 9.
  - FR : 6 fois le prix d'une bouteille égale 9.
  - ES : 6 veces el precio de una botella es igual a 9.
- Étape 2 : `\frac{6p}{6} = \frac{9}{6}`
  - EN : Divide both sides by 6.
  - FR : Divise les deux membres par 6.
  - ES : Divide los dos miembros entre 6.
- Étape 3 : `p = 1.5`
  - EN : p = 1.5: one bottle costs 1.50 €.
  - FR : p = 1,5 : une bouteille coûte 1,50 €.
  - ES : p = 1,5: una botella cuesta 1,50 €.
- Piège : ~~`p = \frac{6}{9}`~~
  - EN : Dividing the wrong way: 6 ÷ 9 gives bottles per euro, not the price of a bottle.
  - FR : Diviser dans le mauvais sens : 6 ÷ 9 donne des bouteilles par euro, pas le prix d'une bouteille.
  - ES : Dividir al revés: 6 ÷ 9 da botellas por euro, no el precio de una botella.
- Correction : `p = \frac{9}{6} = 1.5`
  - EN : Price of one bottle = total price ÷ number of bottles.
  - FR : Prix d'une bouteille = prix total ÷ nombre de bouteilles.
  - ES : Precio de una botella = precio total ÷ número de botellas.
- [ ] Leçon approuvée

#### `unit_rate_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : 4 kg of apples cost 10 €. Find the price c of 1 kg. Solve 4c = 10.
- FR : 4 kg de pommes coûtent 10 €. Trouve le prix c d'un kg. Résous 4c = 10.
- ES : 4 kg de manzanas cuestan 10 €. Halla el precio c de 1 kg. Resuelve 4c = 10.
- Réponse attendue : **c = 2.5**
  - Étape s1 : ÷ 4 → 2.5
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_rate_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : 5 pens cost 12.50 €. Find the price p of one pen. Solve 5p = 12.5.
- FR : 5 stylos coûtent 12,50 €. Trouve le prix p d'un stylo. Résous 5p = 12,5.
- ES : 5 bolígrafos cuestan 12,50 €. Halla el precio p de un bolígrafo. Resuelve 5p = 12,5.
- Réponse attendue : **p = 2.5**
  - Étape s1 : ÷ 5 → 2.5
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_rate_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : A car travels 180 km in 3 h. Find its speed v in km per hour. Solve 3v = 180.
- FR : Une voiture parcourt 180 km en 3 h. Trouve sa vitesse v en km par heure. Résous 3v = 180.
- ES : Un coche recorre 180 km en 3 h. Halla su velocidad v en km por hora. Resuelve 3v = 180.
- Réponse attendue : **v = 60**
  - Étape s1 : ÷ 3 → 60
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_rate_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A printer prints 96 pages in 8 min. Find r, the pages per minute. Solve 8r = 96.
- FR : Une imprimante imprime 96 pages en 8 min. Trouve r, le nombre de pages par minute. Résous 8r = 96.
- ES : Una impresora imprime 96 páginas en 8 min. Halla r, las páginas por minuto. Resuelve 8r = 96.
- Réponse attendue : **r = 12**
  - Étape s1 : ÷ 8 → 12
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `unit_rate_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : 6 bottles cost 9 €. Find the price b of one bottle. Solve 6b = 9.
- FR : 6 bouteilles coûtent 9 €. Trouve le prix b d'une bouteille. Résous 6b = 9.
- ES : 6 botellas cuestan 9 €. Halla el precio b de una botella. Resuelve 6b = 9.
- Réponse attendue : **b = 1.5**
  - Étape s1 : ÷ 6 → 1.5
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `asvab_mock_a_ar_06` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A convoy drives 195 miles in 3 hours. At that speed, how far does it drive in 5 hours?
- FR : Un convoi parcourt 195 miles en 3 heures. À cette vitesse, quelle distance parcourt-il en 5 heures ?
- ES : — (repli anglais)
- Réponse attendue : **325**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-07 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_06` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A machine caps 360 bottles in 8 minutes. How many bottles does it cap in 1 hour?
- FR : Une machine bouche 360 bouteilles en 8 minutes. Combien en bouche-t-elle en 1 heure ?
- ES : — (repli anglais)
- Réponse attendue : **2700**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-07 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

