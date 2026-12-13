# Module ASVAB / AFCT — Compétences mathématiques (TA.0)

> Statut : **validé par Philippe le 13 déc. 2026** (TA.0). Les items seront
> rédigés en TA.1b, tous en `draft`.

## Sources et règles

- **Description officielle des sous-tests** (officialasvab.com, page « What to
  Expect », consultée le 13 déc. 2026) :
  - *Arithmetic Reasoning (AR)* : « Ability to solve arithmetic word problems ».
  - *Mathematics Knowledge (MK)* : « Knowledge of high school mathematics
    principles ».
  - Format CAT-ASVAB : AR 15 questions notées en 55 min, MK 15 questions notées
    en 31 min. Format papier : AR 30 questions en 36 min, MK 25 questions en
    24 min. Calculatrice interdite.
  - L'AFQT est calculé à partir de AR, MK, Word Knowledge (WK) et Paragraph
    Comprehension (PC) (page « Understanding ASVAB Scores »).
- **Notions mathématiques générales** : arithmétique, nombres, algèbre,
  géométrie et données du collège et du lycée, telles qu'on les trouve dans
  n'importe quel programme scolaire. Les compétences ci-dessous sont regroupées
  par domaine mathématique, pas selon le plan d'un guide de préparation.
- **Ce que ce document ne contient pas** : aucune question, ni réelle, ni
  inspirée d'une question connue, ni tirée d'un guide (March2Success,
  Peterson's, Kaplan, Dummies…). Chaque item du module partira d'une ligne de
  ce tableau, et son champ `source` portera l'identifiant de la compétence
  (par exemple `asvab-competency:AR-05`).

Colonne « Couverture » : concept existant de `curriculum_v1.json` qui couvre
déjà la compétence (réutilisé tel quel, son contenu anglais existe), ou
**à créer**. « Partiel » signifie que le concept existe mais que les contextes
ASVAB (unités américaines, argent, sans calculatrice) demandent des items en
plus.

## Arithmetic Reasoning (AR) — problèmes écrits d'arithmétique

| ID | Compétence | Types de problèmes visés | Couverture |
|---|---|---|---|
| AR-01 | Enchaîner plusieurs opérations sur des nombres entiers dans une situation | total puis partage, reste d'un stock, quantité restante après plusieurs retraits, interpréter un reste de division (arrondir au supérieur ou à l'inférieur selon la situation) | **à créer** `ar_multistep` |
| AR-02 | Prendre une fraction d'une quantité | part d'un groupe, fraction restante après deux prélèvements successifs | `frac_word_problems`, `frac_multiply_whole` (partiel) |
| AR-03 | Calculer avec l'argent et les décimaux | prix unitaire, coût de *n* articles, monnaie rendue, comparaison de deux offres | `unit_rate` (partiel) ; **à créer** `ar_money` |
| AR-04 | Utiliser les pourcentages dans un contexte | pourcentage d'une quantité, remise, taxe, pourboire, commission, quel pourcentage représente une partie | `percent`, `percent_change`, `sat_percent` |
| AR-05 | Calculer un intérêt simple | intérêt sur une durée en années ou en mois, capital ou taux manquant (I = Crt) | **à créer** `simple_interest` |
| AR-06 | Raisonner avec des rapports et des proportions | recette agrandie, mélange, partage selon un rapport, échelle d'un plan | `ratio_proportion`, `ratio_scale` |
| AR-07 | Raisonner avec des vitesses et des débits | distance–vitesse–durée, deux mobiles, débit de remplissage | `unit_rate`, `unit_speed`, `sat_rates` |
| AR-08 | Travail combiné | deux personnes ou machines qui travaillent ensemble, durée commune | **à créer** `work_rate` |
| AR-09 | Calculer et utiliser une moyenne | moyenne d'une série, valeur manquante pour atteindre une moyenne visée | **à créer** `mean_average` |
| AR-10 | Convertir des unités usuelles américaines | pieds / pouces / yards, livres / onces, gallons / quarts, heures / minutes dans un problème | `unit_conversion` (partiel : unités métriques) ; **à créer** `customary_units` |
| AR-11 | Traduire une situation en équation du premier degré | âge, nombre inconnu, deux quantités liées, forfait + coût par unité | `eq_word_problems`, `sat_linear` |
| AR-12 | Périmètre et aire dans une situation concrète | clôture, revêtement de sol, peinture, nombre de dalles | **à créer** (partagé avec MK-14) |
| AR-13 | Estimer et vérifier sans calculatrice | ordre de grandeur, choisir le résultat plausible | transversal : indices et micro-leçons, pas de concept dédié |

## Mathematics Knowledge (MK) — principes de mathématiques du lycée

| ID | Compétence | Types de problèmes visés | Couverture |
|---|---|---|---|
| MK-01 | Nombres : diviseurs, multiples, nombres premiers | PGCD, PPCM, décomposition en facteurs premiers, critères de divisibilité | `frac_simplify` (partiel) ; **à créer** `number_theory` |
| MK-02 | Entiers relatifs et priorités des opérations | calculs avec des négatifs, expression avec parenthèses et puissances, valeur absolue | `eq_negative` (partiel) ; **à créer** `integers_order_ops` |
| MK-03 | Fractions, décimaux et pourcentages : conversions et opérations | division de fractions, fraction ↔ décimal ↔ pourcentage, comparer et ranger | `frac_*`, `frac_decimal`, `percent` (partiel : division) |
| MK-04 | Puissances et notation scientifique | règles des exposants (produit, quotient, puissance de puissance, exposant nul ou négatif), écriture scientifique | `powers_of_ten` (partiel) ; **à créer** `exponent_rules` |
| MK-05 | Racines carrées | carrés parfaits, racine d'un carré parfait, encadrer une racine, simplifier √(a²b) | **à créer** `square_roots` |
| MK-06 | Expressions algébriques | évaluer une expression, réduire, développer (distributivité), factoriser par un facteur commun | `formula_rearrange` (partiel) ; **à créer** `algebraic_expressions` |
| MK-07 | Équations du premier degré | une ou deux étapes, coefficients négatifs ou fractionnaires | `eq_one_step`, `eq_two_step`, `eq_negative`, `eq_fraction_coeff` |
| MK-08 | Inéquations du premier degré | résoudre, sens de l'inégalité quand on multiplie ou divise par un négatif | **à créer** `linear_inequalities` |
| MK-09 | Systèmes de deux équations | substitution, situation à deux inconnues | `system_substitution`, `sat_systems` |
| MK-10 | Fonctions affines et plan repéré | pente, ordonnée à l'origine, point sur une droite | `slope_proportional`, `linear_function` |
| MK-11 | Équations du second degré simples | x² = k, produit nul, factoriser un trinôme à coefficients entiers | **à créer** `quadratics_basic` (niveau ASVAB : factorisation simple de x² + bx + c = 0, racines carrées directes, évaluation) |
| MK-12 | Angles | complémentaires, supplémentaires, opposés par le sommet, somme des angles d'un triangle, angles formés par une sécante et deux parallèles | **à créer** `angles` |
| MK-13 | Triangles et théorème de Pythagore | type de triangle, côté manquant d'un triangle rectangle, triplets entiers | **à créer** `pythagorean` |
| MK-14 | Périmètre et aire des polygones | rectangle, carré, triangle, parallélogramme, trapèze, figures composées | **à créer** `perimeter_area` |
| MK-15 | Cercle | rayon et diamètre, circonférence, aire (réponse en π ou avec 3,14) | **à créer** `circles` |
| MK-16 | Volume des solides | pavé droit, cube, cylindre ; effet d'un agrandissement | `volume_conversion` (partiel : conversions) ; **à créer** `volume_solids` |
| MK-17 | Probabilités simples et statistiques | probabilité d'un événement, médiane, mode, étendue | `mean_average` (AR-09) pour la moyenne ; **à créer** `probability_basic` |

## Récapitulatif

- **Réutilisés** (contenu anglais existant) : 26 concepts cités nommément,
  plus les autres concepts de fractions (`frac_*`).
- **À créer** : 19 concepts, dont `quadratics_basic` ;
  `perimeter_area` sert à la fois AR-12 et MK-14.
- **Transversal** : AR-13 (estimation sans calculatrice).
