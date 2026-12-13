# Fiche de relecture — 82 · `molar_mass_other` — Masse molaire d'autres composés (H₂O, CO₂)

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept molar_mass_other
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept molar_mass_other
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept molar_mass_other --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept molar_mass_other --consent
```

## Contenu à relire

### 82 · `molar_mass_other` — Masse molaire d'autres composés (H₂O, CO₂)

- EN : Molar mass of other compounds (H₂O, CO₂) · ES : Masa molar de otros compuestos (H₂O, CO₂)
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

#### Micro-leçon · brouillon

- Idée clé
  - EN : The molar mass of a compound is the sum of the molar masses of all its atoms: for H₂O, 2 × 1.008 + 16.00 = 18.02 g/mol.
  - FR : La masse molaire d'un composé est la somme des masses molaires de tous ses atomes : pour H₂O, 2 × 1,008 + 16,00 = 18,02 g/mol.
  - ES : La masa molar de un compuesto es la suma de las masas molares de todos sus átomos: para H₂O, 2 × 1,008 + 16,00 = 18,02 g/mol.
- Analogie
  - EN : The price of a basket is the sum of the prices of everything inside it.
  - FR : Le prix d'un panier, c'est la somme des prix de tout ce qu'il contient.
  - ES : El precio de una cesta es la suma de los precios de todo lo que contiene.
- Exemple
  - EN : How many moles are there in 88.02 g of CO₂? (C = 12.01 g/mol, O = 16.00 g/mol)
  - FR : Combien de moles y a-t-il dans 88,02 g de CO₂ ? (C = 12,01 g/mol, O = 16,00 g/mol)
  - ES : ¿Cuántos moles hay en 88,02 g de CO₂? (C = 12,01 g/mol, O = 16,00 g/mol)
- Étape 1 : `M = 12.01 + 2 \times 16.00 = 44.01\,\text{g/mol}`
  - EN : Molar mass of CO₂: one carbon and two oxygens, 12.01 + 2 × 16.00 = 44.01 g/mol.
  - FR : Masse molaire de CO₂ : un carbone et deux oxygènes, 12,01 + 2 × 16,00 = 44,01 g/mol.
  - ES : Masa molar del CO₂: un carbono y dos oxígenos, 12,01 + 2 × 16,00 = 44,01 g/mol.
- Étape 2 : `n = \frac{88.02\text{ g}}{44.01\text{ g/mol}}`
  - EN : n = m / M.
  - FR : n = m / M.
  - ES : n = m / M.
- Étape 3 : `n = 2.000\text{ mol}`
  - EN : n = 2.000 mol.
  - FR : n = 2,000 mol.
  - ES : n = 2,000 mol.
- Piège : ~~`M = 12.01 + 16.00 = 28.01`~~
  - EN : Forgetting the subscript and counting only one oxygen in CO₂.
  - FR : Oublier l'indice et ne compter qu'un oxygène dans CO₂.
  - ES : Olvidar el subíndice y contar solo un oxígeno en el CO₂.
- Correction : `M = 12.01 + 2 \times 16.00 = 44.01`
  - EN : Multiply each atom's molar mass by its subscript.
  - FR : Multiplie la masse molaire de chaque atome par son indice.
  - ES : Multiplica la masa molar de cada átomo por su subíndice.
- [ ] Leçon approuvée

#### `molar_mass_other_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 2.00 mol of H₂O (M = 18.02 g/mol)?
- FR : Quelle est la masse de 2,00 mol de H₂O (M = 18,02 g/mol) ?
- ES : ¿Cuál es la masa de 2,00 mol de H₂O (M = 18,02 g/mol)?
- Réponse attendue : **36.0 g H₂O**
- Démarche : 2.00 mol H₂O × (18.02 g H₂O / 1 mol H₂O)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `molar_mass_other_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles of water are in 36.04 g of H₂O (M = 18.02 g/mol)?
- FR : Combien de moles d'eau y a-t-il dans 36,04 g de H₂O (M = 18,02 g/mol) ?
- ES : ¿Cuántos moles de agua hay en 36,04 g de H₂O (M = 18,02 g/mol)?
- Réponse attendue : **2.000 mol H₂O**
- Démarche : 36.04 g H₂O × (1 mol H₂O / 18.02 g H₂O)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `molar_mass_other_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 0.500 mol of CO₂ (M = 44.01 g/mol)?
- FR : Quelle est la masse de 0,500 mol de CO₂ (M = 44,01 g/mol) ?
- ES : ¿Cuál es la masa de 0,500 mol de CO₂ (M = 44,01 g/mol)?
- Réponse attendue : **22.0 g CO₂**
- Démarche : 0.500 mol CO₂ × (44.01 g CO₂ / 1 mol CO₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `molar_mass_other_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles are in 11.0 g of CO₂ (M = 44.01 g/mol)?
- FR : Combien de moles y a-t-il dans 11,0 g de CO₂ (M = 44,01 g/mol) ?
- ES : ¿Cuántos moles hay en 11,0 g de CO₂ (M = 44,01 g/mol)?
- Réponse attendue : **0.250 mol CO₂**
- Démarche : 11.0 g CO₂ × (1 mol CO₂ / 44.01 g CO₂)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `molar_mass_other_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles are in 9.01 g of H₂O (M = 18.02 g/mol)?
- FR : Combien de moles y a-t-il dans 9,01 g de H₂O (M = 18,02 g/mol) ?
- ES : ¿Cuántos moles hay en 9,01 g de H₂O (M = 18,02 g/mol)?
- Réponse attendue : **0.500 mol H₂O**
- Démarche : 9.01 g H₂O × (1 mol H₂O / 18.02 g H₂O)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

