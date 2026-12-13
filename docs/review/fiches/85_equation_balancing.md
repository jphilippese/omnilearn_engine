# Fiche de relecture — 85 · `equation_balancing` — Équilibrer une équation chimique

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept equation_balancing
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept equation_balancing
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept equation_balancing --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept equation_balancing --consent
```

## Contenu à relire

### 85 · `equation_balancing` — Équilibrer une équation chimique

- EN : Balancing chemical equations · ES : Ajustar ecuaciones químicas
- Tranche : HIGH_15_18
- **Chimie (TP.4)** : servie en release seulement une fois relue par un enseignant de sciences (`--level expert`).

#### Micro-leçon · brouillon

- Idée clé
  - EN : Atoms are neither created nor destroyed: each kind of atom must appear the same number of times on both sides. Change only the coefficients, the big numbers in front.
  - FR : Les atomes ne sont ni créés ni détruits : chaque sorte d'atome doit apparaître le même nombre de fois des deux côtés. On change seulement les coefficients, les grands nombres devant.
  - ES : Los átomos no se crean ni se destruyen: cada tipo de átomo debe aparecer el mismo número de veces en los dos lados. Solo se cambian los coeficientes, los números grandes de delante.
- Analogie
  - EN : Building bricks: you can take a model apart and build another one, but you finish with the same bricks.
  - FR : Des briques de construction : on peut démonter un modèle et en construire un autre, mais on finit avec les mêmes briques.
  - ES : Piezas de construcción: puedes desmontar un modelo y construir otro, pero terminas con las mismas piezas.
- Exemple
  - EN : Balance Mg + O₂ → MgO.
  - FR : Équilibre Mg + O₂ → MgO.
  - ES : Ajusta Mg + O₂ → MgO.
- Étape 1 : `\text{Mg} + \text{O}_2 \rightarrow \text{MgO}`
  - EN : Count: on the left 1 Mg and 2 O; on the right 1 Mg and 1 O.
  - FR : Compte : à gauche 1 Mg et 2 O ; à droite 1 Mg et 1 O.
  - ES : Cuenta: a la izquierda 1 Mg y 2 O; a la derecha 1 Mg y 1 O.
- Étape 2 : `\text{Mg} + \text{O}_2 \rightarrow 2\,\text{MgO}`
  - EN : Balance oxygen: put 2 in front of MgO.
  - FR : Équilibre l'oxygène : mets 2 devant MgO.
  - ES : Ajusta el oxígeno: pon 2 delante de MgO.
- Étape 3 : `2\,\text{Mg} + \text{O}_2 \rightarrow 2\,\text{MgO}`
  - EN : Now there are 2 Mg on the right: put 2 in front of Mg.
  - FR : Il y a maintenant 2 Mg à droite : mets 2 devant Mg.
  - ES : Ahora hay 2 Mg a la derecha: pon 2 delante de Mg.
- Étape 4
  - EN : Check: 2 Mg and 2 O on each side.
  - FR : Vérifie : 2 Mg et 2 O de chaque côté.
  - ES : Comprueba: 2 Mg y 2 O en cada lado.
- Piège : ~~`\text{Mg} + \text{O}_2 \rightarrow \text{MgO}_2`~~
  - EN : Changing a subscript: writing MgO₂ changes the substance.
  - FR : Modifier un indice : écrire MgO₂ change la substance.
  - ES : Cambiar un subíndice: escribir MgO₂ cambia la sustancia.
- Correction : `2\,\text{Mg} + \text{O}_2 \rightarrow 2\,\text{MgO}`
  - EN : Never touch the small numbers; adjust only the coefficients.
  - FR : Ne touche jamais aux petits chiffres ; ajuste seulement les coefficients.
  - ES : No toques nunca los números pequeños; ajusta solo los coeficientes.
- [ ] Leçon approuvée

#### `balance_pre` · PRE_TEST · DYNAMIC_BALANCER · brouillon

- EN : Balance: H2 + O2 → H2O
- FR : Équilibre : H2 + O2 → H2O
- ES : Ajusta: H2 + O2 → H2O
- Réponse attendue : **2 H2 + O2 → 2 H2O**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `balance_001` · PRACTICE · DYNAMIC_BALANCER · brouillon

- EN : Balance: N2 + H2 → NH3
- FR : Équilibre : N2 + H2 → NH3
- ES : Ajusta: N2 + H2 → NH3
- Réponse attendue : **N2 + 3 H2 → 2 NH3**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `balance_002` · PRACTICE · DYNAMIC_BALANCER · brouillon

- EN : Balance: CH4 + O2 → CO2 + H2O
- FR : Équilibre : CH4 + O2 → CO2 + H2O
- ES : Ajusta: CH4 + O2 → CO2 + H2O
- Réponse attendue : **CH4 + 2 O2 → CO2 + 2 H2O**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `balance_003` · PRACTICE · DYNAMIC_BALANCER · brouillon

- EN : Balance: Ca(OH)2 + HCl → CaCl2 + H2O
- FR : Équilibre : Ca(OH)2 + HCl → CaCl2 + H2O
- ES : Ajusta: Ca(OH)2 + HCl → CaCl2 + H2O
- Réponse attendue : **Ca(OH)2 + 2 HCl → CaCl2 + 2 H2O**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `balance_post` · POST_TEST · DYNAMIC_BALANCER · brouillon

- EN : Balance: Fe + O2 → Fe2O3
- FR : Équilibre : Fe + O2 → Fe2O3
- ES : Ajusta: Fe + O2 → Fe2O3
- Réponse attendue : **4 Fe + 3 O2 → 2 Fe2O3**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `balance_j7` · J_PLUS_7 · DYNAMIC_BALANCER · brouillon

- EN : Balance: C3H8 + O2 → CO2 + H2O
- FR : Équilibre : C3H8 + O2 → CO2 + H2O
- ES : Ajusta: C3H8 + O2 → CO2 + H2O
- Réponse attendue : **C3H8 + 5 O2 → 3 CO2 + 4 H2O**
- Erreur type `MC_CHANGE_SUBSCRIPT` : Modifie un indice (H2O → H2O2) au lieu d'un coefficient pour équilibrer.
- Erreur type `MC_NOT_LOWEST_TERMS` : Équilibre avec des coefficients encore divisibles (4, 2, 4 au lieu de 2, 1, 2).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

