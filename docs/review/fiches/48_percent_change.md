# Fiche de relecture — 48 · `percent_change` — Pourcentages d'évolution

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept percent_change
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept percent_change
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept percent_change --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept percent_change --consent
```

## Contenu à relire

### 48 · `percent_change` — Pourcentages d'évolution

- EN : Percent increase and decrease · ES : Aumentos y descuentos porcentuales
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : An increase of x % multiplies by (1 + x/100); a decrease of x % multiplies by (1 − x/100). To go back to the starting value, divide.
  - FR : Une hausse de x % multiplie par (1 + x/100) ; une baisse de x % multiplie par (1 − x/100). Pour retrouver la valeur de départ, on divise.
  - ES : Un aumento del x % multiplica por (1 + x/100); una bajada del x % multiplica por (1 − x/100). Para volver al valor inicial, se divide.
- Analogie
  - EN : A 20 % sale: you pay 80 % of the price, so the price is multiplied by 0.8.
  - FR : Des soldes de 20 % : tu paies 80 % du prix, donc le prix est multiplié par 0,8.
  - ES : Rebajas del 20 %: pagas el 80 % del precio, así que el precio se multiplica por 0,8.
- Exemple
  - EN : After a 20 % increase, a ticket costs 30 €. What was the price p before? Solve 1.2p = 30.
  - FR : Après une hausse de 20 %, un billet coûte 30 €. Quel était le prix p avant ? Résous 1,2p = 30.
  - ES : Tras una subida del 20 %, una entrada cuesta 30 €. ¿Cuál era el precio p antes? Resuelve 1,2p = 30.
- Étape 1 : `1 + \frac{20}{100} = 1.2`
  - EN : An increase of 20 % means multiplying by 1.2.
  - FR : Une hausse de 20 %, c'est multiplier par 1,2.
  - ES : Subir un 20 % es multiplicar por 1,2.
- Étape 2 : `1.2p = 30`
  - EN : Write the equation.
  - FR : Écris l'équation.
  - ES : Escribe la ecuación.
- Étape 3 : `p = \frac{30}{1.2} = 25`
  - EN : Divide by 1.2: p = 25 €.
  - FR : Divise par 1,2 : p = 25 €.
  - ES : Divide entre 1,2: p = 25 €.
- Étape 4 : `25 \times 1.2 = 30`
  - EN : Check: 25 × 1.2 = 30.
  - FR : Vérifie : 25 × 1,2 = 30.
  - ES : Comprueba: 25 × 1,2 = 30.
- Piège : ~~`30 \times 0.8 = 24`~~
  - EN : Taking 20 % off the new price to go back: that gives 24 €, not 25 €.
  - FR : Retirer 20 % au nouveau prix pour revenir en arrière : on obtient 24 €, pas 25 €.
  - ES : Quitar un 20 % al precio nuevo para volver atrás: da 24 €, no 25 €.
- Correction : `30 \div 1.2 = 25`
  - EN : The 20 % was calculated on the old price: divide by 1.2 to undo it.
  - FR : Les 20 % ont été calculés sur l'ancien prix : divise par 1,2 pour revenir en arrière.
  - ES : El 20 % se calculó sobre el precio antiguo: divide entre 1,2 para deshacerlo.
- [ ] Leçon approuvée

#### `percent_change_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : A price goes up by 20 % to 60 €. With p the old price: Solve 1.2p = 60.
- FR : Un prix augmente de 20 % et passe à 60 €. Avec p l'ancien prix : Résous 1,2p = 60.
- ES : Un precio sube un 20 % y pasa a 60 €. Con p el precio anterior: Resuelve 1,2p = 60.
- Réponse attendue : **p = 50**
  - Étape s1 : ÷ 1.2 → 50
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `percent_change_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : After a 25 % discount, a jacket costs 45 €. With p the original price: Solve 0.75p = 45.
- FR : Après une remise de 25 %, une veste coûte 45 €. Avec p le prix de départ : Résous 0,75p = 45.
- ES : Tras un descuento del 25 %, una chaqueta cuesta 45 €. Con p el precio inicial: Resuelve 0,75p = 45.
- Réponse attendue : **p = 60**
  - Étape s1 : ÷ 0.75 → 60
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `percent_change_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : A village grows by 10 % to 5500 people. With n the population before: Solve 1.1n = 5500.
- FR : Un village augmente de 10 % et compte 5500 habitants. Avec n la population d'avant : Résous 1,1n = 5500.
- ES : Un pueblo crece un 10 % hasta 5500 habitantes. Con n la población anterior: Resuelve 1,1n = 5500.
- Réponse attendue : **n = 5000**
  - Étape s1 : ÷ 1.1 → 5000
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `percent_change_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A price drops by 30 % to 42 €. With p the old price: Solve 0.7p = 42.
- FR : Un prix baisse de 30 % et passe à 42 €. Avec p l'ancien prix : Résous 0,7p = 42.
- ES : Un precio baja un 30 % hasta 42 €. Con p el precio anterior: Resuelve 0,7p = 42.
- Réponse attendue : **p = 60**
  - Étape s1 : ÷ 0.7 → 60
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `percent_change_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : A salary rises by 5 % to 2100 €. With s the old salary: Solve 1.05s = 2100.
- FR : Un salaire augmente de 5 % et passe à 2100 €. Avec s l'ancien salaire : Résous 1,05s = 2100.
- ES : Un sueldo sube un 5 % hasta 2100 €. Con s el sueldo anterior: Resuelve 1,05s = 2100.
- Réponse attendue : **s = 2000**
  - Étape s1 : ÷ 1.05 → 2000
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `asvab_mock_a_ar_13` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A town grew from 4,000 to 4,600 people. What was the percent increase?
- FR : Une ville est passée de 4 000 à 4 600 habitants. Quel est le pourcentage d’augmentation ?
- ES : — (repli anglais)
- Réponse attendue : **15**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

#### `asvab_mock_b_ar_13` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : A price drops from $50 to $42. What is the percent decrease?
- FR : Un prix passe de 50 $ à 42 $. Quel est le pourcentage de baisse ?
- ES : — (repli anglais)
- Réponse attendue : **16**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:AR-04 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

