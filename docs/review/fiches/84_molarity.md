# Fiche de relecture — 84 · `molarity` — Concentration molaire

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept molarity
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept molarity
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept molarity --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept molarity --consent
```

## Contenu à relire

### 84 · `molarity` — Concentration molaire

- EN : Molar concentration · ES : Concentración molar
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

#### Micro-leçon · brouillon

- Idée clé
  - EN : Molar concentration C = n / V, in mol/L: the moles of solute per litre of solution. So n = C × V.
  - FR : La concentration molaire C = n / V, en mol/L : les moles de soluté par litre de solution. Donc n = C × V.
  - ES : La concentración molar C = n / V, en mol/L: los moles de soluto por litro de disolución. Así, n = C × V.
- Analogie
  - EN : Sugar in lemonade: the same spoons of sugar in less water make it sweeter.
  - FR : Le sucre dans une limonade : les mêmes cuillères de sucre dans moins d'eau la rendent plus sucrée.
  - ES : El azúcar en una limonada: las mismas cucharadas de azúcar en menos agua la hacen más dulce.
- Exemple
  - EN : How many moles of sugar are in 400 mL of a 0.250 mol/L solution?
  - FR : Combien de moles de sucre y a-t-il dans 400 mL d'une solution à 0,250 mol/L ?
  - ES : ¿Cuántos moles de azúcar hay en 400 mL de una disolución de 0,250 mol/L?
- Étape 1 : `400\text{ mL} = 0.400\text{ L}`
  - EN : Convert the volume into litres: 400 mL = 0.400 L.
  - FR : Convertis le volume en litres : 400 mL = 0,400 L.
  - ES : Convierte el volumen a litros: 400 mL = 0,400 L.
- Étape 2 : `n = 0.250\,\frac{\text{mol}}{\text{L}} \times 0.400\text{ L}`
  - EN : n = C × V: the litres cancel.
  - FR : n = C × V : les litres se simplifient.
  - ES : n = C × V: los litros se simplifican.
- Étape 3 : `n = 0.100\text{ mol}`
  - EN : n = 0.100 mol.
  - FR : n = 0,100 mol.
  - ES : n = 0,100 mol.
- Piège : ~~`0.250 \times 400 = 100\text{ mol}`~~
  - EN : Using millilitres directly with a concentration in mol/L.
  - FR : Utiliser directement des millilitres avec une concentration en mol/L.
  - ES : Usar directamente mililitros con una concentración en mol/L.
- Correction : `0.250 \times 0.400 = 0.100\text{ mol}`
  - EN : Convert mL into L before multiplying.
  - FR : Convertis les mL en L avant de multiplier.
  - ES : Convierte los mL a L antes de multiplicar.
- [ ] Leçon approuvée

#### `molarity_pre` · PRE_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles of NaCl are in 2.00 L of a 0.150 mol/L solution?
- FR : Combien de moles de NaCl y a-t-il dans 2,00 L d'une solution à 0,150 mol/L ?
- ES : ¿Cuántos moles de NaCl hay en 2,00 L de una disolución de 0,150 mol/L?
- Réponse attendue : **0.300 mol NaCl**
- Démarche : 2.00 L × (0.150 mol NaCl / 1 L)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `molarity_001` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles of NaCl are in 250 mL of a 0.100 mol/L solution? Give 3 significant figures.
- FR : Combien de moles de NaCl y a-t-il dans 250 mL d'une solution à 0,100 mol/L ? Donne 3 chiffres significatifs.
- ES : ¿Cuántos moles de NaCl hay en 250 mL de una disolución de 0,100 mol/L? Da 3 cifras significativas.
- Réponse attendue : **0.0250 mol NaCl**
- Démarche : 250 mL × (1 L / 1000 mL) × (0.100 mol NaCl / 1 L)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `molarity_002` · PRACTICE · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles of NaCl are in 0.500 L of a 2.00 mol/L solution?
- FR : Combien de moles de NaCl y a-t-il dans 0,500 L d'une solution à 2,00 mol/L ?
- ES : ¿Cuántos moles de NaCl hay en 0,500 L de una disolución de 2,00 mol/L?
- Réponse attendue : **1.00 mol NaCl**
- Démarche : 0.500 L × (2.00 mol NaCl / 1 L)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `molarity_post` · POST_TEST · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles of NaCl are in 400 mL of a 0.250 mol/L solution?
- FR : Combien de moles de NaCl y a-t-il dans 400 mL d'une solution à 0,250 mol/L ?
- ES : ¿Cuántos moles de NaCl hay en 400 mL de una disolución de 0,250 mol/L?
- Réponse attendue : **0.100 mol NaCl**
- Démarche : 400 mL × (1 L / 1000 mL) × (0.250 mol NaCl / 1 L)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `molarity_j7` · J_PLUS_7 · DIMENSIONAL_ANALYSIS_BUILDER · brouillon

- EN : How many moles of NaCl are in 0.750 L of a 0.200 mol/L solution?
- FR : Combien de moles de NaCl y a-t-il dans 0,750 L d'une solution à 0,200 mol/L ?
- ES : ¿Cuántos moles de NaCl hay en 0,750 L de una disolución de 0,200 mol/L?
- Réponse attendue : **0.150 mol NaCl**
- Démarche : 0.750 L × (0.200 mol NaCl / 1 L)
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

