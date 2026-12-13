# Fiche de relecture — 89 · `dilution` — Dilution (C₁V₁ = C₂V₂)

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept dilution
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept dilution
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept dilution --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept dilution --consent
```

## Contenu à relire

### 89 · `dilution` — Dilution (C₁V₁ = C₂V₂)

- EN : Dilution (C₁V₁ = C₂V₂) · ES : Dilución (C₁V₁ = C₂V₂)
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

#### Micro-leçon · brouillon

- Idée clé
  - EN : When you dilute, the amount of solute does not change: C₁V₁ = C₂V₂. Isolate the unknown.
  - FR : Quand on dilue, la quantité de soluté ne change pas : C₁V₁ = C₂V₂. On isole l'inconnue.
  - ES : Al diluir, la cantidad de soluto no cambia: C₁V₁ = C₂V₂. Se despeja la incógnita.
- Analogie
  - EN : Adding water to fruit syrup: the same syrup, more water, a paler drink.
  - FR : Ajouter de l'eau au sirop : le même sirop, plus d'eau, une boisson plus pâle.
  - ES : Añadir agua al jarabe: el mismo jarabe, más agua, una bebida más clara.
- Exemple
  - EN : 50 mL of a 2.0 mol/L solution is diluted to 250 mL. What is the new concentration C₂?
  - FR : On dilue 50 mL d'une solution à 2,0 mol/L jusqu'à 250 mL. Quelle est la nouvelle concentration C₂ ?
  - ES : Se diluyen 50 mL de una disolución de 2,0 mol/L hasta 250 mL. ¿Cuál es la nueva concentración C₂?
- Étape 1 : `C_2 = \frac{C_1 V_1}{V_2}`
  - EN : Isolate C₂: divide both sides by V₂.
  - FR : Isole C₂ : divise les deux membres par V₂.
  - ES : Despeja C₂: divide los dos miembros entre V₂.
- Étape 2 : `C_2 = \frac{2.0 \times 50}{250}`
  - EN : Replace the values: the millilitres cancel.
  - FR : Remplace par les valeurs : les millilitres se simplifient.
  - ES : Sustituye los valores: los mililitros se simplifican.
- Étape 3 : `C_2 = 0.40\,\text{mol/L}`
  - EN : C₂ = 0.40 mol/L: five times the volume, five times less concentrated.
  - FR : C₂ = 0,40 mol/L : cinq fois plus de volume, cinq fois moins concentrée.
  - ES : C₂ = 0,40 mol/L: cinco veces más volumen, cinco veces menos concentrada.
- Piège : ~~`C_2 = \frac{2.0 \times 250}{50} = 10`~~
  - EN : Thinking that the concentration increases when you add water.
  - FR : Croire que la concentration augmente quand on ajoute de l'eau.
  - ES : Creer que la concentración aumenta al añadir agua.
- Correction : `C_2 = \frac{2.0 \times 50}{250} = 0.40`
  - EN : A diluted solution is always less concentrated: check that C₂ is smaller than C₁.
  - FR : Une solution diluée est toujours moins concentrée : vérifie que C₂ est plus petite que C₁.
  - ES : Una disolución diluida siempre está menos concentrada: comprueba que C₂ es menor que C₁.
- [ ] Leçon approuvée

#### `dilution_pre` · PRE_TEST · FORMULA_REBUILDER · brouillon

- EN : Isolate V₁ in C₁ = (C₂ × V₂) / V₁.
- FR : Isole V₁ dans C₁ = (C₂ × V₂) / V₁.
- ES : Despeja V₁ en C₁ = (C₂ × V₂) / V₁.
- Réponse attendue : **V₁ = C₂ × V₂ / C₁**
- Démarche : C₁ = C₂ × V₂ / V₁ → V₁ = C₂ × V₂ / C₁
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `dilution_001` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : Isolate C₂ in C₁ = (C₂ × V₂) / V₁.
- FR : Isole C₂ dans C₁ = (C₂ × V₂) / V₁.
- ES : Despeja C₂ en C₁ = (C₂ × V₂) / V₁.
- Réponse attendue : **C₂ = C₁ × V₁ / V₂**
- Démarche : C₁ = C₂ × V₂ / V₁ → C₂ = C₁ × V₁ / V₂
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `dilution_002` · PRACTICE · FORMULA_REBUILDER · brouillon

- EN : Isolate V₂ in C₁ = (C₂ × V₂) / V₁.
- FR : Isole V₂ dans C₁ = (C₂ × V₂) / V₁.
- ES : Despeja V₂ en C₁ = (C₂ × V₂) / V₁.
- Réponse attendue : **V₂ = C₁ × V₁ / C₂**
- Démarche : C₁ = C₂ × V₂ / V₁ → V₂ = C₁ × V₁ / C₂
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `dilution_post` · POST_TEST · FORMULA_REBUILDER · brouillon

- EN : Isolate C₂ in V₁ = (C₂ × V₂) / C₁.
- FR : Isole C₂ dans V₁ = (C₂ × V₂) / C₁.
- ES : Despeja C₂ en V₁ = (C₂ × V₂) / C₁.
- Réponse attendue : **C₂ = C₁ × V₁ / V₂**
- Démarche : V₁ = C₂ × V₂ / C₁ → C₂ = C₁ × V₁ / V₂
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `dilution_j7` · J_PLUS_7 · FORMULA_REBUILDER · brouillon

- EN : Isolate V₂ in C₂ = (C₁ × V₁) / V₂.
- FR : Isole V₂ dans C₂ = (C₁ × V₁) / V₂.
- ES : Despeja V₂ en C₂ = (C₁ × V₁) / V₂.
- Réponse attendue : **V₂ = C₁ × V₁ / C₂**
- Démarche : C₂ = C₁ × V₁ / V₂ → V₂ = C₁ × V₁ / C₂
- Erreur type `MC_INVERTED_FORMULA` : Écrit une formule à l'envers : n = M / m au lieu de n = m / M.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

