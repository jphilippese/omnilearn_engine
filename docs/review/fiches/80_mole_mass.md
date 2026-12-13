# Fiche de relecture — 80 · `mole_mass` — Moles et grammes (NaCl)

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 7 (brouillons : 7, vérifiés par le fondateur : 0, relus par un enseignant : 0)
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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept mole_mass
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept mole_mass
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept mole_mass --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept mole_mass --consent
```

## Contenu à relire

### 80 · `mole_mass` — Moles et grammes (NaCl)

- EN : Moles and grams (NaCl) · ES : Moles y gramos (NaCl)
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

#### Micro-leçon · brouillon

- Idée clé
  - EN : The mole counts particles in packs. The molar mass M (in g/mol) converts between moles and grams: m = n × M and n = m / M.
  - FR : La mole compte les particules par paquets. La masse molaire M (en g/mol) fait le lien entre moles et grammes : m = n × M et n = m / M.
  - ES : El mol cuenta partículas por paquetes. La masa molar M (en g/mol) relaciona moles y gramos: m = n × M y n = m / M.
- Analogie
  - EN : Like buying eggs by the dozen: count the dozens, then multiply by the mass of one dozen.
  - FR : Comme acheter des œufs à la douzaine : on compte les douzaines, puis on multiplie par la masse d'une douzaine.
  - ES : Como comprar huevos por docenas: cuentas las docenas y multiplicas por la masa de una docena.
- Exemple
  - EN : What is the mass of 0.250 mol of NaCl (M = 58.44 g/mol)?
  - FR : Quelle est la masse de 0,250 mol de NaCl (M = 58,44 g/mol) ?
  - ES : ¿Cuál es la masa de 0,250 mol de NaCl (M = 58,44 g/mol)?
- Étape 1 : `m = n \times M`
  - EN : We want a mass: m = n × M.
  - FR : On cherche une masse : m = n × M.
  - ES : Buscamos una masa: m = n × M.
- Étape 2 : `m = 0.250\text{ mol} \times 58.44\,\frac{\text{g}}{\text{mol}}`
  - EN : Replace the values: the moles cancel.
  - FR : Remplace par les valeurs : les moles se simplifient.
  - ES : Sustituye los valores: los moles se simplifican.
- Étape 3 : `m = 14.61\text{ g} \approx 14.6\text{ g}`
  - EN : m = 14.61 g, which is 14.6 g with 3 significant figures.
  - FR : m = 14,61 g, soit 14,6 g avec 3 chiffres significatifs.
  - ES : m = 14,61 g, es decir, 14,6 g con 3 cifras significativas.
- Piège : ~~`0.250 \div 58.44 \approx 0.00428`~~
  - EN : Dividing by the molar mass when looking for a mass.
  - FR : Diviser par la masse molaire quand on cherche une masse.
  - ES : Dividir entre la masa molar cuando se busca una masa.
- Correction : `0.250 \times 58.44 \approx 14.6\text{ g}`
  - EN : Check the units: mol × g/mol gives g.
  - FR : Vérifie les unités : mol × g/mol donne des g.
  - ES : Comprueba las unidades: mol × g/mol da g.
- [ ] Leçon approuvée

#### `mole_mass_place` · PLACEMENT · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 3.00 mol of NaCl (M = 58.44 g/mol)?
- FR : Quelle est la masse de 3,00 mol de NaCl (M = 58,44 g/mol) ?
- ES : ¿Cuál es la masa de 3,00 mol de NaCl (M = 58,44 g/mol)?
- Réponse attendue : **175 g NaCl**
- Démarche : 3.00 mol NaCl × (58.44 g NaCl / 1 mol NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `mole_mass_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 1.00 mol of NaCl (M = 58.44 g/mol)?
- FR : Quelle est la masse de 1,00 mol de NaCl (M = 58,44 g/mol) ?
- ES : ¿Cuál es la masa de 1,00 mol de NaCl (M = 58,44 g/mol)?
- Réponse attendue : **58.4 g NaCl**
- Démarche : 1.00 mol NaCl × (58.44 g NaCl / 1 mol NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `mole_mass_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 2.50 mol of sodium chloride (NaCl, M = 58.44 g/mol)?
- FR : Quelle est la masse de 2,50 mol de chlorure de sodium (NaCl, M = 58,44 g/mol) ?
- ES : ¿Cuál es la masa de 2,50 mol de cloruro de sodio (NaCl, M = 58,44 g/mol)?
- Réponse attendue : **146 g NaCl**
- Démarche : 2.50 mol NaCl × (58.44 g NaCl / 1 mol NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `mole_mass_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles are in 29.22 g of NaCl (M = 58.44 g/mol)?
- FR : Combien de moles y a-t-il dans 29,22 g de NaCl (M = 58,44 g/mol) ?
- ES : ¿Cuántos moles hay en 29,22 g de NaCl (M = 58,44 g/mol)?
- Réponse attendue : **0.5000 mol NaCl**
- Démarche : 29.22 g NaCl × (1 mol NaCl / 58.44 g NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `mole_mass_003` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : A bag holds 0.117 kg of NaCl. How many moles of NaCl is that (M = 58.44 g/mol)?
- FR : Un sachet contient 0,117 kg de NaCl. Combien de moles de NaCl cela représente-t-il (M = 58,44 g/mol) ?
- ES : Una bolsa contiene 0,117 kg de NaCl. ¿Cuántos moles de NaCl son (M = 58,44 g/mol)?
- Réponse attendue : **2.00 mol NaCl**
- Démarche : 0.117 kg NaCl × (1000 g NaCl / 1 kg NaCl) × (1 mol NaCl / 58.44 g NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `mole_mass_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles are in 87.66 g of NaCl (M = 58.44 g/mol)?
- FR : Combien de moles y a-t-il dans 87,66 g de NaCl (M = 58,44 g/mol) ?
- ES : ¿Cuántos moles hay en 87,66 g de NaCl (M = 58,44 g/mol)?
- Réponse attendue : **1.500 mol NaCl**
- Démarche : 87.66 g NaCl × (1 mol NaCl / 58.44 g NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `mole_mass_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : What is the mass of 0.250 mol of NaCl (M = 58.44 g/mol)?
- FR : Quelle est la masse de 0,250 mol de NaCl (M = 58,44 g/mol) ?
- ES : ¿Cuál es la masa de 0,250 mol de NaCl (M = 58,44 g/mol)?
- Réponse attendue : **14.6 g NaCl**
- Démarche : 0.250 mol NaCl × (58.44 g NaCl / 1 mol NaCl)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

