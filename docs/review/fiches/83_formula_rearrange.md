# Fiche de relecture — 83 · `formula_rearrange` — Construire et transformer une formule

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept formula_rearrange
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept formula_rearrange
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept formula_rearrange --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept formula_rearrange --consent
```

## Contenu à relire

### 83 · `formula_rearrange` — Construire et transformer une formule

- EN : Building and rearranging formulas · ES : Construir y despejar fórmulas
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

#### Micro-leçon · brouillon

- Idée clé
  - EN : To isolate a variable in a formula, use the same balance moves as in an equation: multiply or divide both sides by the same quantity.
  - FR : Pour isoler une grandeur dans une formule, utilise les mêmes gestes que pour une équation : multiplie ou divise les deux membres par la même grandeur.
  - ES : Para despejar una magnitud de una fórmula, usa los mismos pasos que en una ecuación: multiplica o divide los dos miembros por la misma magnitud.
- Analogie
  - EN : A formula is a recipe you can read in any direction.
  - FR : Une formule est une recette qu'on peut lire dans tous les sens.
  - ES : Una fórmula es una receta que se puede leer en cualquier sentido.
- Exemple
  - EN : Isolate the volume V in ρ = m / V.
  - FR : Isole le volume V dans ρ = m / V.
  - ES : Despeja el volumen V en ρ = m / V.
- Étape 1 : `\rho \times V = m`
  - EN : Multiply both sides by V.
  - FR : Multiplie les deux membres par V.
  - ES : Multiplica los dos miembros por V.
- Étape 2 : `V = \frac{m}{\rho}`
  - EN : Divide both sides by the density ρ.
  - FR : Divise les deux membres par la masse volumique ρ.
  - ES : Divide los dos miembros entre la densidad ρ.
- Étape 3 : `\frac{\text{g}}{\text{g/mL}} = \text{mL}`
  - EN : Check with the units: grams divided by grams per millilitre gives millilitres, a volume.
  - FR : Vérifie avec les unités : des grammes divisés par des grammes par millilitre donnent des millilitres, un volume.
  - ES : Comprueba con las unidades: gramos entre gramos por mililitro dan mililitros, un volumen.
- Piège : ~~`V = \frac{\rho}{m}`~~
  - EN : Turning the formula upside down: V = ρ / m.
  - FR : Renverser la formule : V = ρ / m.
  - ES : Dar la vuelta a la fórmula: V = ρ / m.
- Correction : `V = \frac{m}{\rho}`
  - EN : Check with simple numbers: 10 g at 2 g/mL fills 5 mL, so V = m / ρ.
  - FR : Vérifie avec des nombres simples : 10 g à 2 g/mL occupent 5 mL, donc V = m / ρ.
  - ES : Comprueba con números sencillos: 10 g a 2 g/mL ocupan 5 mL, así que V = m / ρ.
- [ ] Leçon approuvée

#### `formula_pre` · PRE_TEST · FORMULA_REBUILDER · brouillon

- EN : Moles from a mass: build the formula for n.
- FR : Moles à partir d'une masse : construis la formule de n.
- ES : Moles a partir de una masa: construye la fórmula de n.
- Réponse attendue : **n = m / M**
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `formula_001` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : A solution's concentration: build the formula for C.
- FR : Concentration d'une solution : construis la formule de C.
- ES : Concentración de una disolución: construye la fórmula de C.
- Réponse attendue : **C = n / V**
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `formula_002` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : You know n and M. Isolate m in n = m / M.
- FR : Tu connais n et M. Isole m dans n = m / M.
- ES : Conoces n y M. Despeja m en n = m / M.
- Réponse attendue : **m = n × M**
- Démarche : n = m / M → m = n × M
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `formula_003` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : You know the mass and the density. Isolate V in ρ = m / V.
- FR : Tu connais la masse et la masse volumique. Isole V dans ρ = m / V.
- ES : Conoces la masa y la densidad. Despeja V en ρ = m / V.
- Réponse attendue : **V = m / ρ**
- Démarche : ρ = m / V → V = m / ρ
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `formula_post` · POST_TEST · FORMULA_REBUILDER · brouillon

- EN : Isolate n in C = n / V.
- FR : Isole n dans C = n / V.
- ES : Despeja n en C = n / V.
- Réponse attendue : **n = C × V**
- Démarche : C = n / V → n = C × V
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `formula_j7` · J_PLUS_7 · FORMULA_REBUILDER · brouillon

- EN : Isolate t in v = d / t.
- FR : Isole t dans v = d / t.
- ES : Despeja t en v = d / t.
- Réponse attendue : **t = d / v**
- Démarche : v = d / t → t = d / v
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

