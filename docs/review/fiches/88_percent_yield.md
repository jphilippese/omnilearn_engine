# Fiche de relecture — 88 · `percent_yield` — Rendement d'une réaction

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 5 (brouillons : 5, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- **Chimie (TP.4)** : servie en release seulement après la relecture d'un enseignant de sciences (étape 2). L'étape 1 seule ne suffit pas.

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept percent_yield
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept percent_yield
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept percent_yield --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept percent_yield --consent
```

## Contenu à relire

### 88 · `percent_yield` — Rendement d'une réaction

- EN : Percent yield · ES : Rendimiento de una reacción
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

#### Micro-leçon · brouillon

- Idée clé
  - EN : Percent yield = actual mass ÷ theoretical mass × 100 %. The actual mass is never larger than the theoretical mass.
  - FR : Rendement = masse obtenue ÷ masse théorique × 100 %. La masse obtenue n'est jamais plus grande que la masse théorique.
  - ES : Rendimiento = masa obtenida ÷ masa teórica × 100 %. La masa obtenida nunca es mayor que la teórica.
- Analogie
  - EN : Baking 20 cookies from a recipe meant for 25: the yield is 80 %.
  - FR : Cuire 20 biscuits avec une recette prévue pour 25 : le rendement est de 80 %.
  - ES : Hornear 20 galletas con una receta para 25: el rendimiento es del 80 %.
- Exemple
  - EN : A reaction gives 42 g of product with an 84 % yield. Find the theoretical mass m. Solve 0.84m = 42.
  - FR : Une réaction donne 42 g de produit avec un rendement de 84 %. Trouve la masse théorique m. Résous 0,84m = 42.
  - ES : Una reacción da 42 g de producto con un rendimiento del 84 %. Halla la masa teórica m. Resuelve 0,84m = 42.
- Étape 1 : `0.84m = 42`
  - EN : 84 % of the theoretical mass gives 42 g.
  - FR : 84 % de la masse théorique donnent 42 g.
  - ES : El 84 % de la masa teórica da 42 g.
- Étape 2 : `m = \frac{42}{0.84}`
  - EN : Divide both sides by 0.84.
  - FR : Divise les deux membres par 0,84.
  - ES : Divide los dos miembros entre 0,84.
- Étape 3 : `m = 50\text{ g}`
  - EN : m = 50 g. Check: 84 % of 50 g is 42 g.
  - FR : m = 50 g. Vérifie : 84 % de 50 g font 42 g.
  - ES : m = 50 g. Comprueba: el 84 % de 50 g es 42 g.
- Piège : ~~`m = 42 \times 0.84 \approx 35.3\text{ g}`~~
  - EN : Multiplying by the yield instead of dividing: the theoretical mass would be smaller than the mass obtained.
  - FR : Multiplier par le rendement au lieu de diviser : la masse théorique serait plus petite que la masse obtenue.
  - ES : Multiplicar por el rendimiento en lugar de dividir: la masa teórica sería menor que la obtenida.
- Correction : `m = 42 \div 0.84 = 50\text{ g}`
  - EN : The theoretical mass is always the larger one: divide by 0.84.
  - FR : La masse théorique est toujours la plus grande : divise par 0,84.
  - ES : La masa teórica es siempre la mayor: divide entre 0,84.
- [ ] Leçon approuvée

#### `percent_yield_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : A reaction gives 36 g of product with a 80 % yield. With m the theoretical mass in grams: Solve 0.8m = 36.
- FR : Une réaction donne 36 g de produit avec un rendement de 80 %. Avec m la masse théorique en grammes : Résous 0,8m = 36.
- ES : Una reacción da 36 g de producto con un rendimiento del 80 %. Con m la masa teórica en gramos: Resuelve 0,8m = 36.
- Réponse attendue : **m = 45**
  - Étape s1 : ÷ 0.8 → 45
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `percent_yield_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : A reaction gives 30 g of product with a 75 % yield. With m the theoretical mass in grams: Solve 0.75m = 30.
- FR : Une réaction donne 30 g de produit avec un rendement de 75 %. Avec m la masse théorique en grammes : Résous 0,75m = 30.
- ES : Una reacción da 30 g de producto con un rendimiento del 75 %. Con m la masa teórica en gramos: Resuelve 0,75m = 30.
- Réponse attendue : **m = 40**
  - Étape s1 : ÷ 0.75 → 40
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `percent_yield_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : A reaction gives 27 g of product with a 90 % yield. With m the theoretical mass in grams: Solve 0.9m = 27.
- FR : Une réaction donne 27 g de produit avec un rendement de 90 %. Avec m la masse théorique en grammes : Résous 0,9m = 27.
- ES : Una reacción da 27 g de producto con un rendimiento del 90 %. Con m la masa teórica en gramos: Resuelve 0,9m = 27.
- Réponse attendue : **m = 30**
  - Étape s1 : ÷ 0.9 → 30
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `percent_yield_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A reaction gives 24 g of product with a 60 % yield. With m the theoretical mass in grams: Solve 0.6m = 24.
- FR : Une réaction donne 24 g de produit avec un rendement de 60 %. Avec m la masse théorique en grammes : Résous 0,6m = 24.
- ES : Una reacción da 24 g de producto con un rendimiento del 60 %. Con m la masa teórica en gramos: Resuelve 0,6m = 24.
- Réponse attendue : **m = 40**
  - Étape s1 : ÷ 0.6 → 40
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `percent_yield_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : A reaction gives 17 g of product with a 85 % yield. With m the theoretical mass in grams: Solve 0.85m = 17.
- FR : Une réaction donne 17 g de produit avec un rendement de 85 %. Avec m la masse théorique en grammes : Résous 0,85m = 17.
- ES : Una reacción da 17 g de producto con un rendimiento del 85 %. Con m la masa teórica en gramos: Resuelve 0,85m = 17.
- Réponse attendue : **m = 20**
  - Étape s1 : ÷ 0.85 → 20
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

