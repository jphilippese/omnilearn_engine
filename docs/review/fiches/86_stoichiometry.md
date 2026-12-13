# Fiche de relecture — 86 · `stoichiometry` — Stœchiométrie simple (2 H₂ + O₂ → 2 H₂O)

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 6 (brouillons : 6, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept stoichiometry
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept stoichiometry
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept stoichiometry --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept stoichiometry --consent
```

## Contenu à relire

### 86 · `stoichiometry` — Stœchiométrie simple (2 H₂ + O₂ → 2 H₂O)

- EN : Simple stoichiometry (2 H₂ + O₂ → 2 H₂O) · ES : Estequiometría simple (2 H₂ + O₂ → 2 H₂O)
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

#### Micro-leçon · brouillon

- Idée clé
  - EN : The coefficients of a balanced equation give the mole ratio: 2 H₂ + O₂ → 2 H₂O means 2 mol of H₂ react with 1 mol of O₂ to give 2 mol of H₂O.
  - FR : Les coefficients d'une équation équilibrée donnent le rapport des moles : 2 H₂ + O₂ → 2 H₂O signifie que 2 mol de H₂ réagissent avec 1 mol de O₂ pour donner 2 mol de H₂O.
  - ES : Los coeficientes de una ecuación ajustada dan la proporción de moles: 2 H₂ + O₂ → 2 H₂O significa que 2 mol de H₂ reaccionan con 1 mol de O₂ para dar 2 mol de H₂O.
- Analogie
  - EN : A sandwich recipe: 2 slices of bread + 1 slice of cheese give 1 sandwich.
  - FR : Une recette de sandwich : 2 tranches de pain + 1 tranche de fromage donnent 1 sandwich.
  - ES : Una receta de sándwich: 2 rebanadas de pan + 1 loncha de queso dan 1 sándwich.
- Exemple
  - EN : N₂ + 3 H₂ → 2 NH₃. How many moles of NH₃ form from 6.00 mol of H₂?
  - FR : N₂ + 3 H₂ → 2 NH₃. Combien de moles de NH₃ se forment à partir de 6,00 mol de H₂ ?
  - ES : N₂ + 3 H₂ → 2 NH₃. ¿Cuántos moles de NH₃ se forman a partir de 6,00 mol de H₂?
- Étape 1 : `\frac{2\text{ mol NH}_3}{3\text{ mol H}_2}`
  - EN : Ratio from the coefficients: 2 mol of NH₃ for 3 mol of H₂.
  - FR : Rapport donné par les coefficients : 2 mol de NH₃ pour 3 mol de H₂.
  - ES : Proporción según los coeficientes: 2 mol de NH₃ por cada 3 mol de H₂.
- Étape 2 : `6.00\text{ mol H}_2 \times \frac{2\text{ mol NH}_3}{3\text{ mol H}_2}`
  - EN : Multiply: the moles of H₂ cancel.
  - FR : Multiplie : les moles de H₂ se simplifient.
  - ES : Multiplica: los moles de H₂ se simplifican.
- Étape 3 : `= 4.00\text{ mol NH}_3`
  - EN : 4.00 mol of NH₃ form.
  - FR : Il se forme 4,00 mol de NH₃.
  - ES : Se forman 4,00 mol de NH₃.
- Piège : ~~`6.00\text{ mol H}_2 \rightarrow 6.00\text{ mol NH}_3`~~
  - EN : Using a 1 to 1 ratio and forgetting the coefficients.
  - FR : Utiliser un rapport 1 pour 1 en oubliant les coefficients.
  - ES : Usar una proporción 1 a 1 y olvidar los coeficientes.
- Correction : `6.00 \times \frac{2}{3} = 4.00\text{ mol NH}_3`
  - EN : Always read the ratio from the balanced equation.
  - FR : Lis toujours le rapport dans l'équation équilibrée.
  - ES : Lee siempre la proporción en la ecuación ajustada.
- [ ] Leçon approuvée

#### `stoichiometry_place` · PLACEMENT · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. How many moles of water form from 2.00 mol of O₂?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. Combien de moles d'eau se forment à partir de 2,00 mol de O₂ ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. ¿Cuántos moles de agua se forman a partir de 2,00 mol de O₂?
- Réponse attendue : **4.00 mol H₂O**
- Démarche : 2.00 mol O₂ × (2 mol H₂O / 1 mol O₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `stoichiometry_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. How many moles of water form from 1.50 mol of O₂?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. Combien de moles d'eau se forment à partir de 1,50 mol de O₂ ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. ¿Cuántos moles de agua se forman a partir de 1,50 mol de O₂?
- Réponse attendue : **3.00 mol H₂O**
- Démarche : 1.50 mol O₂ × (2 mol H₂O / 1 mol O₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `stoichiometry_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. How many moles of water form from 3.00 mol of O₂?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. Combien de moles d'eau se forment à partir de 3,00 mol de O₂ ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. ¿Cuántos moles de agua se forman a partir de 3,00 mol de O₂?
- Réponse attendue : **6.00 mol H₂O**
- Démarche : 3.00 mol O₂ × (2 mol H₂O / 1 mol O₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `stoichiometry_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. How many moles of O₂ react with 4.00 mol of H₂?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. Combien de moles de O₂ réagissent avec 4,00 mol de H₂ ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. ¿Cuántos moles de O₂ reaccionan con 4,00 mol de H₂?
- Réponse attendue : **2.00 mol O₂**
- Démarche : 4.00 mol H₂ × (1 mol O₂ / 2 mol H₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `stoichiometry_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. What mass of water forms from 4.032 g of H₂ (H₂: 2.016 g/mol, H₂O: 18.02 g/mol)?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. Quelle masse d'eau se forme à partir de 4,032 g de H₂ (H₂ : 2,016 g/mol, H₂O : 18,02 g/mol) ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. ¿Qué masa de agua se forma a partir de 4,032 g de H₂ (H₂: 2,016 g/mol, H₂O: 18,02 g/mol)?
- Réponse attendue : **36.04 g H₂O**
- Démarche : 4.032 g H₂ × (1 mol H₂ / 2.016 g H₂) × (2 mol H₂O / 2 mol H₂) × (18.02 g H₂O / 1 mol H₂O)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `stoichiometry_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : Reaction: 2 H₂ + O₂ → 2 H₂O. How many moles of water form from 5.00 mol of H₂?
- FR : Réaction : 2 H₂ + O₂ → 2 H₂O. Combien de moles d'eau se forment à partir de 5,00 mol de H₂ ?
- ES : Reacción: 2 H₂ + O₂ → 2 H₂O. ¿Cuántos moles de agua se forman a partir de 5,00 mol de H₂?
- Réponse attendue : **5.00 mol H₂O**
- Démarche : 5.00 mol H₂ × (2 mol H₂O / 2 mol H₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

