# Fiche de relecture — 95 · `sat_systems` — SAT : systèmes d'équations

> Fiche préparée automatiquement (TP.5). Elle ne signe rien : la signature est lancée par Philippe uniquement, après relecture.

- Items : 6 (brouillons : 6, vérifiés par le fondateur : 0, relus par un enseignant : 0)
- Micro-leçon : brouillon
- Servi en release dès l'étape 1.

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
dart run tool/review_content.dart sign --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept sat_systems
dart run tool/review_content.dart sign-lesson --level founder --reviewer "Philippe Segoulin" --date AAAA-MM-JJ --concept sat_systems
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
dart run tool/review_content.dart sign --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept sat_systems --consent
dart run tool/review_content.dart sign-lesson --level expert --reviewer "Nom Prénom" --date AAAA-MM-JJ --concept sat_systems --consent
```

## Contenu à relire

### 95 · `sat_systems` — SAT : systèmes d'équations

- EN : SAT: systems of equations · ES : SAT: sistemas de ecuaciones
- Tranche : HIGH_15_18

#### Micro-leçon · brouillon

- Idée clé
  - EN : In a system, use one equation to express one variable, then substitute it into the other equation.
  - FR : Dans un système, utilise une équation pour exprimer une inconnue, puis remplace-la dans l'autre équation.
  - ES : En un sistema, usa una ecuación para expresar una incógnita y sustitúyela en la otra ecuación.
- Analogie
  - EN : Two clues in a riddle: each one alone is not enough, together they give the answer.
  - FR : Deux indices dans une énigme : chacun seul ne suffit pas, ensemble ils donnent la réponse.
  - ES : Dos pistas en un acertijo: cada una sola no basta, juntas dan la respuesta.
- Exemple
  - EN : There are a adult tickets and c child tickets, with a = c + 5 and a + c = 25. Find c.
  - FR : Il y a a billets adultes et c billets enfants, avec a = c + 5 et a + c = 25. Trouve c.
  - ES : Hay a entradas de adulto y c de niño, con a = c + 5 y a + c = 25. Halla c.
- Étape 1 : `(c + 5) + c = 25`
  - EN : Replace a by c + 5 in the second equation.
  - FR : Remplace a par c + 5 dans la deuxième équation.
  - ES : Sustituye a por c + 5 en la segunda ecuación.
- Étape 2 : `2c = 20`
  - EN : 2c + 5 = 25, so 2c = 20.
  - FR : 2c + 5 = 25, donc 2c = 20.
  - ES : 2c + 5 = 25, así que 2c = 20.
- Étape 3 : `c = 10, \quad a = 15`
  - EN : c = 10, and then a = 15.
  - FR : c = 10, puis a = 15.
  - ES : c = 10, y entonces a = 15.
- Étape 4
  - EN : Check: 15 + 10 = 25 and 15 = 10 + 5.
  - FR : Vérifie : 15 + 10 = 25 et 15 = 10 + 5.
  - ES : Comprueba: 15 + 10 = 25 y 15 = 10 + 5.
- Piège
  - EN : Answering with the wrong variable: the question asks for c, not a.
  - FR : Répondre avec la mauvaise inconnue : la question demande c, pas a.
  - ES : Responder con la incógnita equivocada: la pregunta pide c, no a.
- Correction
  - EN : Re-read the question before giving the answer.
  - FR : Relis la question avant de donner la réponse.
  - ES : Vuelve a leer la pregunta antes de responder.
- [ ] Leçon approuvée

#### `sat_systems_pre` · PRE_TEST · STEP_SOLVER · brouillon

- EN : Adult tickets cost 10 $ more than child tickets (a = c + 10). One of each costs 50 $ (a + c = 50). Substitute: Solve 2c + 10 = 50.
- FR : Une place adulte coûte 10 $ de plus qu'une place enfant (a = c + 10). Une de chaque coûte 50 $ (a + c = 50). Substitue : Résous 2c + 10 = 50.
- ES : La entrada de adulto cuesta 10 $ más que la de niño (a = c + 10). Una de cada cuesta 50 $ (a + c = 50). Sustituye: Resuelve 2c + 10 = 50.
- Réponse attendue : **c = 20**
  - Étape s1 : − 10 → 40
  - Étape s2 : ÷ 2 → 20
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_systems_001` · PRACTICE · STEP_SOLVER · brouillon

- EN : There are twice as many red marbles as blue ones (r = 2b) and 36 marbles in all (r + b = 36). Substitute: Solve 3b = 36.
- FR : Il y a deux fois plus de billes rouges que de bleues (r = 2b) et 36 billes en tout (r + b = 36). Substitue : Résous 3b = 36.
- ES : Hay el doble de canicas rojas que azules (r = 2b) y 36 canicas en total (r + b = 36). Sustituye: Resuelve 3b = 36.
- Réponse attendue : **b = 12**
  - Étape s1 : ÷ 3 → 12
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_systems_002` · PRACTICE · STEP_SOLVER · brouillon

- EN : Two numbers differ by 4 (x = y − 4) and add up to 40 (x + y = 40). Substitute x: Solve 2y − 4 = 40.
- FR : Deux nombres diffèrent de 4 (x = y − 4) et leur somme vaut 40 (x + y = 40). Remplace x : Résous 2y − 4 = 40.
- ES : Dos números se diferencian en 4 (x = y − 4) y suman 40 (x + y = 40). Sustituye x: Resuelve 2y − 4 = 40.
- Réponse attendue : **y = 22**
  - Étape s1 : + 4 → 44
  - Étape s2 : ÷ 2 → 22
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_systems_post` · POST_TEST · STEP_SOLVER · brouillon

- EN : A rectangle is 3 times as long as it is wide (L = 3w); L + w = 48. Substitute: Solve 4w = 48.
- FR : Un rectangle est 3 fois plus long que large (L = 3w) ; L + w = 48. Substitue : Résous 4w = 48.
- ES : Un rectángulo es 3 veces más largo que ancho (L = 3w); L + w = 48. Sustituye: Resuelve 4w = 48.
- Réponse attendue : **w = 12**
  - Étape s1 : ÷ 4 → 12
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `sat_systems_j7` · J_PLUS_7 · STEP_SOLVER · brouillon

- EN : Sara has 8 $ more than Leo (s = l + 8); together they have 30 $. Substitute: Solve 2l + 8 = 30.
- FR : Sara a 8 $ de plus que Léo (s = l + 8) ; ensemble ils ont 30 $. Substitue : Résous 2l + 8 = 30.
- ES : Sara tiene 8 $ más que Leo (s = l + 8); juntos tienen 30 $. Sustituye: Resuelve 2l + 8 = 30.
- Réponse attendue : **l = 11**
  - Étape s1 : − 8 → 22
  - Étape s2 : ÷ 2 → 11
- Erreur type `MC_INVERSE_OPERATION` : Refait l'opération au lieu de l'annuler (3x + 5 = 20 → 3x = 25).
- Erreur type `MC_ONE_SIDE_ONLY` : Ne transforme qu'un seul membre de l'équation.
- Erreur type `MC_DIVIDE_AS_SUBTRACT` : Soustrait le coefficient au lieu de diviser (3x = 15 → x = 12).
- Licence : INTERNAL_ORIGINAL · source : OmniLearn V0 — contenu original
- [ ] Approuvé

#### `asvab_mock_b_mk_08` · MOCK_TEST · NUMERIC_RESPONSE · brouillon

- EN : 2x + y = 11 and x − y = 1. What is x?
- FR : 2x + y = 11 et x − y = 1. Que vaut x ?
- ES : — (repli anglais)
- Réponse attendue : **4**
- Licence : INTERNAL_ORIGINAL · source : asvab-competency:MK-09 · OmniLearn — contenu original (Sprint A)
- [ ] Approuvé

