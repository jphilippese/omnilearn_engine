# Fiche de relecture — 50 · `eq_one_step` — Équations à une étape

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 5 (brouillons : 5, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- Servi en release dès l'étape 1.

## Étape 1 — Relecture par Philippe (`founder_checked`)

- [ ] Consignes relues en EN et en FR (ES si présent)
- [ ] Réponses attendues recalculées à la main
- [ ] Erreurs types plausibles et bien rattachées
- [ ] Micro-leçon : idée clé, exemple résolu, piège
- [ ] Niveau adapté à la tranche MIDDLE_11_14
- Corrections à faire : 
- Relu par : ____________ le : ____________

Puis, par Philippe uniquement :

```sh
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept eq_one_step
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept eq_one_step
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept eq_one_step --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept eq_one_step --consent
```

## Contenu à relire

### 50 · `eq_one_step` — Équations à une étape

- EN : One-step equations · ES : Ecuaciones de un paso
- Tranche : MIDDLE_11_14

#### Micro-leçon · brouillon

- Idée clé
  - EN : An equation is a balance: do the same operation on both sides to get x alone. Undo + with −, and × with ÷.
  - FR : Une équation est une balance : fais la même opération des deux côtés pour isoler x. On défait + avec −, et × avec ÷.
  - ES : Una ecuación es una balanza: haz la misma operación en los dos lados para dejar x sola. Se deshace + con − y × con ÷.
- Analogie
  - EN : A balanced seesaw: if you take 3 kg off one side, take 3 kg off the other side too.
  - FR : Une balance en équilibre : si tu enlèves 3 kg d'un côté, enlève aussi 3 kg de l'autre.
  - ES : Un balancín equilibrado: si quitas 3 kg de un lado, quita también 3 kg del otro.
- Exemple
  - EN : Solve x + 9 = 15.
  - FR : Résous x + 9 = 15.
  - ES : Resuelve x + 9 = 15.
- Étape 1 : `x + 9 = 15`
  - EN : x has + 9 with it: undo it with − 9.
  - FR : x est accompagné de + 9 : on le défait avec − 9.
  - ES : x va acompañada de + 9: se deshace con − 9.
- Étape 2 : `x + 9 - 9 = 15 - 9`
  - EN : Subtract 9 from both sides.
  - FR : Soustrais 9 des deux côtés.
  - ES : Resta 9 en los dos lados.
- Étape 3 : `x = 6`
  - EN : x = 6. Check: 6 + 9 = 15.
  - FR : x = 6. Vérifie : 6 + 9 = 15.
  - ES : x = 6. Comprueba: 6 + 9 = 15.
- Piège : ~~`x + 9 - 9 = 15`~~
  - EN : Doing the operation on one side only.
  - FR : Faire l'opération d'un seul côté.
  - ES : Hacer la operación solo en un lado.
- Correction : `x + 9 - 9 = 15 - 9`
  - EN : Whatever you do on the left, do it on the right.
  - FR : Tout ce que tu fais à gauche, fais-le aussi à droite.
  - ES : Todo lo que hagas a la izquierda, hazlo también a la derecha.
- [ ] Leçon approuvée

#### `eq_one_step_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Solve x − 4 = 9.
- FR : Résous x − 4 = 9.
- ES : Resuelve x − 4 = 9.
- Réponse attendue : **x = 13**
  - Étape s1 : + 4 → 13
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_one_step_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : Solve x + 7 = 12.
- FR : Résous x + 7 = 12.
- ES : Resuelve x + 7 = 12.
- Réponse attendue : **x = 5**
  - Étape s1 : − 7 → 5
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_one_step_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : 4 identical notebooks cost 28 €. Solve 4n = 28 to find the price of one notebook.
- FR : 4 cahiers identiques coûtent 28 €. Résous 4n = 28 pour trouver le prix d'un cahier.
- ES : 4 cuadernos iguales cuestan 28 €. Resuelve 4n = 28 para hallar el precio de un cuaderno.
- Réponse attendue : **n = 7**
  - Étape s1 : ÷ 4 → 7
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_one_step_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : Solve 6y = 42.
- FR : Résous 6y = 42.
- ES : Resuelve 6y = 42.
- Réponse attendue : **y = 7**
  - Étape s1 : ÷ 6 → 7
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `eq_one_step_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Solve n + 12 = 30.
- FR : Résous n + 12 = 30.
- ES : Resuelve n + 12 = 30.
- Réponse attendue : **n = 18**
  - Étape s1 : − 12 → 18
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

