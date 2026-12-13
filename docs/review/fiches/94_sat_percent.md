# Fiche de relecture — 94 · `sat_percent` — SAT : pourcentages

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept sat_percent
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept sat_percent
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept sat_percent --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept sat_percent --consent
```

## Contenu à relire

### 94 · `sat_percent` — SAT : pourcentages

- EN : SAT: percentages · ES : SAT: porcentajes
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : Percent change: new value = original × (1 ± rate). To find the original value, divide the new value by that multiplier.
  - FR : Évolution en pourcentage : nouvelle valeur = valeur initiale × (1 ± taux). Pour retrouver la valeur initiale, divise la nouvelle valeur par ce coefficient.
  - ES : Variación porcentual: valor nuevo = valor inicial × (1 ± tasa). Para hallar el valor inicial, divide el valor nuevo entre ese multiplicador.
- Analogie
  - EN : A price after tax is a stretched copy of the original price.
  - FR : Un prix taxes comprises est une copie agrandie du prix de départ.
  - ES : Un precio con impuestos es una copia ampliada del precio inicial.
- Exemple
  - EN : With a 6 % sales tax, a bike costs 318 $. What is the price p before tax? Solve 1.06p = 318.
  - FR : Avec une taxe de 6 %, un vélo coûte 318 $. Quel est le prix p hors taxe ? Résous 1,06p = 318.
  - ES : Con un impuesto del 6 %, una bici cuesta 318 $. ¿Cuál es el precio p sin impuesto? Resuelve 1,06p = 318.
- Étape 1 : `1.06p = 318`
  - EN : Adding 6 % means multiplying by 1.06.
  - FR : Ajouter 6 %, c'est multiplier par 1,06.
  - ES : Sumar un 6 % es multiplicar por 1,06.
- Étape 2 : `p = \frac{318}{1.06}`
  - EN : Divide both sides by 1.06.
  - FR : Divise les deux membres par 1,06.
  - ES : Divide los dos miembros entre 1,06.
- Étape 3 : `p = 300`
  - EN : p = 300 $.
  - FR : p = 300 $.
  - ES : p = 300 $.
- Piège : ~~`318 \times 0.94 \approx 298.92`~~
  - EN : Taking 6 % off the final price.
  - FR : Retirer 6 % au prix final.
  - ES : Quitar un 6 % al precio final.
- Correction : `318 \div 1.06 = 300`
  - EN : The tax was calculated on the original price: divide by 1.06.
  - FR : La taxe a été calculée sur le prix de départ : divise par 1,06.
  - ES : El impuesto se calculó sobre el precio inicial: divide entre 1,06.
- [ ] Leçon approuvée

#### `sat_percent_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : A store marks up an item by 40 % and sells it for 84 $. With p the cost: Solve 1.4p = 84.
- FR : Un magasin augmente un article de 40 % et le vend 84 $. Avec p le prix d'achat : Résous 1,4p = 84.
- ES : Una tienda sube un artículo un 40 % y lo vende a 84 $. Con p el costo: Resuelve 1,4p = 84.
- Réponse attendue : **p = 60**
  - Étape s1 : ÷ 1.4 → 60
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_percent_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : After a 15 % discount, a game costs 102 $. With p the original price: Solve 0.85p = 102.
- FR : Après une remise de 15 %, un jeu coûte 102 $. Avec p le prix initial : Résous 0,85p = 102.
- ES : Tras un descuento del 15 %, un juego cuesta 102 $. Con p el precio inicial: Resuelve 0,85p = 102.
- Réponse attendue : **p = 120**
  - Étape s1 : ÷ 0.85 → 120
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_percent_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : With an 8 % sales tax, a meal costs 54 $. With p the price before tax: Solve 1.08p = 54.
- FR : Avec une taxe de 8 %, un repas coûte 54 $. Avec p le prix hors taxe : Résous 1,08p = 54.
- ES : Con un impuesto del 8 %, una comida cuesta 54 $. Con p el precio sin impuesto: Resuelve 1,08p = 54.
- Réponse attendue : **p = 50**
  - Étape s1 : ÷ 1.08 → 50
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_percent_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A coat is 35 % off and costs 52 $. With p the original price: Solve 0.65p = 52.
- FR : Un manteau est soldé à −35 % et coûte 52 $. Avec p le prix initial : Résous 0,65p = 52.
- ES : Un abrigo tiene un 35 % de descuento y cuesta 52 $. Con p el precio inicial: Resuelve 0,65p = 52.
- Réponse attendue : **p = 80**
  - Étape s1 : ÷ 0.65 → 80
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_percent_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : A club grew by 25 % to 75 members. With n the members before: Solve 1.25n = 75.
- FR : Un club a augmenté de 25 % et compte 75 membres. Avec n le nombre de membres d'avant : Résous 1,25n = 75.
- ES : Un club creció un 25 % hasta 75 miembros. Con n los miembros anteriores: Resuelve 1,25n = 75.
- Réponse attendue : **n = 60**
  - Étape s1 : ÷ 1.25 → 60
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

