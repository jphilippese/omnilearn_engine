# Fiche de relecture — 87 · `limiting_reagent` — Réactif limitant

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept limiting_reagent
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept limiting_reagent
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept limiting_reagent --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept limiting_reagent --consent
```

## Contenu à relire

### 87 · `limiting_reagent` — Réactif limitant

- EN : Limiting reagent · ES : Reactivo limitante
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

#### Micro-leçon · brouillon

- Idée clé
  - EN : The limiting reagent runs out first and decides how much product forms. Compare what each reactant needs with what is available.
  - FR : Le réactif limitant s'épuise en premier et fixe la quantité de produit formé. Compare ce dont chaque réactif a besoin avec ce qui est disponible.
  - ES : El reactivo limitante se agota primero y fija cuánto producto se forma. Compara lo que necesita cada reactivo con lo que hay disponible.
- Analogie
  - EN : With 10 slices of bread and 3 slices of cheese, you make only 3 sandwiches: the cheese is limiting.
  - FR : Avec 10 tranches de pain et 3 tranches de fromage, on ne fait que 3 sandwichs : le fromage est limitant.
  - ES : Con 10 rebanadas de pan y 3 lonchas de queso solo haces 3 sándwiches: el queso es el limitante.
- Exemple
  - EN : 2 H₂ + O₂ → 2 H₂O with 4.00 mol of H₂ and 3.00 mol of O₂. How much water forms?
  - FR : 2 H₂ + O₂ → 2 H₂O avec 4,00 mol de H₂ et 3,00 mol de O₂. Quelle quantité d'eau se forme ?
  - ES : 2 H₂ + O₂ → 2 H₂O con 4,00 mol de H₂ y 3,00 mol de O₂. ¿Cuánta agua se forma?
- Étape 1 : `4.00\text{ mol H}_2 \times \frac{1\text{ mol O}_2}{2\text{ mol H}_2} = 2.00\text{ mol O}_2`
  - EN : 4.00 mol of H₂ need 2.00 mol of O₂ (ratio 2 to 1).
  - FR : 4,00 mol de H₂ demandent 2,00 mol de O₂ (rapport 2 pour 1).
  - ES : 4,00 mol de H₂ necesitan 2,00 mol de O₂ (proporción 2 a 1).
- Étape 2 : `2.00 < 3.00`
  - EN : There are 3.00 mol of O₂, more than needed: H₂ runs out first, it is the limiting reagent.
  - FR : On dispose de 3,00 mol de O₂, plus que nécessaire : H₂ s'épuise en premier, c'est le réactif limitant.
  - ES : Hay 3,00 mol de O₂, más de lo necesario: el H₂ se agota primero, es el reactivo limitante.
- Étape 3 : `4.00\text{ mol H}_2 \times \frac{2\text{ mol H}_2\text{O}}{2\text{ mol H}_2} = 4.00\text{ mol H}_2\text{O}`
  - EN : Calculate from H₂: 2 mol of H₂O for 2 mol of H₂, so 4.00 mol of water.
  - FR : Calcule à partir de H₂ : 2 mol de H₂O pour 2 mol de H₂, donc 4,00 mol d'eau.
  - ES : Calcula a partir del H₂: 2 mol de H₂O por cada 2 mol de H₂, así que 4,00 mol de agua.
- Piège : ~~`3.00 < 4.00 \;\Rightarrow\; \text{O}_2`~~
  - EN : Choosing the reactant with the smaller number of moles as the limiting reagent.
  - FR : Choisir comme réactif limitant celui qui a le moins de moles.
  - ES : Elegir como limitante el reactivo con menos moles.
- Correction : `2.00 < 3.00 \;\Rightarrow\; \text{H}_2`
  - EN : Compare with the needs given by the coefficients, not the raw numbers.
  - FR : Compare avec les besoins donnés par les coefficients, pas avec les nombres bruts.
  - ES : Compara con lo que piden los coeficientes, no con los números sin más.
- [ ] Leçon approuvée

#### `limiting_reagent_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. 4.00 mol H₂ and 3.00 mol O₂ react. 4.00 mol H₂ only needs 2.00 mol O₂, so H₂ is limiting. Starting from H₂, how many mol of H₂O form?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. 4,00 mol de H₂ et 3,00 mol de O₂ réagissent. 4,00 mol de H₂ n'ont besoin que de 2,00 mol de O₂ : H₂ est limitant. En partant de H₂, combien de mol de H₂O se forment ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. Reaccionan 4,00 mol de H₂ y 3,00 mol de O₂. 4,00 mol de H₂ solo necesitan 2,00 mol de O₂: H₂ es limitante. Partiendo de H₂, ¿cuántos mol de H₂O se forman?
- Réponse attendue : **4.00 mol H₂O**
- Démarche : 4.00 mol H₂ × (2 mol H₂O / 2 mol H₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `limiting_reagent_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. 5.00 mol H₂ and 1.50 mol O₂ react. 1.50 mol O₂ needs 3.00 mol H₂: O₂ runs out first. Starting from O₂, how many mol of H₂O form?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. 5,00 mol de H₂ et 1,50 mol de O₂ réagissent. 1,50 mol de O₂ demande 3,00 mol de H₂ : O₂ s'épuise d'abord. En partant de O₂, combien de mol de H₂O se forment ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. Reaccionan 5,00 mol de H₂ y 1,50 mol de O₂. 1,50 mol de O₂ necesita 3,00 mol de H₂: el O₂ se agota primero. Partiendo de O₂, ¿cuántos mol de H₂O se forman?
- Réponse attendue : **3.00 mol H₂O**
- Démarche : 1.50 mol O₂ × (2 mol H₂O / 1 mol O₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `limiting_reagent_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. 1.00 mol H₂ reacts with 1.00 mol O₂; H₂ is limiting. What mass of water forms (3 significant figures)?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. 1,00 mol de H₂ réagit avec 1,00 mol de O₂ ; H₂ est limitant. Quelle masse d'eau se forme (3 chiffres significatifs) ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. 1,00 mol de H₂ reacciona con 1,00 mol de O₂; el H₂ es limitante. ¿Qué masa de agua se forma (3 cifras significativas)?
- Réponse attendue : **18.0 g H₂O**
- Démarche : 1.00 mol H₂ × (2 mol H₂O / 2 mol H₂) × (18.02 g H₂O / 1 mol H₂O)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `limiting_reagent_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. 6.00 mol H₂ and 2.50 mol O₂ react; O₂ is limiting. Starting from O₂, how many mol of H₂O form?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. 6,00 mol de H₂ et 2,50 mol de O₂ réagissent ; O₂ est limitant. En partant de O₂, combien de mol de H₂O se forment ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. Reaccionan 6,00 mol de H₂ y 2,50 mol de O₂; el O₂ es limitante. Partiendo de O₂, ¿cuántos mol de H₂O se forman?
- Réponse attendue : **5.00 mol H₂O**
- Démarche : 2.50 mol O₂ × (2 mol H₂O / 1 mol O₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `limiting_reagent_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. 3.00 mol H₂ and 2.00 mol O₂ react; H₂ is limiting. Starting from H₂, how many mol of H₂O form?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. 3,00 mol de H₂ et 2,00 mol de O₂ réagissent ; H₂ est limitant. En partant de H₂, combien de mol de H₂O se forment ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. Reaccionan 3,00 mol de H₂ y 2,00 mol de O₂; el H₂ es limitante. Partiendo de H₂, ¿cuántos mol de H₂O se forman?
- Réponse attendue : **3.00 mol H₂O**
- Démarche : 3.00 mol H₂ × (2 mol H₂O / 2 mol H₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

